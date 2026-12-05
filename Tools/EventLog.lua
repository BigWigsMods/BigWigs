local L, BigWigsLoader, BigWigsAPI, addonTable
do
	local _, tbl = ...
	BigWigsAPI = tbl.API
	L = BigWigsAPI:GetLocale("BigWigs")
	BigWigsLoader = tbl.loaderPublic
	addonTable = tbl
end

if not BigWigsLoader.isRetail then return end -- Encounter timeline events only exist on retail

--------------------------------------------------------------------------------
-- Locals
--

local GetTime, date = GetTime, BigWigsLoader.date
local format, floor, tinsert, tremove, concat = string.format, math.floor, table.insert, table.remove, table.concat
local next, type = next, type
local issecretvalue = issecretvalue or function() return false end -- XXX 12.0 compat
local GetEventState = C_EncounterTimeline.GetEventState

local db
-- The log being written to right now, the module that owns it, and its timeline
-- events indexed by event id so that entries can be filled in out of order.
local currentLog, currentModule, currentEntries = nil, nil, nil
-- Logs recorded this session. This is the only place the secret half of an entry
-- ever lives, it cannot be saved and it does not survive a reload.
local sessionLogs = {}
local logCounter = 0

local maxEntriesPerLog = 1000
local logsPerEncounterChoices = {1, 3, 5, 10} -- The last one is also the most allowed

-- Whether a module has currently suppressed Blizzard's own encounter warning messages,
-- and what happened during the frame we are in. A module that acts on a warning does so
-- in the same frame the warning is dispatched, but the order the two reach us is not
-- fixed, so both halves are collected per frame and joined up whichever arrives second.
local blizzMessagesBlocked = false
local frameTime, frameWarnings, frameMessages = 0, {}, {}
-- A module that replaces a warning blocks Blizzard's message and shows its own, but the
-- two can be a frame or more apart, so the block window is what ties them together.
local replacementMessage, lastMessage, lastMessageTime = nil, nil, 0

--------------------------------------------------------------------------------
-- Saved Settings
--

local defaults = {
	disabled = false,
	saveToDisk = true,
	keepKillsOnly = false, -- Drop a pull when it ends in anything but a kill
	keepUnmatchedOnly = false, -- Drop a pull when every timeline event was accounted for
	logsPerEncounter = 10,
}

db = BigWigsLoader.db:RegisterNamespace("EventLog", {profile = defaults})

local function UpdateProfile()
	for k, v in next, db.profile do
		local defaultType = type(defaults[k])
		if defaultType == "nil" then
			db.profile[k] = nil
		elseif type(v) ~= defaultType then
			db.profile[k] = defaults[k]
		end
	end
	local count = db.profile.logsPerEncounter
	if count < 1 or count > logsPerEncounterChoices[#logsPerEncounterChoices] or count % 1 ~= 0 then
		db.profile.logsPerEncounter = defaults.logsPerEncounter
	end
end

--------------------------------------------------------------------------------
-- Recording
--

-- Values handed to us by Blizzard or by a module can be secrets, and a secret cannot be
-- saved, compared or turned into text. Everything stored in an entry's `pub` table goes
-- through here first, so that the saved variables and the copyable export stay clean.
-- The secret half of an entry is kept separately in `sec` and never leaves memory.
local function safe(value)
	if value == nil or issecretvalue(value) then
		return nil
	end
	return value
end

local function logTime()
	local elapsed = GetTime() - currentLog.startTime
	return floor((elapsed * 10) + 0.5) / 10
end

local function NewEntry(entryType)
	local log = currentLog
	local count = log.count + 1
	if count > maxEntriesPerLog then
		log.truncated = true
		return
	end
	log.count = count

	local entry = {
		pub = {
			idx = count,
			type = entryType,
			time = logTime(),
			stage = safe(currentModule:GetStage()),
		},
	}
	log.entries[count] = entry
	return entry
end

-- Counted from the entries rather than kept as a running total, so it always agrees with
-- the unmatched filter. An event can be reported more than once (the prototype and the
-- module's own error path both report it) and a later report can overturn an earlier one.
-- This also corrects logs saved before the count was worked out this way.
local function CountUnmatched(log)
	local unmatched = 0
	for i = 1, log.count or 0 do
		local entry = log.entries[i]
		local pub = entry and (log.hasSecrets and entry.pub or entry)
		if pub and pub.match == "unmatched" then
			unmatched = unmatched + 1
		end
	end
	return unmatched
end

-- The event itself and the module's match for it are reported separately, and the order
-- they arrive in is not fixed, so whichever gets here first creates the entry.
local function TimelineEntry(eventInfo)
	local eventId = eventInfo.id
	local entry = currentEntries[eventId]
	if not entry then
		entry = NewEntry("timeline")
		if not entry then return end
		currentEntries[eventId] = entry

		local pub = entry.pub
		pub.id = safe(eventId)
		pub.source = safe(eventInfo.source)
		pub.duration = safe(eventInfo.duration)
		pub.maxQueue = safe(eventInfo.maxQueueDuration)

		entry.sec = {
			spellName = eventInfo.spellName,
			spellID = eventInfo.spellID,
			icon = eventInfo.iconFileID,
		}
	end
	return entry
end

-- Keeps the newest logs for each encounter, but never drops the last one for a
-- difficulty, so a night of mythic pulls cannot push the only heroic log out of the list.
-- An encounter with more difficulties than the cap therefore keeps one of each instead.
local function PruneLogs(list)
	local maxLogsPerEncounter = db.profile.logsPerEncounter
	local kept, perEncounter, seenDifficulty = {}, {}, {}
	for i = 1, #list do -- Newest first
		local log = list[i]
		local encounter = log.encounterId or log.moduleName or "?"
		local difficulty = format("%s/%s", tostring(encounter), tostring(log.difficulty or "?"))
		local count = perEncounter[encounter] or 0
		if count < maxLogsPerEncounter or not seenDifficulty[difficulty] then
			perEncounter[encounter] = count + 1
			seenDifficulty[difficulty] = true
			kept[#kept+1] = log
		end
	end
	for i = #list, 1, -1 do
		list[i] = nil
	end
	for i = 1, #kept do
		list[i] = kept[i]
	end
end

-- Whether a finished pull passes the keep settings. Only ever asked about the pull that just
-- ended, so turning a setting on never removes logs that were already kept. A pull cut short by the next
-- one starting ("interrupted") is not a kill, so kills only drops it as well.
local function ShouldKeep(log)
	local profile = db.profile
	if profile.keepKillsOnly and log.result ~= "kill" then
		return false
	end
	if profile.keepUnmatchedOnly and CountUnmatched(log) == 0 then
		return false
	end
	return true
end

local function SaveLog(log)
	local saved = {
		id = log.id,
		moduleName = log.moduleName,
		encounterId = log.encounterId,
		difficulty = log.difficulty,
		version = log.version,
		date = log.date,
		duration = log.duration,
		result = log.result,
		count = log.count,
		unmatched = CountUnmatched(log),
		truncated = log.truncated,
		entries = {},
	}
	for i = 1, log.count do
		local entry = log.entries[i]
		if entry then
			saved.entries[i] = entry.pub -- `sec` is deliberately left behind
		end
	end

	local logs = BigWigsEventLogDB.logs
	tinsert(logs, 1, saved)
	PruneLogs(logs)
end

--------------------------------------------------------------------------------
-- Event Handlers
--

local eventFrame = CreateFrame("Frame")
local handlers = {}

function handlers.ENCOUNTER_TIMELINE_EVENT_ADDED(eventInfo)
	TimelineEntry(eventInfo)
end

function handlers.ENCOUNTER_TIMELINE_EVENT_STATE_CHANGED(eventId)
	local entry = currentEntries[eventId]
	if not entry then return end

	local pub = entry.pub
	local states = pub.states
	if not states then
		states = {}
		pub.states = states
	end
	-- Flattened pairs of time and state, e.g. {12.3, 1, 14.0, 0, 45.1, 2}
	states[#states+1] = logTime()
	states[#states+1] = safe(GetEventState(eventId))
end

function handlers.ENCOUNTER_TIMELINE_EVENT_REMOVED(eventId)
	local entry = currentEntries[eventId]
	if not entry then return end

	entry.pub.removed = logTime()
	currentEntries[eventId] = nil -- Event ids can be reused, let the next one start a new entry
end

local function StartFrame()
	local time = GetTime()
	if time ~= frameTime then
		frameTime = time
		frameWarnings = {}
		frameMessages = {}
	end
end

-- A module that acts on an encounter warning shows a BigWigs message for it. Blizzard's
-- own fallback message does not go through the callback, the Messages plugin renders it
-- directly, so anything arriving here really was a module choosing to speak up.
local function AttachCapture(entry, capture)
	local pub = entry.pub
	if pub.captured then return end -- The first message of the frame is the one that answers for it
	pub.captured = true
	pub.capturedKey = capture.key
	pub.capturedText = capture.text
end

function handlers.ENCOUNTER_WARNING(eventInfo)
	local entry = NewEntry("warning")
	if not entry then return end

	local pub = entry.pub
	pub.severity = safe(eventInfo.severity)
	pub.duration = safe(eventInfo.duration)
	pub.blocked = blizzMessagesBlocked or nil

	entry.sec = {
		text = eventInfo.text,
		casterName = eventInfo.casterName,
		targetName = eventInfo.targetName,
		icon = eventInfo.iconFileID,
		spellID = eventInfo.tooltipSpellID,
	}

	StartFrame()
	frameWarnings[#frameWarnings+1] = entry
	if replacementMessage then
		AttachCapture(entry, replacementMessage)
	end
	for i = 1, #frameMessages do
		AttachCapture(entry, frameMessages[i])
	end
end

eventFrame:SetScript("OnEvent", function(_, event, ...)
	if not currentLog then return end
	handlers[event](...)
end)

--------------------------------------------------------------------------------
-- Encounter lifecycle
--

local function StopLog(result)
	currentLog.result = result
	currentLog.duration = logTime()
	frameTime, frameWarnings, frameMessages = 0, {}, {} -- Nothing from this fight carries over
	-- A log deleted while recording is already gone from the lists, so it needs neither branch
	if not currentLog.deleted and ShouldKeep(currentLog) then
		if db.profile.saveToDisk then
			SaveLog(currentLog)
		end
	elseif not currentLog.deleted then
		-- Not wanted, so it leaves this session's list too rather than lingering until a reload
		local id = currentLog.id
		for i = #sessionLogs, 1, -1 do
			if sessionLogs[i].id == id then
				tremove(sessionLogs, i)
			end
		end
	end
	currentLog, currentModule, currentEntries = nil, nil, nil

	eventFrame:UnregisterEvent("ENCOUNTER_TIMELINE_EVENT_ADDED")
	eventFrame:UnregisterEvent("ENCOUNTER_TIMELINE_EVENT_STATE_CHANGED")
	eventFrame:UnregisterEvent("ENCOUNTER_TIMELINE_EVENT_REMOVED")
	eventFrame:UnregisterEvent("ENCOUNTER_WARNING")
end

local function StartLog(_, module)
	if db.profile.disabled or not module:GetEncounterID() then return end
	if currentLog then
		StopLog("interrupted")
	end

	logCounter = logCounter + 1
	currentModule = module
	currentEntries = {}
	currentLog = {
		id = format("%s-%d", date("%Y%m%d-%H%M%S"), logCounter),
		moduleName = module.moduleName,
		encounterId = safe(module:GetEncounterID()),
		difficulty = module:DifficultyName(),
		version = module:GetVersion(),
		date = date("%Y-%m-%d %H:%M:%S"),
		startTime = GetTime(),
		entries = {},
		count = 0,
		hasSecrets = true,
	}

	tinsert(sessionLogs, 1, currentLog)
	PruneLogs(sessionLogs)

	eventFrame:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_ADDED")
	eventFrame:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_STATE_CHANGED")
	eventFrame:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_REMOVED")
	eventFrame:RegisterEvent("ENCOUNTER_WARNING")
end

local function EndLog(event, module)
	if not currentLog or module ~= currentModule then return end
	if event == "BigWigs_OnBossWin" then
		StopLog("kill")
	elseif event == "BigWigs_OnBossWipe" then
		StopLog("wipe")
	else
		StopLog("ended")
	end
end

local function RecordMessage(_, module, key, text)
	if not currentLog or not module then return end

	StartFrame()
	local capture = {key = safe(key), text = safe(text)}
	frameMessages[#frameMessages+1] = capture
	lastMessage, lastMessageTime = capture, GetTime()
	if blizzMessagesBlocked then
		-- Blocked first, spoke second, as :PersonalMessageFromBlizzMessage does
		replacementMessage = capture
	end
	for i = 1, #frameWarnings do
		AttachCapture(frameWarnings[i], capture)
	end
end

local function BlockBlizzMessages()
	blizzMessagesBlocked = true
	-- Spoke first, blocked second, as a module calling :Message then :StopBlizzMessages does
	replacementMessage = lastMessageTime == GetTime() and lastMessage or nil
end

local function AllowBlizzMessages()
	blizzMessagesBlocked = false
	replacementMessage = nil
end

-- Sent by the boss prototype for every timeline event a module has a handler for.
local function RecordMatch(_, module, eventInfo, barInfo)
	if not currentLog or module ~= currentModule then return end
	local entry = TimelineEntry(eventInfo)
	if not entry then return end

	-- The prototype sends the bar info raw, so the verdict is read off it here
	local result = barInfo and "matched" or barInfo == false and "ignored" or "unmatched"
	local pub = entry.pub
	pub.match = result
	if result == "matched" then
		pub.key = safe(barInfo.key)
		pub.text = safe(barInfo.msg)
	end
end

-- Sent by :ErrorForTimelineEvent. Most modules match timeline events themselves instead
-- of through :SetTimelineHandler, so this is the only report their misses ever produce.
local function RecordUnmatched(_, module, eventInfo)
	if not currentLog or module ~= currentModule then return end
	local entry = TimelineEntry(eventInfo)
	if not entry then return end
	local pub = entry.pub
	if pub.match ~= "matched" then -- A match reported for the same event wins
		pub.match = "unmatched"
	end
end

--------------------------------------------------------------------------------
-- Log access
--

-- Every log available, newest first. Logs recorded this session still carry the secret
-- half of their entries and are flagged with `hasSecrets`. Logs restored from a previous
-- session only hold the values that were safe to save.
local function GetLogs()
	local logs, seen = {}, {}
	for i = 1, #sessionLogs do
		local log = sessionLogs[i]
		logs[#logs+1] = log
		seen[log.id] = true
	end

	local saved = BigWigsEventLogDB and BigWigsEventLogDB.logs
	if saved then
		for i = 1, #saved do
			local log = saved[i]
			if not seen[log.id] then
				logs[#logs+1] = log
			end
		end
	end
	return logs
end

local function GetCurrentLog()
	return currentLog
end

-- The logs grouped by encounter, most recently seen encounter first, each group holding
-- its own newest first list.
local function EncounterKey(log)
	return log.encounterId or log.moduleName or "?"
end

local function GetEncounters()
	local encounters, byKey = {}, {}
	local all = GetLogs()
	for i = 1, #all do
		local log = all[i]
		local key = EncounterKey(log)
		local encounter = byKey[key]
		if not encounter then
			encounter = {key = key, name = log.moduleName or "?", logs = {}}
			byKey[key] = encounter
			encounters[#encounters+1] = encounter
		end
		encounter.logs[#encounter.logs+1] = log
	end
	return encounters
end

-- Removes every log `shouldDelete` picks, from this session and from the saved variables.
-- A log still being recorded is flagged rather than left alone, so it is not saved when
-- the pull ends and does not come back.
local function DeleteLogs(shouldDelete)
	local function Remove(list)
		for i = #list, 1, -1 do
			if shouldDelete(list[i]) then
				tremove(list, i)
			end
		end
	end
	if currentLog and shouldDelete(currentLog) then
		currentLog.deleted = true
	end
	Remove(sessionLogs)
	if BigWigsEventLogDB and BigWigsEventLogDB.logs then
		Remove(BigWigsEventLogDB.logs)
	end
end

-- Takes effect straight away, so lowering it trims the logs already kept.
local function SetLogsPerEncounter(count)
	db.profile.logsPerEncounter = count
	PruneLogs(sessionLogs)
	if BigWigsEventLogDB and BigWigsEventLogDB.logs then
		PruneLogs(BigWigsEventLogDB.logs)
	end
end

local function DeleteLog(log)
	local id = log.id
	DeleteLogs(function(other) return other.id == id end)
end

local function DeleteEncounter(key)
	DeleteLogs(function(log) return EncounterKey(log) == key end)
end

local function DeleteAllLogs()
	DeleteLogs(function() return true end)
end

--------------------------------------------------------------------------------
-- Initialization
--

do
	local loginFrame = CreateFrame("Frame")
	loginFrame:SetScript("OnEvent", function(self, event)
		self:UnregisterEvent(event)
		self:SetScript("OnEvent", nil)

		if type(BigWigsEventLogDB) ~= "table" then
			BigWigsEventLogDB = {}
		end
		if type(BigWigsEventLogDB.logs) ~= "table" then
			BigWigsEventLogDB.logs = {}
		end

		UpdateProfile()
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_ProfileUpdate", UpdateProfile)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_OnBossEngage", StartLog)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_OnBossEngageMidEncounter", StartLog)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_OnBossWin", EndLog)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_OnBossWipe", EndLog)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_OnBossDisable", EndLog)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_TimelineEventInfo", RecordMatch)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_TimelineEventUnmatched", RecordUnmatched)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_Message", RecordMessage)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_BlockBlizzMessages", BlockBlizzMessages)
		BigWigsLoader.RegisterMessage(loginFrame, "BigWigs_AllowBlizzMessages", AllowBlizzMessages)
	end)
	loginFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
end

--------------------------------------------------------------------------------
-- Formatting
--

local stateNames = {[0] = "active", [1] = "paused", [2] = "finished", [3] = "canceled"}
-- The viewer shows these words translated. The copyable export keeps the English tokens,
-- so a log reads the same whoever sends it in.
local tokenLabels = {
	active = L.eventLogStateActive,
	paused = L.eventLogStatePaused,
	finished = L.eventLogStateFinished,
	canceled = L.eventLogStateCanceled,
	removed = L.eventLogStateRemoved,
	matched = L.eventLogMatchMatched,
	unmatched = L.eventLogMatchUnmatched,
	ignored = L.eventLogMatchIgnored,
	notReported = L.eventLogMatchNotReported,
	replaced = L.eventLogWarningReplaced,
	captured = L.eventLogWarningCaptured,
	blocked = L.eventLogWarningBlocked,
	default = L.eventLogWarningDefault,
	kill = L.eventLogResultKill,
	wipe = L.eventLogResultWipe,
	interrupted = L.eventLogResultInterrupted,
	ended = L.eventLogResultEnded,
	recording = L.eventLogResultRecording,
}
-- `localized` picks the translated word for the viewer, otherwise the token itself
local function Token(token, localized)
	if localized then
		return tokenLabels[token] or tostring(token)
	end
	return tostring(token)
end
local matchColors = {
	matched = "|cff40ff40",
	ignored = "|cff909090",
	unmatched = "|cffff5050",
}
local warningColors = {
	replaced = "|cff40ff40",
	captured = "|cff40ff40",
	blocked = "|cffff8040", -- Suppressed with nothing in its place, so nobody saw anything
	default = "|cff70b0ff",
}

-- A log recorded this session stores each entry as {pub = ..., sec = ...}, while a log
-- restored from the saved variables only ever had its `pub` half written out, so its
-- entries are the pub tables themselves.
local function EntryParts(log, index)
	local entry = log.entries[index]
	if not entry then return nil end
	if log.hasSecrets then
		return entry.pub, entry.sec
	end
	return entry, nil
end

local function StateText(pub, localized)
	if pub.type == "warning" then
		return format(localized and L.eventLogSeverity or "severity %s", tostring(pub.severity or "?"))
	end
	local states = pub.states
	if states and #states >= 2 then
		local when, state = states[#states-1], states[#states]
		return format("%s %.1f", stateNames[state] and Token(stateNames[state], localized) or tostring(state), when)
	elseif pub.removed then
		return format("%s %.1f", Token("removed", localized), pub.removed)
	end
	return "-"
end

-- What a module made of an encounter warning:
--  - replaced: Blizzard's message was suppressed and a module showed its own instead
--  - captured: a module spoke up alongside Blizzard's message rather than replacing it
--  - blocked: Blizzard's message was suppressed and nothing was shown, so the raid saw
--    nothing at all, which is the case worth hunting for
--  - default: nobody claimed it and Blizzard's own message is what the raid saw
local function WarningVerdict(pub)
	if pub.captured then
		return pub.blocked and "replaced" or "captured"
	elseif pub.blocked then
		return "blocked"
	end
	return "default"
end

-- Only used by the viewer, so always translated
local function MatchText(pub)
	if pub.type == "warning" then
		local verdict = Token(WarningVerdict(pub), true)
		local detail = pub.capturedText or pub.capturedKey
		if detail then
			return format("%s: %s", verdict, tostring(detail))
		end
		return verdict
	elseif pub.match == "matched" then
		return pub.text or (pub.key and tostring(pub.key)) or Token("matched", true)
	elseif pub.match then
		return Token(pub.match, true)
	end
	return Token("notReported", true)
end

local function Number(value, places)
	if value == nil then return "-" end
	return format(places == 1 and "%.1f" or "%s", value)
end

-- Which rows to show. `timeline` and `warning` pick the event types, and timeline events
-- are further split by what the module made of them. A missing table shows everything.
local function NewFilters()
	return {
		timeline = true,
		warning = true,
		matched = true,
		unmatched = true,
		ignored = true,
		notReported = true,
	}
end

local timelineFilters = {"matched", "unmatched", "ignored", "notReported"}

local function PassesFilter(pub, filters)
	if not filters then return true end
	if pub.type == "warning" then
		return filters.warning
	end
	return filters.timeline and filters[pub.match or "notReported"] or false
end

local function IsFiltering(filters)
	if not filters then return false end
	for _, shown in next, filters do
		if not shown then return true end
	end
	return false
end

-- The copyable export. Only ever built from the public half of an entry, which is free
-- of secrets by construction, so unlike the viewer this text is safe in an edit box.
-- Always the whole log, the filters only apply to the table.
local function BuildCopyText(log)
	local rows = {}
	for i = 1, log.count or 0 do
		local pub = EntryParts(log, i)
		if pub then
			local key, text = pub.key, pub.text
			if pub.type == "warning" then
				key, text = pub.capturedKey, pub.capturedText
			end
			local detail = ""
			if key and text then
				detail = format("%s %s", tostring(key), text)
			elseif key then
				detail = tostring(key)
			elseif text then
				detail = text
			end
			-- The handler name is the same for nearly every row of a log, so it only earns
			-- its place where it explains something: the rows the matcher did not claim.
			if pub.handler and pub.match ~= "matched" then
				detail = detail == "" and format("[%s]", pub.handler)
					or format("%s [%s]", detail, pub.handler)
			end
			rows[#rows+1] = format("%4d  %6.1f  %3s  %-8s  %-6s  %6s  %6s  %-14s  %-10s  %s",
				pub.idx or i, pub.time or 0, tostring(pub.stage or "-"), pub.type or "?",
				tostring(pub.id or "-"), Number(pub.duration, 1), Number(pub.maxQueue, 1),
				StateText(pub), pub.type == "warning" and WarningVerdict(pub) or pub.match or "-", detail)
		end
	end

	local lines = {}
	lines[#lines+1] = "BigWigs Event Log"
	lines[#lines+1] = format("%s (%s) | encounter %s | %s | %s | %s",
		log.moduleName or "?", log.difficulty or "?", tostring(log.encounterId or "?"),
		log.result or "recording", log.date or "?", log.version or "?")
	lines[#lines+1] = format("%d events, %d unmatched%s", log.count or 0, CountUnmatched(log),
		log.truncated and ", truncated" or "")
	if not log.hasSecrets then
		lines[#lines+1] = "Restored from a previous session, so spell names and ids were never saved."
	end
	lines[#lines+1] = ""
	lines[#lines+1] = "   #    time  stg  type      id       dur   queue  state           match       detail"

	for i = 1, #rows do
		lines[#lines+1] = rows[i]
	end
	return concat(lines, "\n")
end

--------------------------------------------------------------------------------
-- Log viewer
--

local ShowViewer
do
	local rowCount, rowHeight = 50, 16
	local panelWidth = 900
	local gap = 8 -- Space above and below the summary line
	-- Where the rows start: title bar, dropdowns, gap, summary line, gap, column titles
	local contentTop = 28 + 26 + gap + 12 + gap + rowHeight + 2
	local viewer, rows, listArea, copyPanel, copyArea, copyBox, slider = nil, {}, nil, nil, nil, nil, nil
	local summary, hint, columnHeader = nil, nil, nil
	local tabTable, tabString = nil, nil
	local encounters, selectedEncounter = {}, 1
	local logs, selected, offset = {}, 1, 0
	local visible = {}
	local filters = NewFilters()
	local mode = "table"
	local UpdateRows, Refresh

	--------------------------------------------------------------------------------
	-- Widgets
	--
	local function NewColumn(parent, width, justify)
		local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		fs:SetWidth(width)
		fs:SetHeight(rowHeight)
		fs:SetJustifyH(justify or "LEFT")
		fs:SetWordWrap(false)
		return fs
	end

	local function NewRow(parent, index)
		local row = CreateFrame("Frame", nil, parent)
		row:SetHeight(rowHeight)
		row:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -((index - 1) * rowHeight))
		row:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -18, -((index - 1) * rowHeight))

		-- Alternating shading in the same black the Keystones cells use
		row.bg = row:CreateTexture(nil, "BACKGROUND")
		row.bg:SetAllPoints(row)
		row.bg:SetColorTexture(0, 0, 0, index % 2 == 0 and 0.6 or 0.35)

		row.time = NewColumn(row, 46, "RIGHT")
		row.time:SetPoint("TOPLEFT", row, "TOPLEFT", 4, 0)
		row.stage = NewColumn(row, 30, "CENTER")
		row.stage:SetPoint("TOPLEFT", row.time, "TOPRIGHT", 4, 0)
		row.id = NewColumn(row, 54, "RIGHT")
		row.id:SetPoint("TOPLEFT", row.stage, "TOPRIGHT", 4, 0)
		row.duration = NewColumn(row, 48, "RIGHT")
		row.duration:SetPoint("TOPLEFT", row.id, "TOPRIGHT", 4, 0)
		row.state = NewColumn(row, 92, "LEFT")
		row.state:SetPoint("TOPLEFT", row.duration, "TOPRIGHT", 8, 0)
		row.match = NewColumn(row, 180, "LEFT")
		row.match:SetPoint("TOPLEFT", row.state, "TOPRIGHT", 4, 0)

		row.icon = row:CreateTexture(nil, "OVERLAY")
		row.icon:SetSize(rowHeight - 2, rowHeight - 2)
		row.icon:SetPoint("TOPLEFT", row.match, "TOPRIGHT", 4, -1)

		-- The only column that can hold a secret, so it is a plain read-only label
		row.actual = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		row.actual:SetHeight(rowHeight)
		row.actual:SetJustifyH("LEFT")
		row.actual:SetWordWrap(false)
		row.actual:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 3, 1)
		row.actual:SetPoint("TOPRIGHT", row, "TOPRIGHT", -4, 0)
		return row
	end

	local resultColors = {kill = "|cff40ff40", wipe = "|cffff5050"}

	-- e.g. "#3  Mythic  wipe  12-03 21:14  (4:31)", numbered oldest first so a pull keeps its number
	local function PullLabel(log, number)
		local result = log.result
		local resultText = result and format("%s%s|r", resultColors[result] or "|cff909090", Token(result, true)) or format("|cff40ff40%s|r", Token("recording", true))
		local when = log.date and log.date:sub(6, 16) or "?" -- Drop the year and seconds
		local duration = log.duration and format("  |cff909090(%d:%02d)|r", floor(log.duration / 60), floor(log.duration % 60)) or ""
		return format("#%d  |cffffffff%s|r  %s  |cff909090%s|r%s", number, log.difficulty or "?", resultText, when, duration)
	end

	-- Re-reads the logs after a delete (or when opening), keeping the selection as close
	-- to where it was as the remaining logs allow.
	local function ReloadEncounters()
		encounters = GetEncounters()
		if selectedEncounter > #encounters then
			selectedEncounter = #encounters > 0 and #encounters or 1
		end
		local encounter = encounters[selectedEncounter]
		local count = encounter and #encounter.logs or 0
		if selected > count then
			selected = count > 0 and count or 1
		end
		Refresh()
	end

	-- A small delete button. `GetLabels` returns what a click deletes and, optionally, what a
	-- Ctrl-Shift-click deletes. `onDelete` gets true when Ctrl and Shift were held, but only
	-- for a button that offers the Ctrl-Shift-click.
	local function NewDeleteButton(parent, GetLabels, onDelete)
		local button = CreateFrame("Button", nil, parent)
		button:SetSize(20, 20)
		button:SetNormalTexture("Interface\\Buttons\\UI-GroupLoot-Pass-Up")
		button:SetPushedTexture("Interface\\Buttons\\UI-GroupLoot-Pass-Down")
		button:SetHighlightTexture("Interface\\Buttons\\UI-GroupLoot-Pass-Highlight", "ADD")
		-- A disabled texture of its own, so a disabled button always looks the same, even the
		-- one just clicked, which would otherwise keep showing its red pushed texture
		button:SetDisabledTexture("Interface\\Buttons\\UI-GroupLoot-Pass-Up")
		button:GetDisabledTexture():SetDesaturated(true)
		button:GetDisabledTexture():SetAlpha(0.5)
		button:SetScript("OnClick", function()
			local _, all = GetLabels()
			onDelete(all ~= nil and IsControlKeyDown() and IsShiftKeyDown())
			PlaySound(841) -- SOUNDKIT.IG_CHARACTER_INFO_TAB
		end)
		button:SetScript("OnEnter", function(self)
			local single, all = GetLabels()
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:SetText(single)
			if all then
				GameTooltip:AddLine(format("|cffffd200%s|r %s", L.eventLogClick, single), 1, 1, 1)
				GameTooltip:AddLine(format("|cffffd200%s|r %s", L.eventLogCtrlShiftClick, all), 1, 1, 1)
			end
			GameTooltip:AddLine(L.eventLogCannotUndo, 1, 0.3, 0.3)
			GameTooltip:Show()
		end)
		button:SetScript("OnLeave", function() GameTooltip:Hide() end)
		return button
	end

	local function SetDeleteEnabled(button, enabled)
		button:SetEnabled(enabled)
	end

	-- Same tab handling as the Keystones window
	local function SelectTab(tab)
		tab.Left:Hide()
		tab.Middle:Hide()
		tab.Right:Hide()
		tab:Disable()
		tab:SetDisabledFontObject(GameFontHighlightSmall)
		tab.Text:SetPoint("CENTER", tab, "CENTER", 0, -3)
		tab.LeftActive:Show()
		tab.MiddleActive:Show()
		tab.RightActive:Show()
	end

	local function DeselectTab(tab)
		tab.Left:Show()
		tab.Middle:Show()
		tab.Right:Show()
		tab:Enable()
		tab.Text:SetPoint("CENTER", tab, "CENTER", 0, 2)
		tab.LeftActive:Hide()
		tab.MiddleActive:Hide()
		tab.RightActive:Hide()
	end

	local function SetMode(newMode)
		mode = newMode
		if mode == "string" then
			SelectTab(tabString)
			DeselectTab(tabTable)
		else
			SelectTab(tabTable)
			DeselectTab(tabString)
		end
		Refresh()
	end

	local function NewTab(text, onClick)
		local tab = CreateFrame("Button", nil, viewer, "PanelTabButtonTemplate")
		tab:SetSize(50, 26)
		tab:SetClampedToScreen(true)
		tab.Text:SetText(text)
		tab:UnregisterAllEvents() -- Remove events registered by the template
		tab:SetScript("OnClick", function()
			onClick()
			PlaySound(841) -- SOUNDKIT.IG_CHARACTER_INFO_TAB
		end)
		return tab
	end

	local function CreateViewer()
		viewer = CreateFrame("Frame", "BigWigsEventLogFrame", UIParent, "PortraitFrameTemplate")
		viewer:Hide()
		viewer:SetSize(panelWidth, contentTop + (rowCount * rowHeight) + 8)
		viewer:SetPoint("CENTER")
		viewer:SetFrameStrata("DIALOG") -- Below menus and tooltips, so the options and their tooltips show on top
		viewer:SetFrameLevel(1000)
		viewer:SetClampedToScreen(true)
		viewer:SetMovable(true)
		viewer:EnableMouse(true)
		viewer:RegisterForDrag("LeftButton")
		viewer:SetScript("OnDragStart", viewer.StartMoving)
		viewer:SetScript("OnDragStop", viewer.StopMovingOrSizing)
		viewer:SetTitle(L.eventLogTitle)
		viewer:SetTitleOffsets(0, 0)
		viewer:SetBorder("HeldBagLayout")
		viewer:SetPortraitTextureSizeAndOffset(38, -5, 0)
		viewer:SetPortraitTextureRaw("Interface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid.tga")
		tinsert(UISpecialFrames, "BigWigsEventLogFrame") -- Closes on escape

		local slash = viewer.TitleContainer:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		slash:SetJustifyH("RIGHT")
		slash:SetText("/bwlog")
		slash:SetSize(60, 30)
		slash:SetTextColor(0.65, 0.65, 0.65)
		slash:SetPoint("RIGHT", -26, 0)

		-- The BigWigs build, e.g. "v429 (a1b2c3d) alpha", useful to have in a screenshot
		local version, guildVersion = BigWigsAPI.GetVersion()
		local versionText = format("v%d (%s)", version, BigWigsAPI.GetVersionHash())
		if BigWigsLoader.usingBigWigsAlpha and not BigWigsLoader.usingBigWigsRepo then
			versionText = versionText .. " alpha"
		end
		if BigWigsLoader.usingBigWigsGuild then
			versionText = format("%s guild v%d", versionText, guildVersion)
		end
		local versionLabel = viewer.TitleContainer:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		versionLabel:SetJustifyH("LEFT")
		versionLabel:SetText(versionText)
		versionLabel:SetTextColor(0.65, 0.65, 0.65)
		-- Just past the portrait ring, which overlaps the title bar, centred on the bar's height
		versionLabel:SetPoint("LEFT", 40, -1)

		-- Header band: which encounter, which pull, and the filter
		local band = CreateFrame("Frame", nil, viewer)
		band:SetPoint("TOPLEFT", viewer, "TOPLEFT", 8, -28)
		band:SetPoint("TOPRIGHT", viewer, "TOPRIGHT", -8, -28)
		band:SetHeight(26) -- The height of the dropdowns, so the gaps below are measured from them

		-- Jump straight to any encounter
		local encounterDropdown = CreateFrame("DropdownButton", nil, band, "WowStyle1DropdownTemplate")
		encounterDropdown:SetWidth(280)
		encounterDropdown:SetPoint("LEFT", band, "LEFT", 6, 0)
		encounterDropdown:SetDefaultText(format("|cffff5050%s|r", L.eventLogNoLogs))
		encounterDropdown:SetupMenu(function(_, rootDescription)
			rootDescription:SetScrollMode(400)
			for i = 1, #encounters do
				local encounter = encounters[i]
				local count = #encounter.logs
				rootDescription:CreateRadio(
					format("%s |cff909090(%s)|r", encounter.name, format(L.eventLogPulls, count)),
					function(index) return index == selectedEncounter end,
					function(index)
						selectedEncounter = index
						selected, offset = 1, 0
						Refresh()
					end,
					i
				)
			end
		end)
		band.encounterDropdown = encounterDropdown

		band.encounterDelete = NewDeleteButton(band,
			function()
				local encounter = encounters[selectedEncounter]
				return format(L.eventLogDeleteEncounter, encounter and encounter.name or "?"), L.eventLogDeleteAll
			end,
			function(all)
				local encounter = encounters[selectedEncounter]
				if all then
					DeleteAllLogs()
				elseif encounter then
					DeleteEncounter(encounter.key)
				end
				selected, offset = 1, 0
				ReloadEncounters()
			end
		)
		band.encounterDelete:SetPoint("LEFT", encounterDropdown, "RIGHT", 4, 0)

		-- And to any pull of that encounter, newest first
		local pullDropdown = CreateFrame("DropdownButton", nil, band, "WowStyle1DropdownTemplate")
		pullDropdown:SetWidth(320)
		pullDropdown:SetPoint("LEFT", band.encounterDelete, "RIGHT", 12, 0)
		pullDropdown:SetDefaultText(format("|cff909090%s|r", L.eventLogNoPulls))
		pullDropdown:SetupMenu(function(_, rootDescription)
			rootDescription:SetScrollMode(400)
			for i = 1, #logs do
				rootDescription:CreateRadio(
					PullLabel(logs[i], #logs - i + 1),
					function(index) return index == selected end,
					function(index)
						selected, offset = index, 0
						Refresh()
					end,
					i
				)
			end
		end)
		band.pullDropdown = pullDropdown

		band.pullDelete = NewDeleteButton(band,
			function() return L.eventLogDeletePull end, -- Clearing a whole boss is the other button's job
			function()
				if logs[selected] then
					DeleteLog(logs[selected])
				end
				offset = 0
				ReloadEncounters()
			end
		)
		band.pullDelete:SetPoint("LEFT", pullDropdown, "RIGHT", 4, 0)

		-- Which pulls are worth keeping, set up the same way as the filter menu
		local config = CreateFrame("Button", nil, band)
		config:SetSize(20, 20)
		config:SetPoint("RIGHT", band, "RIGHT", -6, 0)
		config:SetNormalTexture("Interface\\Buttons\\UI-OptionsButton")
		config:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
		config:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:SetText(L.eventLogSettings)
			GameTooltip:AddLine(L.eventLogSettingsDesc, 1, 1, 1)
			GameTooltip:Show()
		end)
		config:SetScript("OnLeave", function() GameTooltip:Hide() end)

		local function IsSet(key) return db.profile[key] end
		local function ToggleSetting(key)
			db.profile[key] = not db.profile[key]
			return MenuResponse.Refresh
		end
		local function IsLimit(count) return db.profile.logsPerEncounter == count end
		local function SetLimit(count)
			SetLogsPerEncounter(count)
			ReloadEncounters()
			return MenuResponse.Refresh
		end
		config:SetScript("OnClick", function(self)
			GameTooltip:Hide()
			MenuUtil.CreateContextMenu(self, function(_, rootDescription)
				rootDescription:CreateTitle(L.eventLogKeepNewPulls)
				rootDescription:CreateCheckbox(L.eventLogKillsOnly, IsSet, ToggleSetting, "keepKillsOnly")
				rootDescription:CreateCheckbox(L.eventLogUnmatchedPullsOnly, IsSet, ToggleSetting, "keepUnmatchedOnly")
				rootDescription:CreateDivider()
				rootDescription:CreateTitle(L.eventLogLogsPerEncounter)
				for i = 1, #logsPerEncounterChoices do
					local count = logsPerEncounterChoices[i]
					rootDescription:CreateRadio(tostring(count), IsLimit, SetLimit, count)
				end
			end)
		end)

		viewer.band = band

		summary = viewer:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		summary:SetPoint("TOPLEFT", band, "BOTTOMLEFT", 4, -gap)
		summary:SetPoint("TOPRIGHT", band, "BOTTOMRIGHT", -4, -gap)
		summary:SetHeight(12)
		summary:SetJustifyH("LEFT")
		summary:SetWordWrap(false)

		-- Column headers
		columnHeader = CreateFrame("Frame", nil, viewer)
		columnHeader:SetHeight(rowHeight)
		columnHeader:SetPoint("TOPLEFT", summary, "BOTTOMLEFT", -4, -gap)
		columnHeader:SetPoint("TOPRIGHT", summary, "BOTTOMRIGHT", 4, -gap)
		local headerRow = NewRow(columnHeader, 1)
		columnHeader.row = headerRow
		headerRow:SetPoint("TOPRIGHT", columnHeader, "TOPRIGHT", 0, 0)
		headerRow.bg:SetColorTexture(0, 0, 0, 0.8)
		headerRow.time:SetText(format("|cffffd200%s|r", L.eventLogColumnTime))
		headerRow.stage:SetText(format("|cffffd200%s|r", L.eventLogColumnStage))
		headerRow.id:SetText(format("|cffffd200%s|r", L.eventLogColumnId))
		headerRow.duration:SetText(format("|cffffd200%s|r", L.eventLogColumnDuration))
		headerRow.state:SetText(format("|cffffd200%s|r", L.eventLogColumnState))
		headerRow.match:SetText(format("|cffffd200%s|r", L.eventLogColumnMatch))
		headerRow.actual:SetText(format("|cffffd200%s|r", L.eventLogColumnSecrets))

		-- Row filters, a text button at the end of the column titles so the header keeps its height
		local filterButton = CreateFrame("Button", nil, columnHeader)
		filterButton:SetHeight(rowHeight)
		filterButton:SetPoint("RIGHT", columnHeader, "RIGHT", -6, 0)
		filterButton:SetNormalFontObject(GameFontNormalSmall)
		filterButton:SetHighlightFontObject(GameFontHighlightSmall)
		filterButton:SetText(L.eventLogFilter)
		local filterArrow = filterButton:CreateTexture(nil, "OVERLAY")
		filterArrow:SetTexture("Interface\\Buttons\\Arrow-Down-Up")
		filterArrow:SetSize(12, 12)
		filterArrow:SetPoint("RIGHT", filterButton, "RIGHT", 0, -2)
		filterButton:GetFontString():ClearAllPoints()
		filterButton:GetFontString():SetPoint("RIGHT", filterArrow, "LEFT", -1, 2)
		columnHeader.filterButton = filterButton

		local function ApplyFilters()
			offset = 0
			Refresh()
			return MenuResponse.Refresh -- Keep the menu open to tick several boxes
		end
		local function IsShown(key) return filters[key] end
		local function Toggle(key)
			filters[key] = not filters[key]
			return ApplyFilters()
		end
		filterButton:SetScript("OnClick", function(self)
			MenuUtil.CreateContextMenu(self, function(_, rootDescription)
				rootDescription:CreateTitle(L.eventLogEventType)
				rootDescription:CreateCheckbox(L.eventLogTimelineEvents, IsShown, Toggle, "timeline")
				rootDescription:CreateCheckbox(L.eventLogEncounterWarnings, IsShown, Toggle, "warning")
				rootDescription:CreateDivider()
				rootDescription:CreateTitle(L.eventLogTimelineEvents)
				for i = 1, #timelineFilters do
					local key = timelineFilters[i]
					local label = Token(key, true):gsub("^%l", string.upper) -- Only the first return value
					rootDescription:CreateCheckbox(label, IsShown, Toggle, key)
				end
				rootDescription:CreateDivider()
				rootDescription:CreateButton(L.eventLogUnmatchedOnly, function()
					for key in next, filters do
						filters[key] = false
					end
					filters.timeline, filters.unmatched = true, true
					return ApplyFilters()
				end)
				rootDescription:CreateButton(L.eventLogShowEverything, function()
					filters = NewFilters()
					return ApplyFilters()
				end)
			end)
		end)

		-- Table tab: the rows
		listArea = CreateFrame("Frame", nil, viewer)
		listArea:SetPoint("TOPLEFT", columnHeader, "BOTTOMLEFT", 0, -2)
		listArea:SetPoint("BOTTOMRIGHT", viewer, "BOTTOMRIGHT", -8, 8)
		listArea:EnableMouseWheel(true)
		listArea:SetScript("OnMouseWheel", function(_, delta)
			local maxOffset = #visible - rowCount
			if maxOffset < 0 then maxOffset = 0 end
			offset = offset - (delta * 3)
			if offset < 0 then offset = 0 end
			if offset > maxOffset then offset = maxOffset end
			slider:SetValue(offset)
			UpdateRows()
		end)

		for i = 1, rowCount do
			rows[i] = NewRow(listArea, i)
		end

		slider = CreateFrame("Slider", nil, listArea)
		slider:SetOrientation("VERTICAL")
		slider:SetWidth(12)
		slider:SetPoint("TOPRIGHT", listArea, "TOPRIGHT", -2, 0)
		slider:SetPoint("BOTTOMRIGHT", listArea, "BOTTOMRIGHT", -2, 0)
		slider:SetThumbTexture("Interface\\Buttons\\UI-ScrollBar-Knob")
		slider:GetThumbTexture():SetSize(12, 28)
		slider:SetValueStep(1)
		slider:SetObeyStepOnDrag(true)
		slider:SetScript("OnValueChanged", function(_, value)
			offset = floor(value + 0.5)
			UpdateRows()
		end)
		local sliderBG = slider:CreateTexture(nil, "BACKGROUND")
		sliderBG:SetAllPoints(slider)
		sliderBG:SetColorTexture(0, 0, 0, 0.6)

		-- String tab: the copyable export
		copyPanel = CreateFrame("Frame", nil, viewer)
		copyPanel:SetPoint("TOPLEFT", summary, "BOTTOMLEFT", -4, -gap)
		copyPanel:SetPoint("BOTTOMRIGHT", viewer, "BOTTOMRIGHT", -8, 24)
		copyPanel:Hide()
		local copyBG = copyPanel:CreateTexture(nil, "BACKGROUND")
		copyBG:SetAllPoints(copyPanel)
		copyBG:SetColorTexture(0, 0, 0, 0.6)

		copyArea = CreateFrame("ScrollFrame", nil, copyPanel, "ScrollFrameTemplate")
		copyArea:SetPoint("TOPLEFT", copyPanel, "TOPLEFT", 4, -4)
		copyArea:SetPoint("BOTTOMRIGHT", copyPanel, "BOTTOMRIGHT", -20, 4)

		copyBox = CreateFrame("EditBox", nil, copyArea)
		copyBox:SetMultiLine(true)
		copyBox:SetAutoFocus(false)
		copyBox:SetFontObject(ChatFontNormal)
		copyBox:SetWidth(panelWidth - 44)
		copyBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
		copyArea:SetScrollChild(copyBox)

		hint = viewer:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		hint:SetPoint("BOTTOMLEFT", viewer, "BOTTOMLEFT", 12, 9)
		hint:SetJustifyH("LEFT")
		hint:SetText(L.eventLogCopyHint)
		hint:Hide()

		-- Tabs along the bottom edge, as on the Keystones window
		tabTable = NewTab(L.eventLogTabTable, function() SetMode("table") end)
		tabTable:SetPoint("BOTTOMLEFT", viewer, "BOTTOMLEFT", 10, -25)
		tabString = NewTab(L.eventLogTabString, function() SetMode("string") end)
		tabString:SetPoint("LEFT", tabTable, "RIGHT", 4, 0)
		SelectTab(tabTable)
		DeselectTab(tabString)
	end

	--------------------------------------------------------------------------------
	-- Painting
	--
	function UpdateRows()
		for i = 1, rowCount do
			local row = rows[i]
			local entryIndex = visible[i + offset]
			if not entryIndex then
				row:Hide()
			else
				row:Show()
				local log = logs[selected]
				local pub, sec = EntryParts(log, entryIndex)
				local isWarning = pub.type == "warning"

				row.time:SetText(format("%.1f", pub.time or 0))
				row.stage:SetText(tostring(pub.stage or "-"))
				row.id:SetText(isWarning and "-" or tostring(pub.id or "-"))
				row.duration:SetText(Number(pub.duration, 1))
				row.state:SetText(StateText(pub, true))

				local color = isWarning and warningColors[WarningVerdict(pub)]
					or matchColors[pub.match] or "|cffb0b040"
				row.match:SetText(format("%s%s|r", color, MatchText(pub)))

				if sec and sec.icon then
					row.icon:SetTexture(sec.icon)
					row.icon:Show()
				else
					row.icon:Hide()
				end

				if not sec then
					row.actual:SetText("") -- Restored log, the column is hidden
				elseif isWarning then
					row.actual:SetText(format("|cffffffff%s|r", sec.text))
				else
					row.actual:SetText(format("|cffffffff%s|r  |cff909090%d|r", sec.spellName, sec.spellID))
				end
			end
		end
	end

	-- The filters only apply to the table, so the column titles and the Filter button with
	-- them are hidden on the String tab, which always holds the whole log.
	local function ShowTableOrString(log)
		local isString = mode == "string" and log ~= nil
		columnHeader:SetShown(not isString)
		-- Secrets are never saved, so a restored log has nothing to show in that column
		columnHeader.row.actual:SetShown((not log or log.hasSecrets) and true or false)
		listArea:SetShown(not isString)
		copyPanel:SetShown(isString)
		hint:SetShown(isString)

		local filterButton = columnHeader.filterButton
		filterButton:SetText(IsFiltering(filters) and format("%s |cffff8040(%s)|r", L.eventLogFilter, L.eventLogFilterOn) or L.eventLogFilter)
		filterButton:SetWidth(filterButton:GetFontString():GetStringWidth() + 14)
	end

	function Refresh()
		local encounter = encounters[selectedEncounter]
		logs = encounter and encounter.logs or {}
		local log = logs[selected]

		local band = viewer.band
		-- Regenerating picks up the current lists and selections for the button text
		band.encounterDropdown:SetEnabled(#encounters > 0)
		band.encounterDropdown:GenerateMenu()
		band.pullDropdown:SetEnabled(#logs > 0)
		band.pullDropdown:GenerateMenu()
		SetDeleteEnabled(band.encounterDelete, #encounters > 0)
		SetDeleteEnabled(band.pullDelete, #logs > 0)

		if not log then
			summary:SetText(L.eventLogEmpty)
			visible, offset = {}, 0
			for i = 1, rowCount do rows[i]:Hide() end
			ShowTableOrString(nil)
			return
		end

		-- Rebuild the filtered index
		visible = {}
		for i = 1, log.count or 0 do
			local pub = EntryParts(log, i)
			if pub and PassesFilter(pub, filters) then
				visible[#visible+1] = i
			end
		end

		local unmatched = CountUnmatched(log)
		summary:SetText(format("%s   %s, %s%s|r%s%s",
			log.date or "?", format(L.eventLogEvents, log.count or 0),
			unmatched > 0 and "|cffff5050" or "|cff40ff40", format(L.eventLogUnmatched, unmatched),
			log.truncated and format("   |cffff5050%s|r", L.eventLogTruncated) or "",
			log.hasSecrets and "" or format("   |cff909090%s|r", L.eventLogRestored)))

		local maxOffset = #visible - rowCount
		if maxOffset < 0 then maxOffset = 0 end
		if offset > maxOffset then offset = maxOffset end

		ShowTableOrString(log)
		if mode == "string" then
			copyBox:SetText(BuildCopyText(log))
			copyBox:SetCursorPosition(0)
			copyArea:SetVerticalScroll(0)
			-- Ready to copy straight away
			copyBox:SetFocus()
			copyBox:HighlightText()
		else
			copyBox:ClearFocus() -- Don't keep swallowing key presses on the Table tab
			slider:SetMinMaxValues(0, maxOffset)
			slider:SetValue(offset)
			UpdateRows()
		end
	end

	function ShowViewer()
		if not viewer then
			CreateViewer()
		end
		ReloadEncounters()
		viewer:Show()
	end
end

--------------------------------------------------------------------------------
-- Slash command
--

BigWigsAPI.RegisterSlashCommand("/bwlog", function()
	ShowViewer()
end)

-- Kept in the addon table rather than the public API, this is internal wiring and not
-- something other addons should build on.
addonTable.eventLog = {
	GetLogs = GetLogs,
	GetEncounters = GetEncounters,
	GetCurrentLog = GetCurrentLog,
	GetCopyText = BuildCopyText,
}
