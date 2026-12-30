-------------------------------------------------------------------------------
-- Boss Prototype
-- The API of a module created from `BigWigs:NewBoss`.
--
--### BigWigs:NewBoss (moduleName, instanceId[, journalId])
--
--**Parameters:**
--  - `moduleName`:  [string] a unique module name, usually the boss name
--  - `instanceId`:  [number] the instance id for the zone the boss is located in. Negative ids are used to represent map ids using the map API (usually for world bosses)
--  - `journalId`:  [number] the journal id for the boss, used to translate the boss name (_optional_)
--
--**Returns:**
--  - boss module
--  - [common locale](https://github.com/BigWigsMods/BigWigs/blob/master/Core/Locales/common.enUS.lua) table which holds common locale strings
--
-- @module BossPrototype
-- @alias boss
-- @usage local mod, CL = BigWigs:NewBoss("Argus the Unmaker", 1712, 2031)

local boss = {}
local core, plugins
do
	local _, tbl =...
	core = tbl.core
	plugins = tbl.plugins
	tbl.bossPrototype = boss
end

local BigWigsAPI = BigWigsAPI
local CL = BigWigsAPI:GetLocale("BigWigs: Common")
local LibSpec = LibStub("LibSpecialization")
local loader = BigWigsLoader
local season = loader.season
local isClassic, isRetail, isForever, isModern = loader.isClassic, loader.isRetail, loader.isForever, loader.isModern
local isVanilla, isTBC, isWrath, isCata, isMists = loader.isVanilla, loader.isTBC, loader.isWrath, loader.isCata, loader.isMists
local C_EncounterJournal_GetSectionInfo = (isCata or isMists) and function(key)
	return C_EncounterJournal.GetSectionInfo(key) or BigWigsAPI:GetLocale("BigWigs: Encounter Info")[key]
end or isRetail and C_EncounterJournal.GetSectionInfo or function(key)
	return BigWigsAPI:GetLocale("BigWigs: Encounter Info")[key]
end
local UnitPosition, UnitIsConnected, UnitInPartyIsAI, UnitClass, UnitTokenFromGUID = UnitPosition, UnitIsConnected, UnitInPartyIsAI, UnitClass, loader.UnitTokenFromGUID
local GetSpellName, GetSpellTexture, GetTime = loader.GetSpellName, loader.GetSpellTexture, GetTime
local GetClassColor = C_ClassColor and C_ClassColor.GetClassColor -- XXX [Mainline:✓ MoP:✗ Wrath:✗ Vanilla:✗]
local UnitSpellTargetName, UnitSpellTargetClass, PlayerIsSpellTarget = UnitSpellTargetName, UnitSpellTargetClass, PlayerIsSpellTarget
local UnitGroupRolesAssigned = UnitGroupRolesAssigned
local EJ_GetEncounterInfo = (isCata or isMists) and function(key)
	return EJ_GetEncounterInfo(key) or BigWigsAPI:GetLocale("BigWigs: Encounters")[key]
end or isRetail and EJ_GetEncounterInfo or function(key)
	return BigWigsAPI:GetLocale("BigWigs: Encounters")[key]
end
local SendChatMessage, GetInstanceInfo, SimpleTimer, SetRaidTarget = loader.SendChatMessage, loader.GetInstanceInfo, loader.CTimerAfter, loader.SetRaidTarget
local NewTimedSignalMap = loader.CTimerNewTimedSignalMap
local hasanysecretvalues = hasanysecretvalues or function() return false end -- XXX 12.0 compat
local UnitGUID = loader.UnitGUID
local RegisterAddonMessagePrefix = loader.RegisterAddonMessagePrefix
local format, find, gsub, band, tremove, twipe = string.format, string.find, string.gsub, bit.band, table.remove, table.wipe
local select, type, next, tonumber = select, type, next, tonumber
local PlaySoundFile = loader.PlaySoundFile
local C = core.C
local myName = BigWigsAPI.UnitName("player")
local myNameWithColor
local myLocale = GetLocale()
local hasVoice = BigWigsAPI:HasVoicePack()
local bossUtilityFrame = CreateFrame("Frame")
local petUtilityFrame = CreateFrame("Frame")
local activeNameplateUtilityFrame, inactiveNameplateUtilityFrame = CreateFrame("Frame"), CreateFrame("Frame")
local engagedGUIDs, activeNameplates, nameplateWatcher = {}, {}, nil
local enabledModules, unitTargetScans, scheduledEvents, ieeuEvents = {}, {}, {}, {}
local scheduledCallbacksByID, scheduledCallbacksByName = {}, {}
local allowedEvents = {}
local difficulty, maxPlayers
local UpdateDispelStatus, UpdateInterruptStatus = nil, nil
local myGUID, myRole, myRolePosition
local myGroupGUIDs = {}
local solo = false
local classColorMessages = true
local englishSayMessages = false
do -- Update some data that may be called at the top of modules (prior to initialization)
	local _, _, diff, _, currentMaxPlayers = GetInstanceInfo()
	difficulty, maxPlayers = diff, currentMaxPlayers
	myGUID = UnitGUID("player")
	local function update()
		local _, role, position = LibSpec.MySpecialization()
		myRole, myRolePosition = role, position
		UpdateDispelStatus()
		UpdateInterruptStatus()
	end
	LibSpec.RegisterPlayerSpecChange({}, update)
end
local updateData = function(module)
	myGUID = UnitGUID("player")
	hasVoice = BigWigsAPI:HasVoicePack()

	local messages = plugins.Messages
	if messages and not messages.db.profile.classcolor then
		classColorMessages = false
	else
		classColorMessages = true
	end

	if loader.db.profile.englishSayMessages then
		englishSayMessages = true
	else
		englishSayMessages = false
	end

	local _, _, diff, _, currentMaxPlayers = GetInstanceInfo()
	difficulty, maxPlayers = diff, currentMaxPlayers
	module.isLittleWigs = loader:IsLittleWigsZone(module.instanceId or (module.mapId and -module.mapId))

	local _, role, position = LibSpec.MySpecialization()
	myRole, myRolePosition = role, position

	UpdateDispelStatus()
	UpdateInterruptStatus()

	solo = true
	myGroupGUIDs = {}
	for unit in module:IterateGroup() do
		local guid = UnitGUID(unit)
		myGroupGUIDs[guid] = true
		if solo and myGUID ~= guid and UnitIsConnected(unit) and (not isRetail or not UnitInPartyIsAI(unit) or (module:MobId(guid) ~= 210759 and module:MobId(guid) ~= 248567)) then -- Don't include Brann/Valeera (Delves)
			solo = false
		end
	end
end

-------------------------------------------------------------------------------
-- Metatables
--

local metaMap = {__index = function(self, key) self[key] = {} return self[key] end}
local eventMap = setmetatable({}, metaMap)
local unitEventMap = setmetatable({}, metaMap)
local widgetEventMap = setmetatable({}, metaMap)
local icons
do
	local inBuilt = { -- Icons that are missing on classic
		["misc_arrowdown"] = "Interface\\AddOns\\BigWigs\\Media\\Icons\\misc_arrowdown.tga",
		["misc_arrowleft"] = "Interface\\AddOns\\BigWigs\\Media\\Icons\\misc_arrowleft.tga",
		["misc_arrowlup"] = "Interface\\AddOns\\BigWigs\\Media\\Icons\\misc_arrowlup.tga",
		["misc_arrowright"] = "Interface\\AddOns\\BigWigs\\Media\\Icons\\misc_arrowright.tga",
	}
	icons = setmetatable({}, {__index =
		function(self, key)
			local value
			if type(key) == "number" then
				if key > 8 then
					value = GetSpellTexture(key)
					if not value then
						core:Error(format("The spell id %q has no icon texture but is being used as an icon in a boss module.", key))
					end
				elseif key > 0 then
					-- Texture id list for raid icons 1-8 is 137001-137008. Base texture path is Interface\\TARGETINGFRAME\\UI-RaidTargetingIcon_%d
					value = key + 137000
				else
					local tbl = C_EncounterJournal_GetSectionInfo(-key)
					if not tbl or not tbl.abilityIcon then
						core:Error(format("The journal id %q has no icon texture but is being used as an icon in a boss module.", key))
					else
						value = tbl.abilityIcon
					end
				end
			else
				if inBuilt[key] then
					value = inBuilt[key]
				else
					value = "Interface\\Icons\\" .. key
				end
			end
			self[key] = value
			return value
		end
	})
end
local spells = setmetatable({}, {__index =
	function(self, key)
		local value
		if key > 0 then
			value = GetSpellName(key)
			if not value then
				value = "INVALID"
				core:Print(format("An invalid spell id (%d) is being used in a boss module.", key))
			end
		else
			local tbl = C_EncounterJournal_GetSectionInfo(-key)
			if not tbl then
				value = "INVALID"
				core:Print(format("An invalid journal id (%d) is being used in a boss module.", key))
			else
				value = tbl.title
			end
		end
		self[key] = value
		return value
	end
})
local bossNames = setmetatable({}, {__index =
	function(self, key)
		local name = EJ_GetEncounterInfo(key)
		if name then
			self[key] = name
			return name
		else
			core:Print(format("An invalid boss name id (%d) is being used in a boss module.", key))
			self[key] = ""
			return ""
		end
	end
})

-------------------------------------------------------------------------------
-- Core module functionality
-- @section core
--

--- Register the module to enable on mob id.
-- @number ... Any number of mob ids
function boss:RegisterEnableMob(...)
	self._enableMobsTemp = {...}
end

--- Check if a specific mob id would enable this module.
-- @number mobId A singular specific mob id
-- @return true or nil
function boss:IsEnableMob(mobId)
	return self.enableMobs[mobId]
end

do
	local trashModuleList = {}
	--- Mark this module as being a module for trash mobs
	-- @bool isTrashModule If true, this module is marked as a trash module and the display name is changed to "Trash"
	function boss:SetTrashModule(isTrashModule)
		if isTrashModule then
			trashModuleList[self] = true
			self.displayName = CL.trash
		end
	end

	--- Check if this is a module for trash mobs
	-- @return boolean
	function boss:IsTrashModule()
		return trashModuleList[self] or false
	end
end

do
	local enabledOnInstanceEntryModuleList = {}
	--- Mark this module as being a module that enables when entering the instance
	-- @bool shouldEnable
	function boss:SetEnabledOnInstanceEntry(shouldEnable)
		if shouldEnable then
			enabledOnInstanceEntryModuleList[self] = true
		end
	end

	--- Check if this module should be enabled when entering the instance
	-- @return boolean
	function boss:IsEnabledOnInstanceEntry()
		return enabledOnInstanceEntryModuleList[self] or false
	end
end

do
	local worldModuleList = {}
	--- Mark this module as being a module for world bosses
	-- @bool isWorldModule If true, this module is marked as a world module
	function boss:SetWorldModule(isWorldModule)
		if isWorldModule then
			worldModuleList[self] = true
		end
	end

	--- Check if this is a module for world bosses
	-- @return boolean
	function boss:IsWorldModule()
		return worldModuleList[self] or false
	end
end

do
	local rangeCheckModuleList = {}
	--- Mark this module as using range checking API.
	-- @bool isUsingRangeChecks If true, this module is marked as using range checking API
	function boss:SetUsesRangeChecks(isUsingRangeChecks)
		if isUsingRangeChecks then
			rangeCheckModuleList[self] = true
		end
	end

	--- Check if this is module is marked as using range checking API.
	-- @return boolean
	function boss:IsUsingRangeChecks()
		return rangeCheckModuleList[self] or false
	end
end

--- Set this module to have custom timers and stop listening to Blizzard's timeline timers.
-- @bool useCustomTimers When true, disables listening to Blizz timeline timers
-- @bool noAfterBossError When true, no error will be shown to the user at the end of the boss encounter if :ErrorForTimelineEvent was triggered
function boss:UseCustomTimers(useCustomTimers, noAfterBossError)
	if useCustomTimers then
		self.useCustomTimers = true
		if noAfterBossError then
			self.noAfterBossError = true
		end
	end
end

--- Check if this module should show custom timer bars.
-- @return true or nil
function boss:ShouldShowBars()
	if self.useCustomTimers and plugins.Timeline then
		-- XXX should probably add an API in Timeline instead of accessing the db directly >.> like :CanShowCustom()
		local timelineDB = plugins.Timeline.db.profile
		return timelineDB.timersMode == "enhanced" or timelineDB.timersMode == "dev"
	end
end

--- Set the encounter id for this module. (As used by events ENCOUNTER_START, ENCOUNTER_END & BOSS_KILL)
-- If this is set, no engage or wipe checking is required. The module will use this id and all engage/wipe checking will be handled automatically.
-- @number encounterId The encounter id
-- @within Enable triggers
function boss:SetEncounterID(encounterId)
	local encounterIdType = type(encounterId)
	if encounterIdType == "number" then
		self.engageId = encounterId
	elseif encounterIdType == "table" then
		self.extraEncounterIDs = {}
		for i = 1, #encounterId do
			local actualId = encounterId[i]
			local actualIdType = type(actualId)
			if actualIdType ~= "number" then
				core:Error(("Module %q tried to set an invalid encounter ID at position #%d. Expected number, got %s."):format(self.moduleName, i, actualIdType))
			elseif i > 1 then
				self.extraEncounterIDs[actualId] = true
				self.extraEncounterIDs[#self.extraEncounterIDs+1] = actualId
			else
				self.engageId = actualId
			end
		end
	else
		core:Error(("Module %q tried to set an invalid encounter ID. Expected number or table, got %s."):format(self.moduleName, encounterIdType))
	end
end

--- Get the encounter id used for this module. (As used by events ENCOUNTER_START, ENCOUNTER_END & BOSS_KILL)
-- @return number
-- @within Enable triggers
function boss:GetEncounterID()
	if self.extraEncounterIDs then
		return self.engageId, unpack(self.extraEncounterIDs)
	else
		return self.engageId
	end
end

--- Check if a specific encounter ID is registered this module.
-- @number encounterId A singular specific encounter ID
-- @return boolean
-- @within Enable triggers
function boss:IsEncounterID(encounterId)
	return encounterId == self.engageId or (self.extraEncounterIDs and self.extraEncounterIDs[encounterId])
end

--- Get the zone ID used for this module.
-- @return number
-- @within Enable triggers
function boss:GetZoneID()
	if self.mapId then
		return self.mapId
	else
		if type(self.instanceId) == "table" then
			return unpack(self.instanceId)
		else
			return self.instanceId
		end
	end
end

--- Check if a specific zone ID is registered for this module.
-- @number zoneId A singular specific zone ID
-- @return boolean
-- @within Enable triggers
function boss:IsZoneID(zoneId)
	if self.mapId then
		return self.mapId == zoneId
	else
		if type(self.instanceId) == "table" then
			for i = 1, #self.instanceId do
				if self.instanceId[i] == zoneId then
					return true
				end
			end
		else
			return self.instanceId == zoneId
		end
	end
end

--- Set the journal id used for this module. (As used by the dungeon journal)
-- Usually not set directly, but via the :NewBoss API
-- @number journalId The journal id
-- @within Enable triggers
function boss:SetJournalID(journalId)
	if type(journalId) == "number" then
		self.journalId = journalId
	end
end

--- Get the journal id used for this module. (As used by the dungeon journal)
-- @return number
-- @within Enable triggers
function boss:GetJournalID()
	local journalId = self.journalId
	if type(journalId) == "number" then
		return journalId
	end
end

--- Set the time in seconds before the boss respawns after a wipe.
-- Used by the `Respawn` plugin to show a bar for the respawn time.
-- @number seconds The respawn time
-- @within Enable triggers
function boss:SetRespawnTime(seconds)
	if type(seconds) == "number" then
		self.respawnTime = seconds
	end
end

--- Get the time in seconds before the boss respawns after a wipe.
-- @return number
-- @within Enable triggers
function boss:GetRespawnTime()
	local respawnTime = self.respawnTime
	if type(respawnTime) == "number" then
		return respawnTime
	end
end

--- The map id the boss should be listed under in the configuration menu, generally used for world bosses.
-- @within Enable triggers
boss.otherMenu = nil

--- Allow a module to activate the "win" functionality of BigWigs.
-- When a boss is defeated, this boolean will allow a module to "win" even if it doesn't have a valid journal ID.
-- @within Enable triggers
function boss:SetAllowWin(bool)
	if bool then
		self.allowWin = true
	else
		self.allowWin = nil
	end
end

--- Check if a module has a "win" condition.
-- @return boolean
-- @within Enable triggers
function boss:GetAllowWin()
	return self.allowWin and true or false
end

--- Set private aura spell IDs. [DEPRECATED]
-- @param spellIDTable the options table
function boss:SetPrivateAuraSounds(spellIDTable)
	return false
end

--- Check if a module has private aura sounds. [DEPRECATED]
-- @return boolean
function boss:HasPrivateAuraSounds()
	return false
end

--- Check if a module option is enabled.
-- This is a wrapper around the self.db.profile[key] table.
-- @return boolean or number, depending on option type
function boss:GetOption(key)
	return self.db.profile.toggles[key]
end

--- Module enabled check.
-- A module is either enabled or disabled.
-- @return true or nil
function boss:IsEnabled()
	return self.enabled
end

--- Module engaged check.
-- A module is either engaged in combat or not.
-- @return true or nil
function boss:IsEngaged()
	return self.isEngaged
end

--- Check what stage of the encounter the module is set to.
-- @return number
function boss:GetStage()
	return self.stage
end

--- Set a module to a specific stage of the encounter
-- @number stage the stage to set the module to
function boss:SetStage(stage)
	if stage > 0 then
		self.stage = stage
		if self:IsEngaged() then
			self.stageTime = GetTime()
			self:SendMessage("BigWigs_SetStage", self, stage)
		end
	end
end

do
	local sortOrder = {}

	--- Set this module's sort order in the encounter list.
	-- The list is sorted by value, lower first; the default is 0 and equal values keep registration order.
	-- @number order Sort value
	function boss:SetSortOrder(order)
		if type(order) == "number" then
			sortOrder[self] = order
		end
	end

	--- Get this module's sort order.
	-- @return number Sort order, or 0 if none is set
	function boss:GetSortOrder()
		return sortOrder[self] or 0
	end
end

do
	local menuArt = {
		MESSAGE = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Messages",
		ME_ONLY = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\MeOnly",
		SOUND = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Sounds",
		ICON = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Markers",
		FLASH = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Flash",
		PULSE = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Pulse",
		PROXIMITY = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Proximity",
		ALTPOWER = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\AltPower",
		INFOBOX = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Info",
		COUNTDOWN = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Countdown",
		CASTBAR_COUNTDOWN = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Countdown",
		SAY = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Say",
		SAY_COUNTDOWN = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\SayCountdown",
		VOICE = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Voice",
		BAR = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Bars",
		CASTBAR = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Bars",
		NAMEPLATE = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Nameplates",
		TANK = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Role_Tank",
		HEALER = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Role_Healer",
		EMPHASIZE = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\EmphasizeMessage",
		ME_ONLY_EMPHASIZE = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\EmphasizeMessageMeOnly",
		DISPEL = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Dispel",
		PRIVATE = "Interface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Private",
	}
	--- Fetch the path to a specific menu icon
	-- @string menuIcon the specific menu icon to fetch the path for
	-- @return string
	function boss:GetMenuIcon(menuIcon)
		return menuArt[menuIcon]
	end
end

--- Create a log entry in the Transcriptor addon if it is running
-- @param ... any number of values to concatenate into the log entry
function boss:Debug(...)
	if Transcriptor then
		Transcriptor:AddCustomEvent("BigWigs_Debug", "BigWigs", self.moduleName, ...)
	end
end

--- Show an error after the encounter has ended
-- @string message the message to show to the user
-- @bool chatOnly if the message should only be shown in chat, and not sent to the error handler
function boss:Error(message, chatOnly)
	if chatOnly then
		if not self.errorChatPrints then
			self.errorChatPrints = {}
		end
		self.errorChatPrints[#self.errorChatPrints+1] = message
	else
		if not self.errorMessages then
			self.errorMessages = {}
		end
		self.errorMessages[#self.errorMessages+1] = message
	end
end

do
	--- Report a timeline event the module could not map. The event log records it, and a single
	-- message pointing at /bwlog is printed after the encounter has ended.
	-- @param eventInfo The event information table from the ENCOUNTER_TIMELINE_EVENT_ADDED events
	function boss:ErrorForTimelineEvent(eventInfo)
		self:SendMessage("BigWigs_TimelineEventUnmatched", self, eventInfo) -- For the event log, sent regardless of the timers mode
		local option = plugins.Timeline and plugins.Timeline.db.profile.timersMode
		if option ~= "dev" and option ~= "enhanced" then -- only tell the user if we are showing enhanced info
			return
		end
		local stage = self:GetStage() or 0
		self.unmappedTimelineEvents = true
		self:Debug(("TL event ID %d after %.1fs (stage %s) was missed."):format(eventInfo.id, GetTime() - self.stageTime, stage))
	end
end

-------------------------------------------------------------------------------
-- Timeline events
-- @section timeline
--

local resetTimelineData, cleanupTimelineData
do
	local GetEventState = isRetail and C_EncounterTimeline.GetEventState or nil
	local sourceEncounter = 0 -- Enum.EncounterTimelineEventSource.Encounter
	local stateActive, statePaused, stateFinished, stateCanceled = 0, 1, 2, 3 -- Enum.EncounterTimelineEventState
	local backupBarText = "[B] %s"
	local invalidHandler = "Module %q tried to set an invalid timeline handler. Expected a method name or function, got %s."
	local missingMethod = "Module %q tried to set the timeline handler to the method %q, but it doesn't exist in the module."

	local timelineHandlers = {} -- [module] = {func = method name or function used to match events, batched = boolean}
	local timelineBars = {} -- [module] = {[barInfo] = true}, every bar that hasn't ended
	local timelineBarsByID = {} -- [module] = {[eventId] = barInfo}, only while the event exists, ids are reused
	local backupTimelineBars = {} -- [module] = {[eventId] = true}
	local timelineBatches = {} -- [module] = events waiting to be matched together

	function resetTimelineData(module)
		timelineBars[module] = {}
		timelineBarsByID[module] = {}
		backupTimelineBars[module] = {}
		timelineBatches[module] = nil
	end

	function cleanupTimelineData(module)
		local backupBars = backupTimelineBars[module]
		if backupBars then
			for eventId in next, backupBars do
				module:SendMessage("BigWigs_StopBar", nil, nil, eventId)
			end
		end
		timelineHandlers[module] = nil
		timelineBars[module] = nil
		timelineBarsByID[module] = nil
		backupTimelineBars[module] = nil
		timelineBatches[module] = nil
	end

	--- Set the function this module uses to match encounter timeline events to spells.
	-- Also registers the module for the ENCOUNTER_TIMELINE_EVENT_* events.
	--
	-- The handler is called with the event information table and returns one of:
	--
	-- * a `barInfo` table when the event was matched, a bar is started and tracked until it ends
	-- * `false` when the event should be ignored
	-- * `nil` when the event is unknown, a backup bar is shown and the event is reported
	--
	-- The fields of `barInfo` a module can set:
	--
	-- * `key` the option key
	-- * `msg` the bar text
	-- * `icon` the bar icon
	-- * `duration` replaces the duration of the event, a number or {remaining duration, max duration, max queue duration}
	-- * `queue` if true, the bar waits at zero until the event ends instead of for the queue time of the event (`:CDBar` instead of `:Bar`)
	-- * `offset` seconds to keep the bar running after the event finishes, added to the duration
	-- * `finishOnDuration` if true, the bar finishes when its duration (without the offset) runs out, unless its event ends it first
	-- * `ignoreState` if true, the bar isn't affected by the state of the event
	-- * `noBar` if true, no bar is started, for modules that start the bar themselves
	-- * `noStopBar` if true, the bar isn't stopped when it ends
	-- * `onOffset` called when the event finishes and the bar still has its offset to go
	-- * `onFinished` called when the bar finishes, after the offset
	-- * `onCanceled` called when the event is canceled
	--
	-- The callbacks are called with `barInfo, eventId, module`. The prototype adds `eventID`, `startTime` and `endTime`,
	-- the times are moved when the event was paused.
	--
	-- A module can define `:OnTimelineStateChanged(eventId, state)`, which is called before a state change is processed.
	-- Return true to stop the prototype from processing it, the module then has to end the bar using `:StopTimelineBar`.
	-- @param func method name or function used to match events within Timeline events
	-- @bool[opt] batched if true, all the events added in the same frame are matched together on the next frame.
	-- The handler is still called for every event, with a table of all the events in the batch as the second argument.
	function boss:SetTimelineHandler(func, batched)
		local funcType = type(func)
		if funcType ~= "string" and funcType ~= "function" then
			core:Error(format(invalidHandler, self.moduleName, funcType))
			return
		elseif funcType == "string" and not self[func] then
			core:Error(format(missingMethod, self.moduleName, func))
			return
		end
		timelineHandlers[self] = {func = func, batched = batched}
		self:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_ADDED", "OnTimelineEventAdded")
		self:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_STATE_CHANGED", "OnTimelineEventStateChanged")
		self:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_REMOVED", "OnTimelineEventRemoved")
	end

	local function runCallback(module, barInfo, callback)
		if callback and module:ShouldShowBars() and (callback == barInfo.onCanceled or not module:IsWiping()) then
			callback(barInfo, barInfo.eventID, module)
		end
	end

	--- Check whether any bar matched by this module's timeline handler is still running.
	-- A gap with none running usually means the boss is between phases.
	-- @return boolean
	function boss:HasActiveTimelineBars()
		local bars = timelineBars[self]
		return bars ~= nil and next(bars) ~= nil
	end

	local noBars = {}
	--- Iterate over the bars matched by this module's timeline handler that are still running.
	-- Bars can be stopped while iterating, but not started.
	-- @usage for barInfo in self:IterateTimelineBars() do ... end
	function boss:IterateTimelineBars()
		return next, timelineBars[self] or noBars
	end

	--- Get the bar info that was matched for a timeline event.
	-- @number eventId the timeline event id
	-- @return barInfo, or nil if the event wasn't matched or has ended
	function boss:GetTimelineBarInfo(eventId)
		local bars = timelineBarsByID[self]
		return bars and bars[eventId]
	end

	--- Get the time left on a bar matched by this module's timeline handler, including its offset.
	-- Unlike `:BarTimeLeft` this also works when the user has disabled the bar.
	-- @param barInfo the bar info
	-- @return remaining duration, max duration
	function boss:GetTimelineBarTimeLeft(barInfo)
		if barInfo.ended or not barInfo.endTime then return 0, 0 end
		local remaining = barInfo.endTime - (barInfo.pausedAt or GetTime())
		return remaining > 0 and remaining or 0, barInfo.maxTime
	end

	do
		local function sortByEndTime(a, b)
			local now = GetTime()
			return a.endTime - (a.pausedAt or now) < b.endTime - (b.pausedAt or now)
		end

		--- Get the running bar matched by this module's timeline handler for an option key.
		-- @param key the option key
		-- @return barInfo of the bar closest to expiring, or nil if there are none
		-- @return if there are multiple bars, a table of all of them sorted by the time left
		function boss:GetTimelineBarInfoByKey(key)
			local found
			for barInfo in self:IterateTimelineBars() do
				if barInfo.key == key then
					found = found or {}
					found[#found+1] = barInfo
				end
			end
			if not found then return end
			if #found == 1 then
				return found[1]
			end
			table.sort(found, sortByEndTime)
			return found[1], found
		end
	end

	local function cancelBarTimers(module, barInfo)
		if barInfo.finishTimer then
			module:CancelTimer(barInfo.finishTimer)
			barInfo.finishTimer = nil
		end
		if barInfo.offsetTimer then
			module:CancelTimer(barInfo.offsetTimer)
			barInfo.offsetTimer = nil
		end
	end

	local function endBar(module, barInfo, callback)
		barInfo.ended = true
		cancelBarTimers(module, barInfo)
		timelineBars[module][barInfo] = nil
		if timelineBarsByID[module][barInfo.eventID] == barInfo then
			timelineBarsByID[module][barInfo.eventID] = nil
		end
		if not barInfo.noStopBar then
			module:StopBar(barInfo.msg)
		end
		runCallback(module, barInfo, callback)
	end

	--- Stop a bar matched by this module's timeline handler and stop tracking it.
	-- @param bar the timeline event id, or the bar info
	-- @bool[opt] runCallbacks if true, the `onFinished` callback is called
	function boss:StopTimelineBar(bar, runCallbacks)
		local barInfo = bar
		if type(bar) ~= "table" then
			barInfo = self:GetTimelineBarInfo(bar)
		end
		if not barInfo or not barInfo.startTime or barInfo.ended or not timelineBars[self] then return end
		endBar(self, barInfo, runCallbacks and barInfo.onFinished)
	end

	-- The event finished or the duration ran out, whichever is first
	local function finishBar(module, barInfo)
		if barInfo.ended or barInfo.offsetTimer then return end
		cancelBarTimers(module, barInfo)
		if barInfo.offset then
			barInfo.offsetTimer = module:ScheduleTimer("StopTimelineBar", barInfo.offset, barInfo, true)
			runCallback(module, barInfo, barInfo.onOffset)
		else
			endBar(module, barInfo, barInfo.onFinished)
		end
	end

	local function startFinishTimer(module, barInfo)
		if barInfo.finishOnDuration then
			local remaining = barInfo.endTime - (barInfo.offset or 0) - GetTime()
			barInfo.finishTimer = module:ScheduleTimer(finishBar, remaining > 0 and remaining or 0, module, barInfo)
		end
	end

	local function pauseBar(module, barInfo)
		if barInfo.pausedAt then return end
		barInfo.pausedAt = GetTime()
		cancelBarTimers(module, barInfo)
		if module:ShouldShowBars() then
			module:PauseBar(barInfo.key, barInfo.msg)
		end
	end

	local function resumeBar(module, barInfo)
		if not barInfo.pausedAt then return end
		local pauseLength = GetTime() - barInfo.pausedAt
		barInfo.pausedAt = nil
		barInfo.startTime = barInfo.startTime + pauseLength
		barInfo.endTime = barInfo.endTime + pauseLength
		startFinishTimer(module, barInfo)
		if module:ShouldShowBars() then
			module:ResumeBar(barInfo.key, barInfo.msg)
		end
	end

	local function startBar(module, eventInfo, barInfo)
		local eventId = eventInfo.id
		local time, maxTime, queueTime = barInfo.duration or eventInfo.duration, nil, nil
		if type(time) == "table" then
			time, maxTime, queueTime = time[1], time[2], time[3]
		end
		if barInfo.offset then
			time = time + barInfo.offset
			maxTime = maxTime and maxTime + barInfo.offset
		end

		-- A module can hand back a bar info that was used before
		barInfo.ended = nil
		barInfo.pausedAt = nil
		barInfo.eventID = eventId
		barInfo.startTime = GetTime()
		barInfo.endTime = barInfo.startTime + time
		barInfo.maxTime = maxTime or time
		timelineBars[module][barInfo] = true
		timelineBarsByID[module][eventId] = barInfo

		if not barInfo.noBar and time > 0 and module:ShouldShowBars() then
			if barInfo.queue then
				module:CDBar(barInfo.key, {time, maxTime, queueTime}, barInfo.msg, barInfo.icon, eventId)
			else
				if queueTime == nil then
					queueTime = eventInfo.maxQueueDuration
				end
				module:Bar(barInfo.key, {time, maxTime, queueTime}, barInfo.msg, barInfo.icon, eventId)
			end
		end
		startFinishTimer(module, barInfo)
		if not barInfo.ignoreState and GetEventState(eventId) == statePaused then
			pauseBar(module, barInfo)
		end
	end

	local function startBackupBar(module, eventInfo)
		local eventId = eventInfo.id
		backupTimelineBars[module][eventId] = true
		module:SendMessage("BigWigs_StartBar", nil, nil, format(backupBarText, eventInfo.spellName), eventInfo.duration, eventInfo.iconFileID, eventInfo.maxQueueDuration, nil, eventId, eventId)
		if GetEventState(eventId) == statePaused then
			module:SendMessage("BigWigs_PauseBar", nil, nil, eventId)
		end
	end

	-- Called by the prototype for every event a module has a timeline handler for.
	-- Modules only need to call this directly when they match events outside of their timeline handler.
	-- @param eventInfo the event information table from ENCOUNTER_TIMELINE_EVENT_ADDED
	-- @param[opt] barInfo the result of matching the event, see `:SetTimelineHandler`
	-- @within Timeline events
	function boss:HandleTimelineEvent(eventInfo, barInfo)
		if not timelineBars[self] then return end

		self:SendMessage("BigWigs_TimelineEventInfo", self, eventInfo, barInfo)

		if barInfo then
			startBar(self, eventInfo, barInfo)
		elseif barInfo == nil and self:ShouldShowBars() then
			self:ErrorForTimelineEvent(eventInfo)
			startBackupBar(self, eventInfo)
		end
	end

	local function updateState(module, eventId, state)
		if module.OnTimelineStateChanged and module:OnTimelineStateChanged(eventId, state) then return end -- Handled by the module
		if not timelineBars[module] then return end

		local barInfo = timelineBarsByID[module][eventId]
		if barInfo then
			-- With the offset running the event has already finished
			if barInfo.ignoreState or barInfo.offsetTimer then return end

			if state == stateFinished then
				finishBar(module, barInfo)
			elseif state == stateCanceled then
				endBar(module, barInfo, barInfo.onCanceled)
			elseif state == statePaused then
				pauseBar(module, barInfo)
			elseif state == stateActive then
				resumeBar(module, barInfo)
			end
		elseif backupTimelineBars[module][eventId] then
			if state == statePaused then
				module:SendMessage("BigWigs_PauseBar", nil, nil, eventId)
			elseif state == stateFinished or state == stateCanceled then
				module:SendMessage("BigWigs_StopBar", nil, nil, eventId)
			elseif state == stateActive then
				module:SendMessage("BigWigs_ResumeBar", nil, nil, eventId)
			end
		end
	end

	-- Every event is finished or canceled before it is removed, so this only has to clean up.
	-- A bar that still has a timer running outlives its event and stays tracked until it ends.
	local function removeEvent(module, eventId)
		local barInfo = timelineBarsByID[module][eventId]
		if barInfo then
			timelineBarsByID[module][eventId] = nil
			if not barInfo.finishTimer and not barInfo.offsetTimer then
				timelineBars[module][barInfo] = nil
			end
		end
		backupTimelineBars[module][eventId] = nil
	end

	local function matchEvent(module, eventInfo, events)
		local func = timelineHandlers[module].func
		if type(func) == "function" then
			return func(module, eventInfo, events)
		end
		return module[func](module, eventInfo, events)
	end

	local function dispatchBatch(module, batch)
		if timelineBatches[module] ~= batch then return end -- Disabled since
		timelineBatches[module] = nil
		if module:IsWiping() then return end

		local events = batch.events
		for i = 1, #events do
			local eventInfo = events[i]
			module:HandleTimelineEvent(eventInfo, matchEvent(module, eventInfo, events))
			if not timelineHandlers[module] then return end -- Disabled by a handler or callback
		end
		-- Catch up on what happened to the events while they were waiting
		for i = 1, #events do
			local eventId = events[i].id
			local pending = batch.pending[eventId]
			if pending.state then
				updateState(module, eventId, pending.state)
				if not timelineBars[module] then return end
			end
			if pending.removed then
				removeEvent(module, eventId)
			end
		end
	end

	function boss:OnTimelineEventAdded(_, eventInfo)
		if eventInfo.source ~= sourceEncounter or self:IsWiping() then return end

		local handler = timelineHandlers[self]
		if not handler then return end

		if handler.batched then
			local batch = timelineBatches[self]
			if not batch then
				batch = {events = {}, pending = {}}
				timelineBatches[self] = batch
				self:ScheduleTimer(dispatchBatch, 0, self, batch)
			end
			batch.events[#batch.events+1] = eventInfo
			batch.pending[eventInfo.id] = {}
		else
			self:HandleTimelineEvent(eventInfo, matchEvent(self, eventInfo))
		end
	end

	function boss:OnTimelineEventStateChanged(_, eventId)
		if not timelineBars[self] then return end

		local state = GetEventState(eventId)
		local batch = timelineBatches[self]
		if batch and batch.pending[eventId] then
			batch.pending[eventId].state = state
		else
			updateState(self, eventId, state)
		end
	end

	function boss:OnTimelineEventRemoved(_, eventId)
		if not timelineBars[self] then return end

		local batch = timelineBatches[self]
		if batch and batch.pending[eventId] then
			batch.pending[eventId].removed = true
		else
			removeEvent(self, eventId)
		end
	end
end

function boss:Initialize()
	if NewTimedSignalMap then
		local state
		state = {
			callbacks = {},
			map = NewTimedSignalMap(function(id)
				local func = state.callbacks[id]
				if func then
					state.callbacks[id] = nil
					func()
				end
			end),
		}
		scheduledCallbacksByID[self] = state
	end
	core:RegisterBossModule(self.moduleName)
end
function boss:Enable(isWipe)
	if not self:IsEnabled() then
		self.enabled = true

		local isWiping = isWipe == true
		self:Debug("Enabling module", self:GetEncounterID())

		updateData(self)
		self.sayCountdowns = {}
		scheduledEvents[self] = {}
		resetTimelineData(self)

		-- Update enabled modules list
		for i = #enabledModules, 1, -1 do
			local module = enabledModules[i]
			if module == self then return end
		end
		enabledModules[#enabledModules+1] = self

		if self:GetEncounterID() then
			self:RegisterEvent("ENCOUNTER_END", "EncounterEnd")
		end

		local _, class = UnitClass("player")
		if class == "WARLOCK" or (class == "HUNTER" and isCata) then
			petUtilityFrame:RegisterUnitEvent("UNIT_PET", "player")
		end

		if self:IsUsingRangeChecks() then
			self:CacheItemsForRangeChecks()
		end

		if type(self.OnBossEnable) == "function" then self:OnBossEnable() end

		if self:IsAnyEncounterInProgress() and not isWiping then -- Safety. ENCOUNTER_END might fire whilst IsEncounterInProgress is still true and engage a module.
			self:CheckForEncounterEngage("NoEngage") -- Prevent engaging if enabling during a boss fight (after a DC)
		end

		if not isWiping then
			self:SendMessage("BigWigs_OnBossEnable", self)
		end
	end
end
--- Returns the version of the addon owning this module
-- e.g. "422#abc1234" or "v12.1.0"
function boss:GetVersion()
	if self.isLittleWigs then
		return loader.littlewigsVersion or "unknown"
	end
	local version = BigWigsAPI.GetVersion()
	return ("%d#%s"):format(version, BigWigsAPI.GetVersionHash())
end

function boss:Disable(isWipe)
	if self:IsEnabled() then
		self.enabled = nil

		local isWiping = isWipe == true
		self:Debug("Disabling module", "isWipe:", isWiping, self:GetEncounterID())
		if type(self.OnBossDisable) == "function" then self:OnBossDisable() end

		-- Update enabled modules list
		self:DeleteFromTable(enabledModules, self)

		-- Cancel and clean up scheduled events
		self:CancelAllTimers()
		self:StopInfoUpdater()
		scheduledEvents[self] = nil
		cleanupTimelineData(self)
		if NewTimedSignalMap then
			-- Keep state.map across wipes/disables because Initialize() only runs once per module
			local idState = scheduledCallbacksByID[self]
			idState.map:CancelAllSignals()
			idState.callbacks = {}
			local nameState = scheduledCallbacksByName[self]
			if nameState then
				nameState.map:CancelAllSignals()
				nameState.keyToId = {}
				nameState.idToKey = {}
				nameState.callbacks = {}
				nameState.nextId = 0
			end
		end

		-- No enabled modules? Unregister the combat log!
		if #enabledModules == 0 then
			if not isModern then
				bossUtilityFrame:UnregisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
			end
			petUtilityFrame:UnregisterEvent("UNIT_PET")
			activeNameplateUtilityFrame:UnregisterEvent("NAME_PLATE_UNIT_ADDED")
			inactiveNameplateUtilityFrame:UnregisterEvent("NAME_PLATE_UNIT_REMOVED")
			nameplateWatcher:Stop()
			enabledModules = {}
			engagedGUIDs = {}
			activeNameplates = {}
			unitTargetScans = {}
			scheduledEvents = {}
			ieeuEvents = {}
		else
			for i = #unitTargetScans, 1, -1 do
				if self == unitTargetScans[i][1] then
					tremove(unitTargetScans, i)
				end
			end
			ieeuEvents[self] = nil
		end

		-- Unregister the Unit Events for this module
		for a, b in next, unitEventMap[self] do
			for k in next, b do
				self:UnregisterUnitEvent(a, k)
			end
		end

		-- Empty the event maps for this module
		eventMap[self] = nil
		unitEventMap[self] = nil
		widgetEventMap[self] = nil
		allowedEvents = {}

		-- Re-add allowed events if more than one module is enabled
		for _, b in next, eventMap do
			for k in next, b do
				allowedEvents[k] = true
			end
		end

		-- Cancel all say countdowns
		for _, tbl in next, self.sayCountdowns do
			tbl[1] = true
		end

		self.sayCountdowns = nil
		self.scheduledMessages = nil
		self.targetEventFunc = nil
		self.isWiping = nil
		self.isEngaged = nil
		self.isWinning = nil
		self.bossTargetChecks = nil
		self.stageTime = nil
		self.blizzMessageTimer = nil

		if not isWiping then
			self:SendMessage("BigWigs_OnBossDisable", self)
		end

		if self.missing then
			local newBarError = "New timer for %q at stage %d with placement %d and value %.2f."
			local errorHeader = format("%s is missing timers on %q running %s, tell the devs!", self.isLittleWigs and "LittleWigs" or "BigWigs", self:DifficultyName(), self:GetVersion())
			local errorStrings = {errorHeader}
			for key, stageTbl in next, self.missing do
				for stage = 0, 5, 0.5 do
					if stageTbl[stage] then
						local count = #stageTbl[stage]
						for timeEntry = 2, count do
							local t = stageTbl[stage][timeEntry] - stageTbl[stage][timeEntry-1]
							local text = format(newBarError, key, stage, timeEntry-1, t)
							core:Print(text, self.isLittleWigs)
							errorStrings[#errorStrings+1] = text
						end
					end
				end
			end
			if #errorStrings > 1 then
				core:Print(errorHeader, self.isLittleWigs)
				local timersText = table.concat(errorStrings, "\n")
				core:Error(timersText, true, self.isLittleWigs)
			end
			self.missing = nil
		end
		if self.errorMessages then
			for i = 1, #self.errorMessages do
				core:Error(self.errorMessages[i], nil, self.isLittleWigs)
			end
			self.errorMessages = nil
		end
		if self.errorChatPrints then
			for i = 1, #self.errorChatPrints do
				core:Print(self.errorChatPrints[i], self.isLittleWigs)
			end
			self.errorChatPrints = nil
			core:Print(("Extra info: %s, %s (%s)"):format(self.moduleName, self:DifficultyName(), self:GetVersion()), self.isLittleWigs)
			if not self.noAfterBossError and self:ShouldShowBars() then
				core:Error(("%q timeline issue. Show the devs a screenshot of the messages in your chat, NOT this error message."):format(self.moduleName), true, self.isLittleWigs)
			end
		end
		if self.unmappedTimelineEvents then
			self.unmappedTimelineEvents = nil
			if not self.noAfterBossError then
				core:Print(BigWigsAPI:GetLocale("BigWigs").eventLogCheckUnmapped, self.isLittleWigs)
			end
		end
	end
end
function boss:Reboot(wipeTime, unitInfo)
	if self:IsEnabled() then
		local isWipe = wipeTime and true or false
		self:Debug("Rebooting module", "isWipe:", isWipe, self:GetEncounterID())
		if isWipe then
			-- Devs, in 99% of cases you'll want to use OnBossWipe
			self:SendMessage("BigWigs_OnBossWipe", self, wipeTime, unitInfo)
		end
		self:Disable(isWipe)
		self:Enable(isWipe)
	end
end

do
	-------------------------------------------------------------------------------
	-- Localization
	-- @section localization
	--

	local moduleLocaleList = {}
	do
		local function CopyTable(settingsTable)
			local copy = {}
			for key, value in next, settingsTable do
				if type(value) == "table" then
					copy[key] = CopyTable(value)
				else
					copy[key] = value
				end
			end
			return copy
		end

		--- Get the current localization strings.
		-- @return keyed table of localized strings
		function boss:GetLocale()
			if moduleLocaleList[self] then
				return CopyTable(moduleLocaleList[self])
			else -- DEPRECATED fallback
				if not self.localization then
					self.localization = {}
				end
				return self.localization
			end
		end
		boss.NewLocale = boss.GetLocale -- DEPRECATED
	end

	--- Set the default locale table.
	-- @param localeTable the default locale table
	function boss:SetDefaultLocale(localeTable)
		if moduleLocaleList[self] then
			error(("Module %q already has a default locale set."):format(self.moduleName))
			return
		end
		local otherLocaleTable = BigWigsAPI.GetBossModuleLocale(self.moduleName)
		if otherLocaleTable then
			for key, value in next, otherLocaleTable do
				localeTable[key] = value
			end
		end
		moduleLocaleList[self] = localeTable
		return localeTable
	end

	-------------------------------------------------------------------------------
	-- Custom boss options
	-- @section custom_opts
	--

	--- Create a custom marking option
	-- @bool state Boolean value to represent default state
	-- @string markType The type of string to return (player, npc, npc_aura)
	-- @number icon An icon id to be used for the option texture
	-- @param id The spell id or journal id to be translated into a name, or a string to represent an entry in the boss module locale table. "test" would look up CL.test
	-- @number ... a series of raid icons being used by the marker function e.g. (1, 2, 3)
	-- @return an option string to be used in conjunction with :GetOption
	function boss:AddMarkerOption(state, markType, icon, id, ...)
		local moduleLocale = moduleLocaleList[self] or self:GetLocale()
		local str = ""
		for i = 1, select("#", ...) do
			local raidMarkerIconNumber = select(i, ...)
			local markerTexture = format("|T13700%d:15|t", raidMarkerIconNumber)
			str = str .. markerTexture
		end

		local option = format(state and "custom_on_%s" or "custom_off_%s", id)
		if type(id) == "number" then
			moduleLocale[option] = format(CL.marker, spells[id])
			moduleLocale[option.."_desc"] = format(markType == "player" and CL.marker_player_desc or markType == "npc_aura" and CL.marker_npc_aura_desc or CL.marker_npc_desc, spells[id], str)
		elseif type(id) == "string" then
			moduleLocale[option] = format(CL.marker, moduleLocale[id])
			moduleLocale[option.."_desc"] = format(markType == "player" and CL.marker_player_desc or CL.marker_npc_desc, moduleLocale[id], str)
		else
			core:Error("Wrong id type for AddMarkerOption. Expected number or string, got: ".. tostring(id))
		end
		if icon then
			moduleLocale[option.."_icon"] = icon
		end
		return option
	end

	--- Create a custom auto talk option
	-- @bool state Boolean value to represent default state
	-- @string[opt] talkType The type of description to use ("boss" or nil for generic)
	-- @string[opt] name A unique name the option should have if you want to create multiple options in one module
	-- @return an option string to be used in conjunction with :GetOption
	function boss:AddAutoTalkOption(state, talkType, name)
		if name and type(name) ~= "string" then
			core:Error("Invalid auto talk name: ".. tostring(name))
		elseif name then
			name = "_".. name
		end

		local moduleLocale = moduleLocaleList[self] or self:GetLocale()
		local option = format(state and "custom_on_autotalk%s" or "custom_off_autotalk%s", name or "")
		if talkType == "boss" then
			moduleLocale[option] = CL.autotalk
			moduleLocale[option.."_desc"] = CL.autotalk_boss_desc
			moduleLocale[option.."_icon"] = self:GetMenuIcon("SAY")
		elseif not talkType then
			moduleLocale[option] = CL.autotalk
			moduleLocale[option.."_desc"] = CL.autotalk_generic_desc
			moduleLocale[option.."_icon"] = self:GetMenuIcon("SAY")
		else
			core:Error("Invalid auto talk type: ".. tostring(talkType))
		end
		return option
	end

	--- Create a custom auto player choice option
	-- @bool state Boolean value to represent default state
	-- @string[opt] choiceType The type of description to use (e.g. "delve_power")
	-- @string[opt] name A unique name the option should have if you want to create multiple options in one module
	-- @return an option string to be used in conjunction with :GetOption
	function boss:AddAutoPlayerChoiceOption(state, choiceType, name)
		if name and type(name) ~= "string" then
			core:Error("Invalid auto player choice name: ".. tostring(name))
		elseif name then
			name = "_".. name
		end

		local moduleLocale = moduleLocaleList[self] or self:GetLocale()
		local option = format(state and "custom_on_autoplayerchoice%s" or "custom_off_autoplayerchoice%s", name or "")
		if choiceType == "delve_power" then
			moduleLocale[option] = CL.autoPlayerChoice
			moduleLocale[option.."_desc"] = CL.autoPlayerChoice_delve_power_desc
			--moduleLocale[option.."_icon"] = self:GetMenuIcon("SAY")
		else
			core:Error("Invalid auto player choice type: ".. tostring(choiceType))
		end
		return option
	end
end

-------------------------------------------------------------------------------
-- Renames
-- @section renames
--

do
	local SetSpellRename = BigWigsAPI.SetSpellRename
	function boss:SetSpellRename(spellId, text)
		SetSpellRename(spellId, text)
	end
end

do
	local moduleRenamesList = {}

	--- Get the current rename for this key and position.
	-- @return string
	function boss:GetRename(key, position)
		if not position then position = 1 end
		if not moduleRenamesList[self][key] or not moduleRenamesList[self][key][position] then
			error(("Module %q has no rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end

		local db = self.db.profile.renames
		local name = db[key] and db[key][position]
		if not name then
			error(("Module %q has no stored rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end
		local nameType = type(name)
		if nameType == "number" then
			return spells[name]
		end
		return name
	end

	--- Get the default rename for this key and position.
	-- @return string or number (spell ID)
	function boss:GetRenameDefault(key, position)
		if not position then position = 1 end
		if not moduleRenamesList[self][key] or not moduleRenamesList[self][key][position] then
			error(("Module %q has no rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end
		return moduleRenamesList[self][key][position]
	end

	--- Check if the rename for this key and position is currently set to default.
	-- @return boolean
	function boss:IsRenameDefault(key, position)
		if not position then position = 1 end
		if not moduleRenamesList[self][key] or not moduleRenamesList[self][key][position] then
			error(("Module %q has no rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end

		local db = self.db.profile.renames
		local name = db[key] and db[key][position]
		if not name then
			error(("Module %q has no stored rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end
		return moduleRenamesList[self][key][position] == name
	end

	--- Get the note associated with this rename using its key and position.
	-- @return string (note) if one exists, or nil
	function boss:GetRenameNote(key, position)
		if not position then position = 1 end
		if not moduleRenamesList[self][key] or not moduleRenamesList[self][key][position] then
			error(("Module %q has no rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end

		local notes = moduleRenamesList[self][key].notes
		return notes and notes[position]
	end

	--- Get the amount of renames for this key.
	-- @return number
	function boss:GetRenameCount(key)
		if not moduleRenamesList[self][key] then
			error(("Module %q has no rename for key %q."):format(self.moduleName, tostring(key)))
			return
		end
		return #moduleRenamesList[self][key]
	end

	--- Get the original name associated with this rename using its key
	-- @return string or number (spell ID)
	function boss:GetRenameOriginal(key, position)
		if not position then position = 1 end
		if not moduleRenamesList[self][key] then
			error(("Module %q has no rename for key %q."):format(self.moduleName, tostring(key)))
			return
		end

		local original = moduleRenamesList[self][key].original
		if original == false then
			return original
		elseif type(original) == "table" then
			return original[position]
		end
		return original or key
	end

	--- Check if the rename for this key and position is currently set to the original.
	-- @return boolean
	function boss:IsRenameOriginal(key, position)
		if not position then position = 1 end
		if not moduleRenamesList[self][key] or not moduleRenamesList[self][key][position] then
			error(("Module %q has no rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end

		local db = self.db.profile.renames
		local name = db[key] and db[key][position]
		if not name then
			error(("Module %q has no stored rename for key %q at position %q."):format(self.moduleName, tostring(key), tostring(position)))
			return
		end
		local original = moduleRenamesList[self][key].original
		if original == false then
			return original
		elseif type(original) == "table" then
			return original[position] == name
		end
		return (original or key) == name
	end

	--- Check if this module has a rename set for this key
	-- @return boolean
	function boss:IsRenameAvailable(key)
		if moduleRenamesList[self] and moduleRenamesList[self][key] then
			return true
		end
	end

	--- Check if this module has a list of spell renames
	-- @return boolean
	function boss:HasRenames()
		if moduleRenamesList[self] then
			return true
		end
	end

	--- Assign a list of spell renames.
	-- @param renamesTable the table storing the renames
	function boss:SetRenames(renamesTable)
		if moduleRenamesList[self] then
			error(("Module %q already has a renames list set."):format(self.moduleName))
			return
		end
		moduleRenamesList[self] = renamesTable
	end
end

-------------------------------------------------------------------------------
-- Auras
-- @section auras
--

do
	local moduleAurasList = {}

	--- Get the current aura applied sound.
	-- @return string or nil
	function boss:GetAuraAppliedSound(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		local db = self.db.profile.auras
		local baseSpellID = moduleAurasList[self][index][1]
		local soundName = db[baseSpellID] and db[baseSpellID].soundOnApplied
		if soundName then
			return soundName
		end
	end

	--- Get the current aura applied dose sound.
	-- @return string or nil
	function boss:GetAuraAppliedDoseSound(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		local db = self.db.profile.auras
		local baseSpellID = moduleAurasList[self][index][1]
		local soundName = db[baseSpellID] and db[baseSpellID].soundOnAppliedDose
		if soundName then
			return soundName
		end
	end

	--- Get the current aura removed sound.
	-- @return string or nil
	function boss:GetAuraRemovedSound(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		local db = self.db.profile.auras
		local baseSpellID = moduleAurasList[self][index][1]
		local soundName = db[baseSpellID] and db[baseSpellID].soundOnRemoved
		if soundName then
			return soundName
		end
	end

	--- Get the default aura applied sound.
	-- @return string
	function boss:GetAuraAppliedSoundDefault(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		local soundName = moduleAurasList[self][index].soundOnApplied
		return soundName or "None"
	end

	--- Get the default aura applied dose sound.
	-- @return string or nil
	function boss:GetAuraAppliedDoseSoundDefault(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		local soundName = moduleAurasList[self][index].soundOnAppliedDose
		if soundName then
			return soundName
		end
	end

	--- Get the default aura removed sound.
	-- @return string
	function boss:GetAuraRemovedSoundDefault(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		local soundName = moduleAurasList[self][index].soundOnRemoved
		return soundName or "None"
	end

	--- Get the aura sound throttle in seconds, which controls how often the sounds for this aura can play.
	-- @return number or nil
	function boss:GetAuraSoundThrottle(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].throttle or 1
	end

	--- Get the aura type. (Magic/Poison/Etc)
	-- @return string or nil
	function boss:GetAuraDispelType(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].dispel
	end

	--- Get the aura mechanic. (Snare/Stun/Etc)
	-- @return string or nil
	function boss:GetAuraMechanic(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].mechanic
	end

	--- Get the aura note.
	-- @return string or nil
	function boss:GetAuraNote(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].note
	end

	--- Get the aura tip.
	-- @return string or nil
	function boss:GetAuraTip(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].tip
	end

	--- Get the aura header.
	-- @return string or nil
	function boss:GetAuraHeader(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].header
	end

	--- Get the aura difficulty.
	-- @return string or nil
	function boss:GetAuraDifficulty(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].difficulty
	end

	--- Check if the aura is applied with the player as the source unit.
	-- @return boolean
	function boss:IsAuraPlayerSource(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %q."):format(self.moduleName, tostring(spellID)))
			return
		end

		return moduleAurasList[self][index].isPlayerSource == true
	end

	--- Get the total number of auras for this module.
	-- @return number
	function boss:GetAuraCount()
		if moduleAurasList[self] then
			return moduleAurasList[self].count
		end
		return 0
	end

	--- Get the primary spell ID of an aura via its index in the aura list.
	-- @return number or nil
	function boss:GetAuraPrimarySpellIDByIndex(index)
		if not moduleAurasList[self] or not moduleAurasList[self][index] then
			error(("Module %q has no aura data for index %s."):format(self.moduleName, tostring(index)))
			return
		end
		return moduleAurasList[self][index][1]
	end

	--- Get the primary spell ID of an aura via any/secondary spell ID.
	-- @return number or nil
	function boss:GetAuraPrimarySpellIDBySpellID(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %s."):format(self.moduleName, tostring(spellID)))
			return
		end
		local primarySpellID = moduleAurasList[self][index][1]
		return primarySpellID
	end

	--- Get all secondary spell IDs of an aura via any/secondary spell ID.
	-- @return table or nil
	function boss:GetAuraSecondarySpellIDBySpellID(spellID)
		local index = moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID]
		if not index then
			error(("Module %q has no aura data for spell ID %s."):format(self.moduleName, tostring(spellID)))
			return
		end
		if moduleAurasList[self][index][2] then
			local tbl = {}
			for i = 2, #moduleAurasList[self][index] do
				tbl[#tbl + 1] = moduleAurasList[self][index][i]
			end
			return tbl
		end
	end

	--- Get the list of all spell IDs using the aura system for this module.
	-- @return table
	function boss:GetAuraSpellIDToIndexList()
		local spellIDToIndexList = {}
		if moduleAurasList[self] then
			for spellID, index in next, moduleAurasList[self].spellIDToIndex do
				spellIDToIndexList[spellID] = index
			end
		end
		return spellIDToIndexList
	end

	--- Check if this module has aura data set for this spellID.
	-- @return boolean
	function boss:IsAuraDataAvailable(spellID)
		if moduleAurasList[self] and moduleAurasList[self].spellIDToIndex[spellID] then
			return true
		end
	end

	--- Check if this module has any aura data.
	-- @return boolean
	function boss:HasAuraData()
		if moduleAurasList[self] then
			return true
		end
	end

	do
		local convertShortNamesToLSM = {
			["long"] = "BigWigs: Long",
			["info"] = "BigWigs: Info",
			["alert"] = "BigWigs: Alert",
			["alarm"] = "BigWigs: Alarm",
			["warning"] = "BigWigs: Raid Warning",
			["underyou"] = BigWigsAPI:GetLocale("BigWigs").spell_under_you,
			["none"] = "None",
		}

		--- Assign aura data to this module.
		-- @param auraDataTable the table storing the aura data
		function boss:SetAuraData(auraDataTable)
			if moduleAurasList[self] then
				error(("Module %q already has aura data set."):format(self.moduleName))
				return
			end
			local count = #auraDataTable
			auraDataTable.count = count
			local spellIDToIndex = {}
			for auraIndex = 1, count do
				local numSpellIDs = #auraDataTable[auraIndex]
				-- Compensate for an entry listing multiple spell IDs
				for spellIDPosition = 1, numSpellIDs do
					local spellID = auraDataTable[auraIndex][spellIDPosition]
					spellIDToIndex[spellID] = auraIndex
				end
				-- Convert BigWigs short sound names to full LSM sound names
				local soundOnApplied = convertShortNamesToLSM[auraDataTable[auraIndex].soundOnApplied]
				if soundOnApplied then
					auraDataTable[auraIndex].soundOnApplied = soundOnApplied
				end
				local soundOnRemoved = convertShortNamesToLSM[auraDataTable[auraIndex].soundOnRemoved]
				if soundOnRemoved then
					auraDataTable[auraIndex].soundOnRemoved = soundOnRemoved
				end
				local soundOnAppliedDose = convertShortNamesToLSM[auraDataTable[auraIndex].soundOnAppliedDose]
				if soundOnAppliedDose then
					auraDataTable[auraIndex].soundOnAppliedDose = soundOnAppliedDose
				end
			end
			auraDataTable.spellIDToIndex = spellIDToIndex
			moduleAurasList[self] = auraDataTable
		end
	end
end

-------------------------------------------------------------------------------
-- Combat log functions
-- @section combat_events
--

do
	local missingArgument = "Missing required argument when adding a listener to %q."
	local missingFunction = "%q tried to register a listener to method %q, but it doesn't exist in the module."
	local invalidId = "Module %q tried to register an invalid spell id (%s) to event %q."
	local multipleRegistration = "Module %q registered the event %q with spell id %q multiple times."

	function boss:CHAT_MSG_RAID_BOSS_EMOTE(event, msg, ...)
		if not self:IsSecret(msg) then
			if eventMap[self][event][msg] then
				self[eventMap[self][event][msg]](self, msg, ...)
			else
				for emote, func in next, eventMap[self][event] do
					if find(msg, emote, nil, true) or find(msg, emote) then -- Preserve backwards compat by leaving in the 2nd check
						self[func](self, msg, ...)
					end
				end
			end
		end
	end
	--- [DEPRECATED] Register a callback for CHAT_MSG_RAID_BOSS_EMOTE that matches text.
	-- @param func callback function, passed (module, message, sender, language, channel, target, [standard CHAT_MSG args]...)
	-- @param ... any number of strings to match
	function boss:Emote(func, ...)
		if not func then core:Print(format(missingArgument, self.moduleName)) return end
		if not self[func] then core:Print(format(missingFunction, self.moduleName, func)) return end
		if not eventMap[self].CHAT_MSG_RAID_BOSS_EMOTE then eventMap[self].CHAT_MSG_RAID_BOSS_EMOTE = {} end
		for i = 1, select("#", ...) do
			eventMap[self]["CHAT_MSG_RAID_BOSS_EMOTE"][(select(i, ...))] = func
		end
		self:RegisterEvent("CHAT_MSG_RAID_BOSS_EMOTE")
	end

	function boss:CHAT_MSG_MONSTER_YELL(event, msg, ...)
		if not self:IsSecret(msg) then
			if eventMap[self][event][msg] then
				self[eventMap[self][event][msg]](self, msg, ...)
			else
				for yell, func in next, eventMap[self][event] do
					if find(msg, yell, nil, true) or find(msg, yell) then -- Preserve backwards compat by leaving in the 2nd check
						self[func](self, msg, ...)
					end
				end
			end
		end
	end
	--- [DEPRECATED] Register a callback for CHAT_MSG_MONSTER_YELL that matches text.
	-- @param func callback function, passed (module, message, sender, language, channel, target, [standard CHAT_MSG args]...)
	-- @param ... any number of strings to match
	function boss:BossYell(func, ...)
		if not func then core:Print(format(missingArgument, self.moduleName)) return end
		if not self[func] then core:Print(format(missingFunction, self.moduleName, func)) return end
		if not eventMap[self].CHAT_MSG_MONSTER_YELL then eventMap[self].CHAT_MSG_MONSTER_YELL = {} end
		for i = 1, select("#", ...) do
			eventMap[self]["CHAT_MSG_MONSTER_YELL"][(select(i, ...))] = func
		end
		self:RegisterEvent("CHAT_MSG_MONSTER_YELL")
	end

	local args = {}
	local CombatLogGetCurrentEventInfo = CombatLogGetCurrentEventInfo
	local GetCreatureID = loader.GetCreatureID
	bossUtilityFrame:SetScript("OnEvent", function()
		local time, event, _, sourceGUID, sourceName, sourceFlags, sourceRaidFlags, destGUID, destName, destFlags, destRaidFlags, spellId, spellName, spellSchool, extraSpellId, amount = CombatLogGetCurrentEventInfo()
		if allowedEvents[event] then
			if event == "UNIT_DIED" then
				local creatureID = GetCreatureID(destGUID)
				if creatureID then
					for i = #enabledModules, 1, -1 do
						local self = enabledModules[i]
						local m = eventMap[self][event]
						if m and m[creatureID] then
							local func = m[creatureID]
							args.mobId, args.destGUID, args.destName, args.destFlags, args.destRaidFlags, args.time = creatureID, destGUID, destName, destFlags, destRaidFlags, time
							self[func](self, args)
						end
					end
				end
			elseif event == "SPELL_DISPEL" or event == "SPELL_INTERRUPT" then
				for i = #enabledModules, 1, -1 do
					local self = enabledModules[i]
					local m = eventMap[self][event]
					if m and (m[extraSpellId] or m["*"]) then
						local func = m[extraSpellId] or m["*"]
						-- DEVS! Please ask if you need args attached to the table that we've missed out!
						args.sourceGUID, args.sourceName, args.sourceFlags, args.sourceRaidFlags = sourceGUID, sourceName, sourceFlags, sourceRaidFlags
						args.destGUID, args.destName, args.destFlags, args.destRaidFlags = destGUID, destName, destFlags, destRaidFlags
						args.spellId, args.spellName, args.spellSchool = spellId, spellName, spellSchool
						args.time, args.extraSpellId, args.extraSpellName, args.amount = time, extraSpellId, amount, amount
						self[func](self, args)
					end
				end
			else
				for i = #enabledModules, 1, -1 do
					local self = enabledModules[i]
					local m = eventMap[self][event]
					if m and (m[spellId] or m["*"]) then
						local func = m[spellId] or m["*"]
						-- DEVS! Please ask if you need args attached to the table that we've missed out!
						args.sourceGUID, args.sourceName, args.sourceFlags, args.sourceRaidFlags = sourceGUID, sourceName, sourceFlags, sourceRaidFlags
						args.destGUID, args.destName, args.destFlags, args.destRaidFlags = destGUID, destName, destFlags, destRaidFlags
						args.spellId, args.spellName, args.spellSchool = spellId, spellName, spellSchool
						args.time, args.extraSpellId, args.extraSpellName, args.amount = time, extraSpellId, amount, amount
						self[func](self, args)
					end
				end
			end
		end
	end)
	--- Register a callback for COMBAT_LOG_EVENT.
	-- @string event COMBAT_LOG_EVENT to fire for e.g. SPELL_CAST_START
	-- @param func callback function, passed a keyed table (sourceGUID, sourceName, sourceFlags, sourceRaidFlags, destGUID, destName, destFlags, destRaidFlags, spellId, spellName, extraSpellId, extraSpellName, amount)
	-- @number ... any number of spell ids
	function boss:Log(event, func, ...)
		if isModern then return end
		if not event or not func then core:Print(format(missingArgument, self.moduleName)) return end
		if type(func) ~= "function" and not self[func] then core:Print(format(missingFunction, self.moduleName, func)) return end
		if not eventMap[self][event] then eventMap[self][event] = {} end
		for i = 1, select("#", ...) do
			local id = select(i, ...)
			if (type(id) == "number" and GetSpellName(id)) or id == "*" then
				if eventMap[self][event][id] then
					core:Print(format(multipleRegistration, self.moduleName, event, id))
				end
				eventMap[self][event][id] = func
			else
				core:Print(format(invalidId, self.moduleName, tostring(id), event))
			end
		end
		allowedEvents[event] = true
		bossUtilityFrame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
		self:SendMessage("BigWigs_OnBossLog", self, event, ...)
	end
	--- Remove a callback for COMBAT_LOG_EVENT.
	-- @string event COMBAT_LOG_EVENT to register for
	-- @number ... any number of spell ids
	function boss:RemoveLog(event, ...)
		if not event then core:Print(format(missingArgument, self.moduleName)) return end
		for i = 1, select("#", ...) do
			local id = select(i, ...)
			eventMap[self][event][id] = nil
		end
	end
	--- Register a callback for UNIT_DIED.
	-- @param func callback function, passed a keyed table (mobId, destGUID, destName, destFlags, destRaidFlags)
	-- @number ... any number of mob ids
	function boss:Death(func, ...)
		if isModern then return end
		if not func then core:Print(format(missingArgument, self.moduleName)) return end
		if type(func) ~= "function" and not self[func] then core:Print(format(missingFunction, self.moduleName, func)) return end
		if not eventMap[self].UNIT_DIED then eventMap[self].UNIT_DIED = {} end
		for i = 1, select("#", ...) do
			eventMap[self]["UNIT_DIED"][(select(i, ...))] = func
		end
		allowedEvents.UNIT_DIED = true
		bossUtilityFrame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
	end

	do
		activeNameplateUtilityFrame:SetScript("OnEvent", function(_, _, unit)
			activeNameplates[unit] = true
		end)
		inactiveNameplateUtilityFrame:SetScript("OnEvent", function(_, _, unit)
			activeNameplates[unit] = nil
		end)
		nameplateWatcher = activeNameplateUtilityFrame:CreateAnimationGroup()
		nameplateWatcher:SetLooping("REPEAT")
		do
			local UnitAffectingCombat = UnitAffectingCombat
			nameplateWatcher:SetScript("OnLoop", function()
				for unit in next, activeNameplates do
					local GUID = UnitGUID(unit)
					local engaged = engagedGUIDs[GUID]
					if not engaged and UnitAffectingCombat(unit) then
						engagedGUIDs[GUID] = true
						local creatureID = GetCreatureID(GUID)
						if creatureID then
							for i = #enabledModules, 1, -1 do
								local self = enabledModules[i]
								local m = eventMap[self].UNIT_ENTERING_COMBAT
								if m and m[creatureID] then
									self:Debug("UNIT_ENTERING_COMBAT", GUID)
									local func = m[creatureID]
									self[func](self, GUID, creatureID)
								end
							end
						end
					elseif engaged and not UnitAffectingCombat(unit) then
						engagedGUIDs[GUID] = nil
					end
				end
			end)
			local anim = nameplateWatcher:CreateAnimation()
			anim:SetDuration(0.5)
		end
		local GetNamePlates = C_NamePlate.GetNamePlates
		--- Register a callback for a unit nameplate entering combat.
		-- @param func callback function, passed (guid, mobId)
		-- @number ... any number of mob ids
		function boss:RegisterEngageMob(func, ...)
			if isModern then return end
			if not func then core:Print(format(missingArgument, self.moduleName)) return end
			if type(func) ~= "function" and not self[func] then core:Print(format(missingFunction, self.moduleName, func)) return end
			if not eventMap[self].UNIT_ENTERING_COMBAT then eventMap[self].UNIT_ENTERING_COMBAT = {} end
			for i = 1, select("#", ...) do
				eventMap[self]["UNIT_ENTERING_COMBAT"][select(i, ...)] = func
			end
			if not nameplateWatcher:IsPlaying() then
				activeNameplateUtilityFrame:RegisterEvent("NAME_PLATE_UNIT_ADDED")
				inactiveNameplateUtilityFrame:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
				local nameplates = GetNamePlates()
				for i = 1, #nameplates do
					local nameplateFrame = nameplates[i]
					if nameplateFrame.namePlateUnitToken and UnitCanAttack("player", nameplateFrame.namePlateUnitToken) then
						activeNameplates[nameplateFrame.namePlateUnitToken] = true
					end
				end
				nameplateWatcher:Play()
			end
		end
	end
	--- Checks if a mob is engaged.
	-- @param guid a mob to check
	-- @return boolean
	function boss:IsMobEngaged(guid)
		return engagedGUIDs[guid] and true or false
	end
end

-------------------------------------------------------------------------------
-- Unit-specific event update management
-- @section unit_events
--

do
	local noEvent = "Module %q tried to register/unregister a unit event without specifying which event."
	local noUnit = "Module %q tried to register/unregister a unit event without specifying any units."
	local noFunc = "Module %q tried to register a unit event with the function '%s' which doesn't exist in the module."

	local frameTbl = {}
	local eventFunc = function(_, event, unit, ...)
		for i = #enabledModules, 1, -1 do
			local self = enabledModules[i]
			local m = unitEventMap[self] and unitEventMap[self][event]
			if m and m[unit] and (self.OnEncounterStart or not hasanysecretvalues(unit, ...)) then -- XXX Temp way to allow modern modules for now
				self[m[unit]](self, event, unit, ...)
			end
		end
	end

	--- Register a callback for a UNIT_* event for the specified units.
	-- @string event the event to register for
	-- @param func callback function, passed (unit, eventargs...)
	-- @string ... Any number of unit tokens
	function boss:RegisterUnitEvent(event, func, ...)
		if type(event) ~= "string" then core:Print(format(noEvent, self.moduleName)) return end
		if not ... then core:Print(format(noUnit, self.moduleName)) return end
		if (not func and not self[event]) or (func and not self[func]) then core:Print(format(noFunc, self.moduleName, func or event)) return end
		if not unitEventMap[self][event] then unitEventMap[self][event] = {} end
		for i = 1, select("#", ...) do
			local unit = select(i, ...)
			if not frameTbl[unit] then
				frameTbl[unit] = CreateFrame("Frame")
				frameTbl[unit]:SetScript("OnEvent", eventFunc)
			end
			unitEventMap[self][event][unit] = func or event
			frameTbl[unit]:RegisterUnitEvent(event, unit)
		end
	end
	--- Unregister a callback for unit bound events.
	-- @string event the event register for
	-- @string ... Any number of unit tokens
	function boss:UnregisterUnitEvent(event, ...)
		if type(event) ~= "string" then core:Print(format(noEvent, self.moduleName)) return end
		if not ... then core:Print(format(noUnit, self.moduleName)) return end
		if not unitEventMap[self][event] then return end
		for i = 1, select("#", ...) do
			local unit = select(i, ...)
			unitEventMap[self][event][unit] = nil
			local keepRegistered
			for j = #enabledModules, 1, -1 do
				local m = unitEventMap[enabledModules[j]][event]
				if m and m[unit] then
					keepRegistered = true
				end
			end
			if not keepRegistered then
				frameTbl[unit]:UnregisterEvent(event)
			end
		end
	end
end

-------------------------------------------------------------------------------
-- Widget-specific event update management
-- @section widget_events
--

do
	local noID = "Module '%s' tried to register/unregister a widget event without specifying a widget id."
	local noFunc = "Module '%s' tried to register a widget event with the function '%s' which doesn't exist in the module."
	local noVisInfoDataFunction = "Module '%s' tried to register for all updates to a widget event, but the visInfoDataFunction for type %s is unknown."

	do
		local GetIconAndTextWidgetVisualizationInfo = C_UIWidgetManager.GetIconAndTextWidgetVisualizationInfo
		local GetStatusBarWidgetVisualizationInfo = C_UIWidgetManager.GetStatusBarWidgetVisualizationInfo
		local GetTextWithStateWidgetVisualizationInfo = C_UIWidgetManager.GetTextWithStateWidgetVisualizationInfo
		local GetScenarioHeaderDelvesWidgetVisualizationInfo = C_UIWidgetManager.GetScenarioHeaderDelvesWidgetVisualizationInfo

		--- Get a widget info table by widget type
		-- @string widgetType Choices are "bar", "text" or "delve"
		-- @number id The id of the widget
		-- @return table The widget info table
		function boss:GetWidgetInfo(widgetType, id)
			if widgetType == "iconandtext" then
				local info = GetIconAndTextWidgetVisualizationInfo(id)
				return info
			elseif widgetType == "bar" then
				local info = GetStatusBarWidgetVisualizationInfo(id)
				return info
			elseif widgetType == "text" then
				local info = GetTextWithStateWidgetVisualizationInfo(id)
				return info
			elseif widgetType == "delve" then
				local info = GetScenarioHeaderDelvesWidgetVisualizationInfo(id)
				return info
			end
		end

		function boss:UPDATE_UI_WIDGET(_, tbl)
			local id = tbl.widgetID
			local widgetEventEntry = widgetEventMap[self][id]
			if widgetEventEntry then
				local func, allUpdates = widgetEventEntry[1], widgetEventEntry[2]
				local info
				if allUpdates then
					-- for known widget types, call the visualization info function directly. this
					-- skips state checks that Blizzard might have defined in their widget template.
					local widgetType = tbl.widgetType
					if widgetType == 0 then -- Enum.UIWidgetVisualizationType.IconAndText
						info = self:GetWidgetInfo("iconandtext", id)
					elseif widgetType == 2 then -- Enum.UIWidgetVisualizationType.StatusBar
						info = self:GetWidgetInfo("bar", id)
					elseif widgetType == 8 then -- Enum.UIWidgetVisualizationType.TextWithState
						info = self:GetWidgetInfo("text", id)
					else -- unknown widget type
						core:Print(format(noVisInfoDataFunction, self.moduleName, tostring(widgetType)))
						return
					end
				else
					local typeInfo = UIWidgetManager.widgetVisTypeInfo[tbl.widgetType]
					info = typeInfo and typeInfo.visInfoDataFunction(id)
				end
				if info then
					local value = info.text -- Remain compatible with older modules
					if (not value or value == "") and info.barValue then
						-- Type 2 (StatusBar) seems to be the most common modern widget we use and
						-- info.overrideBarText is used for the actual bar text, so pass the bar
						-- value to the callback for convenience.
						value = info.barValue
					end
					self[func](self, id, value, info)
				end
			end
		end
	end

	--- Register a callback for a widget event for the specified widget id.
	-- @number id the id of the widget to listen to
	-- @param func callback function, passed (widgetId, widgetValue, widgetInfoTable)
	-- @bool[opt] allUpdates If widget update events should always trigger the callback - even if the widget is hidden.
	function boss:RegisterWidgetEvent(id, func, allUpdates)
		if type(id) ~= "number" then core:Print(format(noID, self.moduleName)) return end
		if type(func) ~= "string" or not self[func] then core:Print(format(noFunc, self.moduleName, tostring(func))) return end
		if not widgetEventMap[self][id] then widgetEventMap[self][id] = { func, allUpdates } end
		self:RegisterEvent("UPDATE_UI_WIDGET")
	end
	--- Unregister a callback for widget events.
	-- @number id the widget id to stop listening to
	function boss:UnregisterWidgetEvent(id)
		if type(id) ~= "number" then core:Print(format(noID, self.moduleName)) return end
		if not widgetEventMap[self][id] then return end
		widgetEventMap[self][id] = nil
		if not next(widgetEventMap[self]) then
			self:UnregisterEvent("UPDATE_UI_WIDGET")
		end
	end
end

-------------------------------------------------------------------------------
-- Engage/wipe checking and unit scanning
-- @section unit_scanning
--

do
	local IsEncounterInProgress = loader.IsEncounterInProgress
	--- Return the result of Blizzard's IsEncounterInProgress() function
	function boss:IsAnyEncounterInProgress()
		return IsEncounterInProgress()
	end
end

do
	local function wipeCheck(module)
		if not module:IsAnyEncounterInProgress() then
			module:Debug(":StartWipeCheck IsEncounterInProgress() is nil, wiped", module:GetEncounterID())
			local wipeTime = GetTime()
			module:Wipe(wipeTime)
		end
	end

	-- Start checking for a wipe.
	-- Starts a repeating timer checking IsEncounterInProgress() and reboots the module if false.
	function boss:StartWipeCheck()
		self:StopWipeCheck()
		self.isWiping = self:ScheduleRepeatingTimer(wipeCheck, 1, self)
	end
	-- Stop checking for a wipe.
	-- Stops the repeating timer checking IsEncounterInProgress() if it is running.
	function boss:StopWipeCheck()
		if self.isWiping then
			self:CancelTimer(self.isWiping)
			self.isWiping = nil
		end
	end

	-- Query boss units to update engage status.
	function boss:CheckBossStatus()
		local hasBoss = self:GetHealth("boss1") > 0 or self:GetHealth("boss2") > 0 or self:GetHealth("boss3") > 0 or self:GetHealth("boss4") > 0 or self:GetHealth("boss5") > 0
		if not hasBoss and self:IsEngaged() then
			self:Debug(":CheckBossStatus wipeCheck scheduled", self:GetEncounterID())
			self:ScheduleTimer(wipeCheck, 6, self)
		elseif not self:IsEngaged() and hasBoss then
			self:Debug(":CheckBossStatus called :CheckForEncounterEngage", self:GetEncounterID())
			self:CheckForEncounterEngage()
		else
			self:Debug(":CheckBossStatus called with no result", "IsEngaged():", self:IsEngaged(), "hasBoss:", hasBoss, self:GetEncounterID())
		end
	end

	do
		local bosses = {"boss1", "boss2", "boss3", "boss4", "boss5", "boss6", "boss7", "boss8", "boss9", "boss10"}
		-- Update module engage status from querying boss units.
		-- Engages modules if boss1-boss5 matches an registered enabled mob,
		-- disables the module if set as engaged but has no boss match.
		-- noEngage if set to "NoEngage", the module is prevented from engaging if enabling during a boss fight (after a DC)
		function boss:CheckForEncounterEngage(noEngage)
			if isModern then return end
			if not self:IsEngaged() then
				for i = 1, 10 do
					local bossUnit = bosses[i]
					local guid = self:UnitGUID(bossUnit)
					if guid and not self:IsSecret(guid) and self:GetHealth(bossUnit) > 0 then
						local mobId = self:MobId(guid)
						if self:IsEnableMob(mobId) then
							self:Engage(noEngage == "NoEngage" and noEngage)
							return
						elseif not self.disableTimer then
							self.disableTimer = true
							self:SimpleTimer(function()
								self.disableTimer = nil
								if not self:IsEngaged() then
									self:Disable()
								end
							end, 3) -- 3 seconds should be enough time for the IEEU event to enable all the boss frames (fires once per boss frame)
						end
					end
				end
			end
		end

		function boss:INSTANCE_ENCOUNTER_ENGAGE_UNIT()
			if self:GetEncounterID() then
				self:CheckForEncounterEngage()
			end
			ieeuEvents[self].dispatching = true
			for i = 1, 10 do
				local bossUnit = bosses[i]
				local bossGUID = self:UnitGUID(bossUnit)
				if not bossGUID then
					break
				end

				if not self:IsSecret(bossGUID) then
					local bossID = self:MobId(bossGUID)
					if ieeuEvents[self][bossID] then
						self[ieeuEvents[self][bossID]](self, bossGUID, bossUnit, bossID)
					end
				else
					local func = ieeuEvents[self][bossUnit]
					if type(func) == "function" then
						func(bossGUID, bossUnit)
					elseif func then
						self[func](self, bossGUID, bossUnit)
					end
				end
			end
			ieeuEvents[self].dispatching = nil
		end

		local noBossID = "Module %q tried to register the boss unit event without specifying a boss ID."
		local noBossFunc = "Module %q tried to register a boss unit event with the function %q which doesn't exist in the module."
		local curBossEvent = "Module %q tried to register a boss event using ID %q to the function %q but the event is in the middle of dispatching."
		--- Register a callback for the INSTANCE_ENCOUNTER_ENGAGE_UNIT event for the specified boss ID. If the bossID is found to be a boss unit, the callback will be dispatched.
		-- @number bossID the ID of a boss to scan the boss units for
		-- @param func callback function, passed (bossGUID, bossUnit, bossID)
		function boss:RegisterBossEvent(bossID, func)
			if type(bossID) ~= "number" and type(bossID) ~= "string" then core:Print(format(noBossID, self.moduleName)) return end
			if type(func) ~= "function" and (type(func) ~= "string" or not self[func]) then core:Print(format(noBossFunc, self.moduleName, tostring(func))) return end
			if not ieeuEvents[self] then ieeuEvents[self] = {} end
			if ieeuEvents[self][bossID] then
				ieeuEvents[self][bossID] = func
			else
				if ieeuEvents[self].dispatching then
					core:Error(curBossEvent:format(self.moduleName, bossID, func))
				end
				ieeuEvents[self][bossID] = func
				self:RegisterEvent("INSTANCE_ENCOUNTER_ENGAGE_UNIT")
			end
		end
	end

	--- Unregister a callback for the INSTANCE_ENCOUNTER_ENGAGE_UNIT event.
	-- @number bossID the ID of a boss unit to stop listening to
	function boss:UnregisterBossEvent(bossID)
		ieeuEvents[self][bossID] = nil
	end
end

do
	local targetOnlyUnitTable = { -- Attempt to prioritize by likelihood of success
		"party1target", "party2target", "party3target", "party4target",
		"targettarget", "mouseovertarget", "focustarget",
		"raid1target", "raid2target", "raid3target", "raid4target", "raid5target",
		"raid6target", "raid7target", "raid8target", "raid9target", "raid10target",
		"raid11target", "raid12target", "raid13target", "raid14target", "raid15target",
		"raid16target", "raid17target", "raid18target", "raid19target", "raid20target",
		"raid21target", "raid22target", "raid23target", "raid24target", "raid25target",
		"raid26target", "raid27target", "raid28target", "raid29target", "raid30target",
		"raid31target", "raid32target", "raid33target", "raid34target", "raid35target",
		"raid36target", "raid37target", "raid38target", "raid39target", "raid40target",
	}

	local unitTableCount = #targetOnlyUnitTable
	--- Fetches a unit id by scanning available targets.
	-- @string guid The GUID of the unit to find
	-- @return unit id if found, nil otherwise
	function boss:UnitTokenFromGUID(guid)
		local unit = UnitTokenFromGUID(guid) -- Check Blizz API first
		if unit then
			return unit
		else -- Fall back to scanning unit targets
			for i = 1, unitTableCount do
				local targetUnit = targetOnlyUnitTable[i]
				local targetGUID = UnitGUID(targetUnit)
				if targetGUID == guid then
					return targetUnit
				end
			end
		end
	end
end

do
	local unitTable = {
		"boss1", "boss2", "boss3", "boss4", "boss5",
		"softenemy", "target", "mouseover", "focus",
		"nameplate1", "nameplate2", "nameplate3", "nameplate4", "nameplate5", "nameplate6", "nameplate7", "nameplate8", "nameplate9", "nameplate10",
		"nameplate11", "nameplate12", "nameplate13", "nameplate14", "nameplate15", "nameplate16", "nameplate17", "nameplate18", "nameplate19", "nameplate20",
		"nameplate21", "nameplate22", "nameplate23", "nameplate24", "nameplate25", "nameplate26", "nameplate27", "nameplate28", "nameplate29", "nameplate30",
		"nameplate31", "nameplate32", "nameplate33", "nameplate34", "nameplate35", "nameplate36", "nameplate37", "nameplate38", "nameplate39", "nameplate40",

		"targettarget", "mouseovertarget", "focustarget",
		"party1target", "party2target", "party3target", "party4target",
		"raid1target", "raid2target", "raid3target", "raid4target", "raid5target",
		"raid6target", "raid7target", "raid8target", "raid9target", "raid10target",
		"raid11target", "raid12target", "raid13target", "raid14target", "raid15target",
		"raid16target", "raid17target", "raid18target", "raid19target", "raid20target",
		"raid21target", "raid22target", "raid23target", "raid24target", "raid25target",
		"raid26target", "raid27target", "raid28target", "raid29target", "raid30target",
		"raid31target", "raid32target", "raid33target", "raid34target", "raid35target",
		"raid36target", "raid37target", "raid38target", "raid39target", "raid40target",
	}
	local unitTableCount = #unitTable
	local function findTargetByGUID(self, id)
		local isNumber = type(id) == "number"
		if not isNumber and UnitTokenFromGUID then
			local unit = UnitTokenFromGUID(id)
			if unit then
				return unit
			else
				for i = 50, unitTableCount do -- Begin at "targettarget" (50th) in the table
					unit = unitTable[i]
					local GUID = UnitGUID(unit)
					if GUID == id then
						return unit
					end
				end
			end
			return
		end

		for i = 1, unitTableCount do
			local unit = unitTable[i]
			local GUID = UnitGUID(unit)
			if GUID and not self:UnitIsPlayer(unit) then
				if isNumber then
					GUID = self:MobId(GUID)
				end
				if GUID == id then return unit end
			end
		end
	end
	--- Fetches a unit id by scanning available targets.
	-- Scans through available targets such as bosses, nameplates and player targets
	-- in an attempt to find a valid unit id to return.
	-- @param id GUID or mob/npc id
	-- @return unit id if found, nil otherwise
	function boss:GetUnitIdByGUID(id) return findTargetByGUID(self, id) end

	--- Fetches a unit id by scanning boss units 1 to 5 only.
	-- @param id Either the GUID or the mob/npc id of the boss unit to find
	-- @return unit id if found, nil otherwise
	-- @return guid if found, nil otherwise
	function boss:GetBossId(id)
		local isNumber = type(id) == "number"
		for i = 1, 5 do
			local unit = unitTable[i]
			local GUID = self:UnitGUID(unit)
			if self:IsSecret(GUID) then return end
			if id == GUID then
				return unit, GUID
			elseif GUID and isNumber then
				if id == self:MobId(GUID) then
					return unit, GUID
				end
			end
		end
	end

	local function unitScanner()
		for i = #unitTargetScans, 1, -1 do
			local self, func, tankCheckExpiry, guid = unitTargetScans[i][1], unitTargetScans[i][2], unitTargetScans[i][3], unitTargetScans[i][4]
			local elapsed = unitTargetScans[i][5] + 0.05
			unitTargetScans[i][5] = elapsed

			local unit = findTargetByGUID(self, guid)
			if unit then
				local unitTarget = unit.."target"
				local playerGUID = UnitGUID(unitTarget)
				if playerGUID and (not self:Tanking(unit, unitTarget) or elapsed > tankCheckExpiry) then
					local name = self:UnitName(unitTarget)
					tremove(unitTargetScans, i)
					func(self, name, playerGUID, elapsed)
				elseif elapsed > 0.8 then
					tremove(unitTargetScans, i)
				end
			elseif elapsed > 0.8 then
				tremove(unitTargetScans, i)
			end
		end

		if #unitTargetScans ~= 0 then
			SimpleTimer(0.05, unitScanner)
		end
	end

	--- Register a callback to get the first non-tank target of a mob.
	-- Looks for the unit as defined by the GUID and then returns the target of that unit.
	-- If the target is a tank, it will keep looking until the designated time has elapsed.
	-- @param func callback function, passed (module, playerName, playerGUID, elapsed)
	-- @number tankCheckExpiry seconds to wait, if a tank is still the target after this time, it will return the tank as the target (max 0.8)
	-- @string guid GUID of the mob to get the target of
	function boss:GetUnitTarget(func, tankCheckExpiry, guid)
		if #unitTargetScans == 0 then
			SimpleTimer(0.05, unitScanner)
		end

		unitTargetScans[#unitTargetScans+1] = {self, func, solo and 0.1 or tankCheckExpiry, guid, 0} -- Tiny allowance when solo
	end

	local UnitAffectingCombat = UnitAffectingCombat
	--- Start a repeating timer checking if your group is in combat with a boss.
	function boss:CheckForEngage()
		if self:IsEnabled() and not self:IsEngaged() then
			for mobId in next, self.enableMobs do
				local unit = findTargetByGUID(self, mobId)
				if unit and UnitAffectingCombat(unit) then
					self:Debug(":CheckForEngage() scan passed, calling :Engage()", self:GetEncounterID(), unit, mobId)
					self:Engage()
					return
				end
			end

			self:Debug(":CheckForEngage() scan failed, next scan in 0.5s", self:GetEncounterID())
			self:SimpleTimer(function() self:CheckForEngage() end, .5)
		end
	end

	--- Start a repeating timer checking if your group has left combat with a boss.
	function boss:CheckForWipe()
		if self:IsEnabled() and self:IsEngaged() and not self.isWinning then
			for mobId in next, self.enableMobs do
				local unit = findTargetByGUID(self, mobId)
				if unit and UnitAffectingCombat(unit) then
					self:Debug(":CheckForWipe() found active bosses, waiting for next scan in 2s", self:GetEncounterID(), unit, mobId)
					self:SimpleTimer(function() self:CheckForWipe() end, 2)
					return
				end
			end

			self:Debug(":CheckForWipe() found nothing active, rebooting module", self:GetEncounterID())
			local wipeTime = GetTime()
			self:Wipe(wipeTime)
		end
	end

	function boss:Engage(noEngage)
		if self:IsEnabled() and not self:IsEngaged() then
			self.isEngaged = true
			self.stageTime = GetTime()
			local encounterID = self:GetEncounterID()

			self:Debug(":Engage", "noEngage:", noEngage, encounterID)

			if not noEngage or noEngage ~= "NoEngage" then
				updateData(self)

				self:SendMessage("BigWigs_OnBossEngage", self)

				if isModern then
					if self.OnEncounterStart then
						self:OnEncounterStart(difficulty)
					end
				else
					if self.OnEngage then
						self:OnEngage(difficulty)
					end
				end
			elseif noEngage == "NoEngage" then
				self:SendMessage("BigWigs_OnBossEngageMidEncounter", self)
			end
		end
	end

	function boss:Win()
		if self:IsEnabled() then
			self:Debug(":Win", self:GetEncounterID())
			twipe(icons) -- Wipe icon cache
			twipe(spells)
			if self.OnWin then self:OnWin() end
			SimpleTimer(1, function() self:Disable() end) -- Delay a little to prevent re-enabling
			self.isWinning = true -- Prevent a :CheckForWipe returning true during this 1 second delay
			self:SendMessage("BigWigs_OnBossWin", self)
			self:SendMessage("BigWigs_VictorySound", self)
		end
	end

	function boss:Wipe(wipeTime, unitInfo)
		if self:IsEnabled() then
			self:Reboot(wipeTime, unitInfo)
			if self.OnWipe then self:OnWipe() end
		end
	end
end

do
	function boss:GetBossTarget(func, tankCheckExpiry, guid)
		self:GetUnitTarget(func, tankCheckExpiry, guid)
	end

	function boss:NextTarget(event, unit)
		local id = unit.."target"
		local playerGUID = UnitGUID(id)
		-- ignore the boss detargeting their current target before targeting the next player
		if playerGUID then
			self:UnregisterUnitEvent(event, unit)
			local func = self.bossTargetChecks[unit]
			self.bossTargetChecks[unit] = nil
			local name = self:UnitName(id)
			func(self, name, playerGUID)
		end
	end
	local bosses = {"boss1", "boss2", "boss3", "boss4", "boss5"}

	--- Register a callback to get the next target a boss swaps to (boss1 - boss5).
	-- Looks for the boss as defined by the GUID and then returns the next target selected by that boss.
	-- Unlike the :GetBossTarget functionality, :GetNextBossTarget doesn't care what the target is, it will just fire the callback with whatever unit the boss targets next
	-- @param func callback function, passed (module, playerName, playerGUID)
	-- @string guid GUID of the mob to get the target of
	-- @number[opt] timeToWait seconds to wait for the boss to change target until giving up, if nil the default time of 0.3s is used
	function boss:GetNextBossTarget(func, guid, timeToWait)
		if not self.bossTargetChecks then
			self.bossTargetChecks = {}
		end

		for i = 1, 5 do
			local unit = bosses[i]
			if UnitGUID(unit) == guid then
				self.bossTargetChecks[unit] = func
				self:RegisterUnitEvent("UNIT_TARGET", "NextTarget", unit)
				SimpleTimer(timeToWait or 0.3, function()
					if self.bossTargetChecks and self.bossTargetChecks[unit] then
						self:UnregisterUnitEvent("UNIT_TARGET", unit)
					end
				end)
				break
			end
		end
	end
end

do
	function boss:UPDATE_MOUSEOVER_UNIT(event)
		local guid = UnitGUID("mouseover")
		if guid and not myGroupGUIDs[guid] then
			self[self.targetEventFunc](self, event, "mouseover", guid)
		end
	end
	function boss:BigWigs_UNIT_TARGET(_, _, unitTarget, guid)
		self[self.targetEventFunc](self, "UNIT_TARGET", unitTarget, guid)
	end
	function boss:NAME_PLATE_UNIT_ADDED(event, unit)
		local guid = UnitGUID(unit)
		if guid and not myGroupGUIDs[guid] then
			self[self.targetEventFunc](self, event, unit, guid)
		end
	end

	--- Register a set of events commonly used for raid marking functionality and pass the unit to a designated function.
	-- UPDATE_MOUSEOVER_UNIT, UNIT_TARGET, NAME_PLATE_UNIT_ADDED
	-- @param func callback function, passed (event, unit)
	function boss:RegisterTargetEvents(func)
		if self[func] then
			self.targetEventFunc = func
			self:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
			self:RegisterMessage("BigWigs_UNIT_TARGET")
			self:RegisterEvent("NAME_PLATE_UNIT_ADDED")
		end
	end
	--- Unregister the events registered by `RegisterTargetEvents`.
	function boss:UnregisterTargetEvents()
		self.targetEventFunc = nil
		self:UnregisterEvent("UPDATE_MOUSEOVER_UNIT")
		self:UnregisterMessage("BigWigs_UNIT_TARGET")
		self:UnregisterEvent("NAME_PLATE_UNIT_ADDED")
	end
end

do
	local modulesWiping = {}
	function boss:IsWiping()
		return modulesWiping[self]
	end

	function boss:EncounterEnd(_, id, name, diff, size, status, unitInfo)
		if self:IsEncounterID(id) and self:IsEnabled() then
			if status == 1 then
				if self:GetJournalID() or self:GetAllowWin() then
					self:Win() -- Official boss module
				else
					self:Disable() -- Custom external boss module
				end
			elseif status == 0 then
				modulesWiping[self] = true
				self:SendMessage("BigWigs_StopBars", self)
				local wipeTime = GetTime()
				-- Delayed due to issues with some multi-boss encounters showing/hiding the boss frames (IEEU) rapidly whilst wiping.
				SimpleTimer(5, function() modulesWiping[self] = nil self:Wipe(wipeTime, unitInfo) end)
			end
			self:SendMessage("BigWigs_EncounterEnd", self, id, name, diff, size, status) -- Do NOT use this for wipe detection, use BigWigs_OnBossWipe.
		end
	end
end

-------------------------------------------------------------------------------
-- Misc utility functions
-- @section utility
--

do
	local hexColors = {}
	for k, v in next, (CUSTOM_CLASS_COLORS or RAID_CLASS_COLORS) do
		hexColors[k] = format("|cff%02x%02x%02x", v.r * 255, v.g * 255, v.b * 255)
	end
	local coloredNames = setmetatable({}, {__index =
		function(self, key)
			if key then
				local shortKey = gsub(key, "%-.+", "*") -- Replace server names with *
				local _, class = UnitClass(key)
				if class then
					local newKey = hexColors[class] .. shortKey .. "|r"
					self[key] = newKey
					return newKey
				else
					return shortKey
				end
			end
		end
	})
	coloredNames[CL.garrick] = hexColors.PALADIN .. CL.garrick_short .. "|r" -- AI paladin tank
	coloredNames[CL.meredy] = hexColors.MAGE .. CL.meredy_short .. "|r" -- AI mage dps
	coloredNames[CL.shuja] = hexColors.SHAMAN .. CL.shuja_short .. "|r" -- AI shaman dps
	coloredNames[CL.crenna] = hexColors.DRUID .. CL.crenna_short .. "|r" -- AI druid healer
	coloredNames[CL.austin] = hexColors.HUNTER .. CL.austin_short .. "|r" -- AI hunter dps
	coloredNames[CL.breka] = hexColors.WARRIOR .. CL.breka_short .. "|r" -- AI warrior tank
	coloredNames[CL.henry] = hexColors.PRIEST .. CL.henry_short .. "|r" -- AI priest healer
	myNameWithColor = coloredNames[myName]

	--- Get a table that colors player names based on class. [DEPRECATED]
	-- @return an empty table
	function boss:NewTargetList()
		return {}
	end

	--- Color a player name based on class.
	-- @param player The player name, or a table containing a list of names
	-- @bool[opt] overwrite Ignore whatever the "class color message" feature is set to
	-- @bool[opt] disableBarColors Not for current use
	-- @return colored player name, or table containing colored names
	function boss:ColorName(player, overwrite, disableBarColors) -- XXX add a proper option for bar colors
		if not disableBarColors and classColorMessages or overwrite then
			if type(player) == "table" then
				local tmp = {}
				for i = 1, #player do
					tmp[i] = coloredNames[player[i]]
				end
				return tmp
			else
				return coloredNames[player]
			end
		else
			if type(player) == "table" then
				local tmp = {}
				for i = 1, #player do
					tmp[i] = gsub(player[i], "%-.+", "*") -- Replace server names with *
				end
				return tmp
			else
				local trimmedName = gsub(player, "%-.+", "*") -- Replace server names with *
				return trimmedName
			end
		end
	end
end

do
	local floor = math.floor
	--- Round a number to specific digits
	-- @number numberToRound the original number you want to round
	-- @number numDigits How many digits you want to round the number to
	-- @return rounded number
	function boss:RoundNumber(numberToRound, numDigits)
		local multiplier = 10 ^ numDigits
		return floor((numberToRound * multiplier) + .5) / multiplier
	end
end

--- Delete a specific item from a table.
-- @param[type=table] table The table to remove the item from
-- @param item The item to remove from the table
function boss:DeleteFromTable(table, item)
	for i = #table, 1, -1 do
		if item == table[i] then
			tremove(table, i)
		end
	end
end

do
	local comma = (myLocale == "zhTW" or myLocale == "zhCN") and "，" or ", "
	local tconcat = table.concat
	--- Concatenate all the entries from a table into a string separated with commas.
	-- @param[type=table] table The table to concatenate
	-- @number entries The amount of entries in the table to concatenate
	-- @return string
	function boss:TableToString(table, entries)
		return tconcat(table, comma, 1, entries)
	end
end

--- Get the max player count of the current instance.
-- @return number
function boss:GetMaxPlayers()
	return maxPlayers
end

--- Get the current instance difficulty.
-- @return difficulty id
function boss:Difficulty()
	return difficulty
end

do
	local difficultyToText = {
		[1] = "Normal",
		[2] = "Heroic",
		[3] = "Normal 10",
		[4] = "Normal 25",
		[5] = "Heroic 10",
		[6] = "Heroic 25",
		[7] = "LFR Old",
		[8] = "Mythic+",
		[23] = "Mythic",
		[24] = "Timewalking",
		[14] = "Normal",
		[15] = "Heroic",
		[16] = "Mythic",
		[17] = "LFR",
		[33] = "Timewalking",
		[205] = "Follower",
		[208] = "Delves",
		[220] = "Story",
		[233] = "Mythic Flex",
		[250] = "World",
		[242] = "Normal 20", -- 20 Player (WoW Forever)
		[243] = "Normal 10", -- 10 Player (WoW Forever)
	}
	--- Get the current instance difficulty name in English.
	-- @return difficulty id
	function boss:DifficultyName()
		return difficultyToText[difficulty] or difficulty
	end
end

--- Check if in a Looking for Raid instance.
-- @return boolean
function boss:LFR()
	-- 7: Looking for Raid (Legacy), 17: Looking for Raid
	return difficulty == 7 or difficulty == 17
end

--- Check if in a Follower, Quest, or Story instance.
-- @return boolean
function boss:Story()
	-- 205: Follower, 216: Quest, 220: Story
	return difficulty == 205 or difficulty == 216 or difficulty == 220
end

--- Check if in a Normal difficulty instance.
-- @return boolean
function boss:Normal()
	-- 1: Normal Dungeon, 3: 10 Player Raid, 4: 25 Player Raid, 14: Normal Raid, 173: Normal Dungeon (Classic), 205: Follower Dungeon
	return difficulty == 1 or difficulty == 3 or difficulty == 4 or difficulty == 14 or difficulty == 173 or difficulty == 205
end

--- Check if in a Looking for Raid or Normal difficulty instance.
-- @return boolean
function boss:Easy()
	-- 14: Normal Raid, 17: Looking for Raid
	return difficulty == 14 or difficulty == 17
end

--- Check if in a Heroic difficulty instance.
-- @return boolean
function boss:Heroic()
	-- 2: Heroic Dungeon, 5: 10 Player Heroic Raid, 6: 25 Player Heroic Raid, 15: Heroic Raid, 24: Timewalking Dungeon, 174: Heroic Dungeon (Classic)
	return difficulty == 2 or difficulty == 5 or difficulty == 6 or difficulty == 15 or difficulty == 24 or difficulty == 174
end

--- Check if in a Mythic or Mythic+ difficulty instance.
-- @return boolean
function boss:Mythic()
	-- 8: Mythic Keystone Dungeon, 16: Mythic Raid, 23: Mythic Dungeon, Mythic - Flexible Raiding
	return difficulty == 8 or difficulty == 16 or difficulty == 23 or difficulty == 233
end

--- Check if in a Mythic+ difficulty instance.
-- @return boolean
function boss:MythicPlus()
	-- 8: Mythic Keystone Dungeon
	return difficulty == 8
end

--- Check if the current game type is Retail.
-- @return boolean
function boss:Retail()
	return isRetail
end

--- Check if the current game type is any form of Classic.
-- @return boolean
function boss:Classic()
	return isClassic
end

--- Check if the current game type is Vanilla.
-- @return boolean
function boss:Vanilla()
	return isVanilla
end

--- Check if the current game type is Burning Crusade.
-- @return boolean
function boss:TBC()
	return isTBC
end

--- Check if the current game type is Wrath of the Lich King.
-- @return boolean
function boss:Wrath()
	return isWrath
end

--- Check if the current game type is Cataclysm.
-- @return boolean
function boss:Cataclysm()
	return isCata
end

--- Check if the current game type is Mists of Pandaria.
-- @return boolean
function boss:MistsOfPandaria()
	return isMists
end

--- Get the current season.
-- @return number
function boss:GetSeason()
	return season
end

do
	local PlayerIsTimerunning = PlayerIsTimerunning
	if PlayerIsTimerunning then
		--- Check if the player is Timerunning.
		-- @return boolean
		function boss:Timerunning()
			return PlayerIsTimerunning()
		end
	else
		function boss:Timerunning()
			return false
		end
	end
end

do
	local GetCreatureID = loader.GetCreatureID
	--- Extract a creature ID from a GUID.
	-- @string GUID The globally unique identifier of the creature
	-- @return creature ID
	function boss:MobId(GUID)
		if not GUID or self:IsSecret(GUID) then return 1 end
		local creatureID = GetCreatureID(GUID)
		return creatureID or 1
	end
end

--- Get a localized spell name from an id. Positive ids for spells (C_Spell.GetSpellName) and negative ids for journal-based section entries (C_EncounterJournal.GetSectionInfo).
-- @number spellIdOrSectionId The spell id or the journal-based section id (as a negative number)
-- @return spell name
function boss:SpellName(spellIdOrSectionId)
	return spells[spellIdOrSectionId]
end

--- Get a spell texture from an id. Positive ids for spells (C_Spell.GetSpellTexture) and negative ids for journal-based section entries (C_EncounterJournal.GetSectionInfo).
-- @number spellIdOrSectionId The spell id or the journal-based section id (as a negative number)
-- @return spell texture
function boss:SpellTexture(spellIdOrSectionId)
	return icons[spellIdOrSectionId]
end

--- Get a localized boss name from a journal-based encounter id. (EJ_GetEncounterInfo)
-- @number journalEncounterId The journal-based encounter id
-- @return localized boss name
function boss:BossName(journalEncounterId)
	return bossNames[journalEncounterId]
end

--- Get a localized achievement name from an id.
-- @number achievementId The achievement id
-- @return localized achievement name
function boss:AchievementName(achievementId)
	local _, name = GetAchievementInfo(achievementId)
	return name
end

--- Check if a GUID is you.
-- @string guid player GUID
-- @return boolean
function boss:Me(guid)
	return myGUID == guid
end

do
	local Ambiguate = loader.Ambiguate
	--- Returns a version of a character-realm string suitable for use in a given context.
	-- @string name character-realm for a character
	-- @string context the context the name will be used in, one of: "all", "guild", "mail", "none", or "short"
	-- @return newName the character name with the server appended if appropriate
	function boss:Ambiguate(name, context)
		local newName = Ambiguate(name, context)
		return newName
	end
end

do
	local UnitIsDeadOrGhost = loader.UnitIsDeadOrGhost
	--- Returns true if the unit is dead or in ghost form.
	-- @string unit unit token or name
	-- @return boolean
	function boss:UnitIsDeadOrGhost(unit)
		local isDeadOrGhost = UnitIsDeadOrGhost(unit)
		return isDeadOrGhost
	end
end

do
	local UnitIsPlayer = loader.UnitIsPlayer
	--- Returns true if the unit is a player.
	-- @string unit unit token or name
	-- @return boolean
	function boss:UnitIsPlayer(unit)
		local isPlayer = UnitIsPlayer(unit)
		return isPlayer
	end
end

do
	local UnitName = BigWigsAPI.UnitName
	--- Get the full name of a unit.
	-- @string unit unit token or name
	-- @return name name with the server appended if appropriate
	function boss:UnitName(unit)
		local name = UnitName(unit)
		return name
	end
end

do
	local UnitSex = loader.UnitSex
	--- Get the sex of a unit.
	-- @string unit unit token or name
	-- @return sex the sex of the unit
	function boss:UnitSex(unit)
		local sex = UnitSex(unit)
		if sex then
			return sex
		end
	end
end

do
	local UnitLevel = loader.UnitLevel
	--- Returns the level of a unit or -1 for boss units or hostile units 10 levels above the player (Level ??).
	-- @string unit unit token or name
	-- @return level the level of the unit
	function boss:UnitLevel(unit)
		local level = UnitLevel(unit)
		if level then
			return level
		end
	end
end

--- Get the Globally Unique Identifier of a unit.
-- @string unit unit token or name
-- @return guid guid of the unit
function boss:UnitGUID(unit)
	local guid = UnitGUID(unit)
	if guid then
		return guid
	end
end

do
	local UnitCastingInfo = UnitCastingInfo
	--- Get the castBarID of a unit's current spell cast.
	-- @string unit unit token or name
	-- @return castBarID the castBarID of the unit's current cast, or nil
	function boss:UnitCastBarID(unit)
		local _, _, _, _, _, _, _, _, _, castBarID = UnitCastingInfo(unit)
		return castBarID
	end
end

do
	local UnitChannelInfo = UnitChannelInfo
	--- Get the castBarID of a unit's current channeled spell.
	-- @string unit unit token or name
	-- @return castBarID the castBarID of the unit's current channel, or nil
	function boss:UnitChannelBarID(unit)
		local _, _, _, _, _, _, _, _, _, _, castBarID = UnitChannelInfo(unit)
		return castBarID
	end
end

do
	local rangeToItemTable
	do
		local listOfAvailableRanges = {}
		--- Get the minimum and maximum range of a unit
		-- @string unit unit token or name
		-- @return minRange the minimum range at which the unit is detected
		-- @return maxRange the maximum range at which the unit is detected
		function boss:GetUnitMinMaxRange(unit)
			if not self:UnitGUID(unit) then
				return 0, 0
			end
			local minRange = 0
			for i = 1, #listOfAvailableRanges do
				local range = listOfAvailableRanges[i]
				if self:UnitWithinRange(unit, range) then
					return minRange, range
				end
				minRange = range
			end
			return minRange, minRange
		end

		rangeToItemTable = {
			[5] = 8149, -- Voodoo Charm
			[10] = 17626, -- Frostwolf Muzzle
			[15] = (isVanilla or isForever) and 4559 or 31129, -- CHU's QUEST ITEM (Vanilla & Forever), Blackwhelp Net (TBC+)
			[20] = 10645, -- Gnomish Death Ray
			[25] = 13289, -- Egan's Blaster
			[30] = 835, -- Large Rope Net
			[35] = 18904, -- Zorbin's Ultra-Shrinker
			[40] = 4945, -- Faintly Glowing Skull
			[45] = (isVanilla or isForever) and 221316 or 23836, -- Premo's Poise-Demanding Uniform (Vanilla & Forever), Goblin Rocket Launcher (TBC+)
			[50] = isRetail and 116139 or nil, -- Haunting Memento (WoD+)
			[55] = (isRetail or isMists) and 74637 or nil, -- Kiryn's Poison Vial (Mists+)
			[60] = (isRetail or isTBC or isWrath or isCata or isMists) and 32825 or nil, -- Soul Cannon (TBC+)
			--65
			[70] = (isRetail or isWrath or isCata or isMists) and 41265 or nil, -- Eyesore Blaster (WotlK+)
			[75] = isRetail and 185949 or nil, -- Korayn's Spear (Shadowlands+)
			[80] = isTBC and 28131 or (isRetail or isWrath or isCata or isMists) and 35278 or nil, -- Reaver Buster Launcher (TBC), Reinforced Net (WotlK+)
			--85
			[90] = isRetail and 133925 or nil, -- Fel Lash (Legion+)
			--95
			[100] = (isVanilla or isTBC or isForever) and 23722 or 33119, -- Permanent R.O.I.D.S. (Vanilla, TBC, Forever), Malister's Frost Wand (WotlK+)
		}

		for i = 5, 100, 5 do
			if rangeToItemTable[i] then
				listOfAvailableRanges[#listOfAvailableRanges+1] = i
			end
		end
	end

	do
		local IsItemDataCachedByID, RequestLoadItemDataByID = C_Item.IsItemDataCachedByID, C_Item.RequestLoadItemDataByID
		function boss:CacheItemsForRangeChecks()
			for _,itemID in next, rangeToItemTable do
				if not IsItemDataCachedByID(itemID) then
					RequestLoadItemDataByID(itemID)
				end
			end
		end
	end

	local IsItemInRange = loader.IsItemInRange
	--- Check whether a hostile unit is within a specific range, check is performed based on specific item ranges.
	-- Available Ranges: 5, 10, 15, 20, 25, 30, 35, 40, 45, 50 (WoD+), 55 (Mists+), 60 (TBC+)
	-- Available Ranges: 70 (WotlK+), 75 (Shadowlands+), 80 (TBC+), 90 (Legion+), 100
	-- @string unit unit token or name
	-- @number range the range to check
	-- @return boolean
	function boss:UnitWithinRange(unit, range)
		local itemID = rangeToItemTable[range]
		if itemID then
			local inRange = IsItemInRange(itemID, unit)
			return inRange
		end
	end
end

do
	local UnitIsInteractable = UnitIsInteractable
	--- Check if a unit is interactable
	-- @string unit unit token or name
	-- @return boolean
	function boss:UnitIsInteractable(unit)
		local canInteract = UnitIsInteractable(unit)
		return canInteract
	end
end

do
	local UnitHealth, UnitHealthMax = loader.UnitHealth, loader.UnitHealthMax
	--- Get the health percentage of a unit.
	-- @string unit unit token or name
	-- @return hp health of the unit as a percentage between 0 and 100
	function boss:GetHealth(unit)
		if not self:IsSecret(unit) then
			local hp = UnitHealth(unit)
			local maxHP = UnitHealthMax(unit)
			if self:IsSecret(hp) or maxHP == 0 then
				return 0
			else
				return hp / maxHP * 100
			end
		end
	end
end

do
	local GetPlayerAuraBySpellID = loader.GetPlayerAuraBySpellID
	local GetUnitAuraBySpellID = loader.GetUnitAuraBySpellID
	--- Get the aura info of the player using a spell ID.
	-- @number spellId the spell ID of the aura
	-- @string[opt] unit unit token or name, if nil checks the player
	-- @return table the table full of aura info, or nil if not found
	function boss:GetPlayerAura(spellId, unit)
		if unit then
			local tbl = GetUnitAuraBySpellID(unit, spellId)
			return tbl
		else
			local tbl = GetPlayerAuraBySpellID(spellId)
			return tbl
		end
	end
end

do
	local GetUnitAuraBySpellID = loader.GetUnitAuraBySpellID
	--- Get the aura info of a specific unit using a spell ID.
	-- @string unit unit token or name
	-- @number spellId the spell ID of the aura
	-- @return table the table full of aura info, or nil if not found
	function boss:GetUnitAura(unit, spellId)
		local tbl = GetUnitAuraBySpellID(unit, spellId)
		return tbl
	end
end

do
	local GetAuraDataByIndex = C_UnitAuras.GetAuraDataByIndex
	local blacklist = {}
	--- Get the buff info of a unit.
	-- @string unit unit token or name
	-- @number spell the spell ID of the buff to scan for
	-- @return args
	function boss:UnitBuff(unit, spell, ...)
		if type(spell) == "string" then
			if ... then
				for i = 1, select("#", ...) do
					local blacklistSpell = select(i, ...)
					blacklist[blacklistSpell] = true
				end
			end
			local t1, t2, t3, t4, t5
			for i = 1, 100 do
				local auraTable = GetAuraDataByIndex(unit, i, "HELPFUL")
				if not auraTable or self:IsSecret(auraTable.name) then
					return t1, t2, t3, t4, t5
				end

				if auraTable.name == spell then
					local spellId = auraTable.spellId
					if not blacklist[spellId] then
						blacklist[spellId] = true
						core:Error(format("Found spell '%s' using id %d on %s, tell the authors!", auraTable.name, spellId, self:DifficultyName()), nil, self.isLittleWigs)
					end
					local value = auraTable.points and auraTable.points[1]
					t1, t2, t3, t4, t5 = auraTable.name, auraTable.applications, auraTable.duration, auraTable.expirationTime, value
				end
			end
		else
			for i = 1, 100 do
				local auraTable = GetAuraDataByIndex(unit, i, "HELPFUL")
				if not auraTable or self:IsSecret(auraTable.name) then
					return
				end

				if not spell then
					local desiredType = ...
					if auraTable.dispelName == desiredType then
						return auraTable.name, auraTable.applications, auraTable.duration, auraTable.expirationTime
					end
				elseif auraTable.spellId == spell then
					local value = auraTable.points and auraTable.points[1]
					return auraTable.name, auraTable.applications, auraTable.duration, auraTable.expirationTime, value
				end
			end
		end
	end

	--- Get the debuff info of a unit.
	-- @string unit unit token or name
	-- @number spell the spell ID of the debuff to scan for
	-- @return args
	function boss:UnitDebuff(unit, spell, ...)
		if type(spell) == "string" then
			if ... then
				for i = 1, select("#", ...) do
					local blacklistSpell = select(i, ...)
					blacklist[blacklistSpell] = true
				end
			end
			local t1, t2, t3, t4, t5
			for i = 1, 100 do
				local auraTable = GetAuraDataByIndex(unit, i, "HARMFUL")
				if not auraTable or self:IsSecret(auraTable.name) then
					return t1, t2, t3, t4, t5
				end

				if auraTable.name == spell then
					local spellId = auraTable.spellId
					if not blacklist[spellId] then
						blacklist[spellId] = true
						core:Error(format("Found spell '%s' using id %d on %s, tell the authors!", auraTable.name, spellId, self:DifficultyName()), nil, self.isLittleWigs)
					end
					local value = auraTable.points and auraTable.points[1]
					t1, t2, t3, t4, t5 = auraTable.name, auraTable.applications, auraTable.duration, auraTable.expirationTime, value
				end
			end
		else
			for i = 1, 100 do
				local auraTable = GetAuraDataByIndex(unit, i, "HARMFUL")
				if not auraTable or self:IsSecret(auraTable.name) then
					return
				end

				if not spell then
					local desiredType = ...
					if auraTable.dispelName == desiredType then
						return auraTable.name, auraTable.applications, auraTable.duration, auraTable.expirationTime
					end
				elseif auraTable.spellId == spell then
					local value = auraTable.points and auraTable.points[1]
					return auraTable.name, auraTable.applications, auraTable.duration, auraTable.expirationTime, value
				end
			end
		end
	end
end

--- Check if you're the only person inside an instance, despite being in a group or not.
-- @return boolean
function boss:Solo()
	return solo
end

--- Register a wrapper around the CHAT_MSG_ADDON event that listens to Transcriptor comms sent by the core on every RAID_BOSS_WHISPER.
-- @param func callback function, passed (msg, player)
function boss:RegisterWhisperEmoteComms(func)
	local result = RegisterAddonMessagePrefix("Transcriptor")
	if type(result) == "number" and result > 2 then
		core:Error("Failed to register the TS addon message prefix. Error code: ".. result)
	end
	self:RegisterEvent("CHAT_MSG_ADDON", function(_, prefix, msg, channel, sender)
		if channel ~= "RAID" and channel ~= "PARTY" and channel ~= "INSTANCE_CHAT" then
			return
		elseif prefix == "Transcriptor" then
			self[func](self, msg, self:Ambiguate(sender, "none"))
		end
	end)
end

-------------------------------------------------------------------------------
-- Gossip API
-- @section gossip
--

do
	local GetOptions = C_GossipInfo.GetOptions
	local SelectOption = C_GossipInfo.SelectOption
	--- Request the gossip options of the selected NPC
	-- @return table A table with all the same data as would be returned by C_GossipInfo.GetOptions()
	function boss:GetGossipOptions()
		local gossipOptions = GetOptions()
		if gossipOptions[1] then
			return gossipOptions
		end
	end

	local function GossipOptionSort(leftInfo, rightInfo)
		return leftInfo.orderIndex < rightInfo.orderIndex
	end

	--- Select a specific NPC gossip option
	-- @number optionNumber The number of the specific option to be selected
	-- @bool[opt] skipConfirmDialogBox If the pop up confirmation dialog box should be skipped
	function boss:SelectGossipOption(optionNumber, skipConfirmDialogBox)
		local gossipOptions = GetOptions()
		if gossipOptions and gossipOptions[1] then
			table.sort(gossipOptions, GossipOptionSort)
			local gossipOptionID = gossipOptions[optionNumber] and gossipOptions[optionNumber].gossipOptionID
			if gossipOptionID then
				self:SelectGossipID(gossipOptionID, skipConfirmDialogBox)
			end
		end
	end

	--- Request the gossip options of a specific gossip ID
	-- @return table A table result for the specific gossip ID, or nil if not found
	function boss:GetGossipID(id)
		local gossipOptions = GetOptions()
		for i = 1, #gossipOptions do
			local gossipTable = gossipOptions[i]
			if gossipTable.gossipOptionID == id then
				return gossipTable
			end
		end
	end

	--- Select a specific NPC gossip entry by ID
	-- @number id The ID of the specific gossip option to be selected
	-- @bool[opt] skipConfirmDialogBox If the pop up confirmation dialog box should be skipped
	local autotalk_notice = CL.autotalk_notice
	local UnitName = BigWigsAPI.UnitName
	function boss:SelectGossipID(id, skipConfirmDialogBox)
		local npc = UnitName("npc")
		if npc then
			core:Print(format(autotalk_notice, npc), self.isLittleWigs)
		end
		SelectOption(id, "", skipConfirmDialogBox) -- Don't think the text arg is something we will ever need
	end
end

-------------------------------------------------------------------------------
-- Player Choice API
-- @section player_choice_api
--

do
	local GetCurrentPlayerChoiceInfo = C_PlayerChoice and C_PlayerChoice.GetCurrentPlayerChoiceInfo -- XXX [Mainline:✓ MoP:✗ Wrath:✗ Vanilla:✗]
	--- Request the currently available choice options
	-- @return table All the choice info in a table
	function boss:GetPlayerChoiceOptions()
		local choiceInfo = GetCurrentPlayerChoiceInfo()
		return choiceInfo
	end
end

do
	local SendPlayerChoiceResponse = C_PlayerChoice and C_PlayerChoice.SendPlayerChoiceResponse -- XXX [Mainline:✓ MoP:✗ Wrath:✗ Vanilla:✗]
	local OnUIClosed = C_PlayerChoice and C_PlayerChoice.OnUIClosed
	--- Select a specific player choice button
	-- @param choiceInfo The table provided by :GetPlayerChoiceOptions()
	-- @number choiceNumber The number of the specific choice you want
	-- @number buttonNumber Which specific button (within the choice you want) should be selected
	function boss:SelectPlayerChoiceButton(choiceInfo, choiceNumber, buttonNumber)
		local button = choiceInfo and choiceInfo.options and choiceInfo.options[choiceNumber] and choiceInfo.options[choiceNumber].buttons and choiceInfo.options[choiceNumber].buttons[buttonNumber]
		local buttonID = button and button.id
		if buttonID then
			local spellID = choiceInfo.options[choiceNumber].spellID
			local text
			if spellID then
				local spellLink = loader.GetSpellLink(spellID)
				text = choiceInfo.options[choiceNumber].header
				local linkToUse
				if type(spellLink) == "string" and spellLink:find("Hspell", nil, true) then
					linkToUse = spellLink -- Use Blizz link if valid...
				else -- ...or make our own
					local spellName = GetSpellName(spellID)
					linkToUse = ("\124cff71d5ff\124Hspell:%d:0\124h[%s]\124h\124r"):format(spellID, spellName)
				end
				core:Print(format(CL.autoPlayerChoice_notice, linkToUse), self.isLittleWigs)
			else
				text = choiceInfo.options[choiceNumber].header
				if text and text ~= "" then
					core:Print(format(CL.autoPlayerChoice_notice, text), self.isLittleWigs)
				else
					text = button.text or "???"
				end
			end
			self:SendMessage("BigWigs_Message", self, nil, text, "cyan", choiceInfo.options[choiceNumber].choiceArtID, nil, 4)
			SendPlayerChoiceResponse(buttonID)
			OnUIClosed()
		end
	end
end

--- Get the spell ID of a specific choice
-- @param choiceInfo The table provided by :GetPlayerChoiceOptions()
-- @number choiceNumber The number of the specific choice you want
-- @return number The spell ID of the choice
function boss:GetPlayerChoiceSpellID(choiceInfo, choiceNumber)
	if choiceInfo and choiceInfo.options and choiceInfo.options[choiceNumber] then
		return choiceInfo.options[choiceNumber].spellID
	end
end

--- Get the current count of player choices
-- @param choiceInfo The table provided by :GetPlayerChoiceOptions()
-- @return number The amount of choices that are available to the user
function boss:GetPlayerChoiceCount(choiceInfo)
	if choiceInfo and choiceInfo.options then
		return #choiceInfo.options
	end
end

--- Get the current amount of buttons a specific choice has available
-- @param choiceInfo The table provided by :GetPlayerChoiceOptions()
-- @number choiceNumber The number of the specific choice you want
-- @return number The amount of clickable buttons this specific choice has
function boss:GetPlayerChoiceButtonCount(choiceInfo, choiceNumber)
	if choiceInfo and choiceInfo.options and choiceInfo.options[choiceNumber] and choiceInfo.options[choiceNumber].buttons then
		return #choiceInfo.options[choiceNumber].buttons
	end
end

-------------------------------------------------------------------------------
-- Group checking
-- @section group
--

do
	local GetNumGroupMembers, IsInRaid = GetNumGroupMembers, IsInRaid
	do
		local raidList = { -- Not using a for loop because... REASONS. P.S. I love Torgue.
			"raid1", "raid2", "raid3", "raid4", "raid5", "raid6", "raid7", "raid8", "raid9", "raid10",
			"raid11", "raid12", "raid13", "raid14", "raid15", "raid16", "raid17", "raid18", "raid19", "raid20",
			"raid21", "raid22", "raid23", "raid24", "raid25", "raid26", "raid27", "raid28", "raid29", "raid30",
			"raid31", "raid32", "raid33", "raid34", "raid35", "raid36", "raid37", "raid38", "raid39", "raid40"
		}
		local partyList = {"player", "party1", "party2", "party3", "party4"}
		--- Iterate over your group.
		-- Automatically uses "party" or "raid" tokens depending on your group type.
		-- @bool[opt] noInstanceFilter If true then all group units are returned even if they are not in your instance
		-- @return iterator
		function boss:IterateGroup(noInstanceFilter)
			local _, _, _, instanceId = UnitPosition("player")
			local num = GetNumGroupMembers() or 0
			local i = 0
			local size = num > 0 and num+1 or 2
			local function iter(t)
				i = i + 1
				if i < size then
					if not noInstanceFilter then
						local _, _, _, tarInstanceId = UnitPosition(t[i])
						if instanceId ~= tarInstanceId then
							return iter(t)
						end
					end
					return t[i]
				end
			end
			return iter, IsInRaid() and raidList or partyList
		end
	end

	do
		local raidTargetList = {
			"target", "focus", "mouseover",
			"nameplate1", "nameplate2", "nameplate3", "nameplate4", "nameplate5", "nameplate6", "nameplate7", "nameplate8", "nameplate9", "nameplate10",
			"nameplate11", "nameplate12", "nameplate13", "nameplate14", "nameplate15", "nameplate16", "nameplate17", "nameplate18", "nameplate19", "nameplate20",
			"nameplate21", "nameplate22", "nameplate23", "nameplate24", "nameplate25", "nameplate26", "nameplate27", "nameplate28", "nameplate29", "nameplate30",
			"nameplate31", "nameplate32", "nameplate33", "nameplate34", "nameplate35", "nameplate36", "nameplate37", "nameplate38", "nameplate39", "nameplate40",
			"raid1target", "raid2target", "raid3target", "raid4target", "raid5target", "raid6target", "raid7target", "raid8target", "raid9target", "raid10target",
			"raid11target", "raid12target", "raid13target", "raid14target", "raid15target", "raid16target", "raid17target", "raid18target", "raid19target", "raid20target",
			"raid21target", "raid22target", "raid23target", "raid24target", "raid25target", "raid26target", "raid27target", "raid28target", "raid29target", "raid30target",
			"raid31target", "raid32target", "raid33target", "raid34target", "raid35target", "raid36target", "raid37target", "raid38target", "raid39target", "raid40target",
		}
		local partyTargetList = {
			"target", "focus", "mouseover",
			"nameplate1", "nameplate2", "nameplate3", "nameplate4", "nameplate5", "nameplate6", "nameplate7", "nameplate8", "nameplate9", "nameplate10",
			"nameplate11", "nameplate12", "nameplate13", "nameplate14", "nameplate15", "nameplate16", "nameplate17", "nameplate18", "nameplate19", "nameplate20",
			"nameplate21", "nameplate22", "nameplate23", "nameplate24", "nameplate25", "nameplate26", "nameplate27", "nameplate28", "nameplate29", "nameplate30",
			"nameplate31", "nameplate32", "nameplate33", "nameplate34", "nameplate35", "nameplate36", "nameplate37", "nameplate38", "nameplate39", "nameplate40",
			"party1target", "party2target", "party3target", "party4target",
		}
		--- Get a list of targetable unit tokens and the active count to scan.
		-- @return indexed table of unit tokens
		-- @return number count of active tokens in the list
		function boss:GetTargetList()
			local num = GetNumGroupMembers()
			if IsInRaid() then
				return raidTargetList, 43 + num
			else
				return partyTargetList, num > 1 and (42 + num) or 43
			end
		end
	end

	do
		local raidGroupTargetList = {
			"raid1target", "raid2target", "raid3target", "raid4target", "raid5target", "raid6target", "raid7target", "raid8target", "raid9target", "raid10target",
			"raid11target", "raid12target", "raid13target", "raid14target", "raid15target", "raid16target", "raid17target", "raid18target", "raid19target", "raid20target",
			"raid21target", "raid22target", "raid23target", "raid24target", "raid25target", "raid26target", "raid27target", "raid28target", "raid29target", "raid30target",
			"raid31target", "raid32target", "raid33target", "raid34target", "raid35target", "raid36target", "raid37target", "raid38target", "raid39target", "raid40target",
		}
		local partyGroupTargetList = {"party1target", "party2target", "party3target", "party4target"}
		--- Get a list of group member target unit tokens and the active count to scan.
		-- @return indexed table of unit tokens
		-- @return number count of active tokens in the list
		function boss:GetGroupTargetList()
			local num = GetNumGroupMembers()
			if IsInRaid() then
				return raidGroupTargetList, num
			else
				return partyGroupTargetList, num > 1 and (num - 1) or 0
			end
		end
	end
end

do
	local groupUnitToTarget = {
		raid1 = "raid1target", raid2 = "raid2target", raid3 = "raid3target", raid4 = "raid4target", raid5 = "raid5target",
		raid6 = "raid6target", raid7 = "raid7target", raid8 = "raid8target", raid9 = "raid9target", raid10 = "raid10target",
		raid11 = "raid11target", raid12 = "raid12target", raid13 = "raid13target", raid14 = "raid14target", raid15 = "raid15target",
		raid16 = "raid16target", raid17 = "raid17target", raid18 = "raid18target", raid19 = "raid19target", raid20 = "raid20target",
		raid21 = "raid21target", raid22 = "raid22target", raid23 = "raid23target", raid24 = "raid24target", raid25 = "raid25target",
		raid26 = "raid26target", raid27 = "raid27target", raid28 = "raid28target", raid29 = "raid29target", raid30 = "raid30target",
		raid31 = "raid31target", raid32 = "raid32target", raid33 = "raid33target", raid34 = "raid34target", raid35 = "raid35target",
		raid36 = "raid36target", raid37 = "raid37target", raid38 = "raid38target", raid39 = "raid39target", raid40 = "raid40target",
		party1 = "party1target", party2 = "party2target", party3 = "party3target", party4 = "party4target",
	}
	--- Get the target unit token for a group member unit token (raid1-raid40, party1-party4).
	-- @string unit group unit token
	-- @return string target unit token, or nil if unit is not a group member token
	function boss:GetGroupUnitTarget(unit)
		return groupUnitToTarget[unit]
	end
end

-------------------------------------------------------------------------------
-- Role checking
-- @section role

--- Ask LibSpecialization to update the role positions of everyone in your group.
function boss:UpdateRolePositions()
	--LibSpec.RequestGroupSpecialization()
end

do
	local GetSpecializationPosition = BigWigsAPI.GetSpecializationPosition
	--- Check if your talent tree role is MELEE.
	-- @string[opt="playerName"] playerName check if another player is MELEE.
	-- @return boolean
	function boss:Melee(playerName)
		if playerName then
			return GetSpecializationPosition(playerName) == "MELEE"
		else
			return myRolePosition == "MELEE"
		end
	end

	--- Check if your talent tree role is RANGED.
	-- @string[opt="playerName"] playerName check if another player is RANGED.
	-- @return boolean
	function boss:Ranged(playerName)
		if playerName then
			return GetSpecializationPosition(playerName) == "RANGED"
		else
			return myRolePosition == "RANGED"
		end
	end
end

do
	local UnitDetailedThreatSituation = loader.UnitDetailedThreatSituation
	--- Check if you are tanking a specific NPC unit.
	-- @string targetUnit the unit token of the NPC you wish to check
	-- @string[opt="player"] sourceUnit If a player unit is specified, this unit will be checked to see if they are tanking, otherwise use nil to check yourself
	-- @return boolean
	function boss:Tanking(targetUnit, sourceUnit)
		local isTanking, status = UnitDetailedThreatSituation(sourceUnit or "player", targetUnit)
		return isTanking or status == 2 or status == 3
	end

	--- Check if you have the highest threat on a specific NPC unit.
	-- @string targetUnit the unit token of the NPC you wish to check
	-- @string[opt="player"] sourceUnit the specific unit you want to check the threat level of, otherwise use nil to check yourself
	-- @return boolean
	function boss:TopThreat(targetUnit, sourceUnit)
		local _, status = UnitDetailedThreatSituation(sourceUnit or "player", targetUnit)
		if status == 1 or status == 3 then
			return true
		end
	end
end

do
	local UnitThreatSituation = loader.UnitThreatSituation
	--- Check if a player is the current threat target of a specific NPC, or any available NPC.
	-- @string sourceUnit the unit token of the player you want the threat target status of
	-- @string[opt] targetUnit the unit token of the specific NPC you want to check against, otherwise use nil to check all available NPCs
	-- @return boolean
	function boss:ThreatTarget(sourceUnit, targetUnit)
		local status = UnitThreatSituation(sourceUnit, targetUnit)
		return status == 2 or status == 3
	end
end

do
	local GetSpecializationRole = BigWigsAPI.GetSpecializationRole
	--- Check if your talent tree role is TANK.
	-- @string[opt] playerName check if the chosen role of a specific player is set to TANK according to LibSpecialization data
	-- @string[opt] unitToken check if the chosen role of a specific unit token is set to TANK according to Blizz MAINTANK frames or custom role selection
	-- @return boolean
	function boss:Tank(playerName, unitToken)
		if playerName then
			local role = GetSpecializationRole(playerName)
			if role then
				return role == "TANK"
			else
				return GetPartyAssignment("MAINTANK", unitToken or playerName) or UnitGroupRolesAssigned(unitToken or playerName) == "TANK"
			end
		else
			return myRole == "TANK"
		end
	end

	--- Check if your talent tree role is HEALER.
	-- @string[opt] playerName check if the chosen role of a specific player is set to HEALER according to LibSpecialization data
	-- @string[opt] unitToken check if the chosen role of a specific unit token is set to HEALER according to Blizz custom role selection
	-- @return boolean
	function boss:Healer(playerName, unitToken)
		if playerName then
			local role = GetSpecializationRole(playerName)
			if role then
				return role == "HEALER"
			else
				return UnitGroupRolesAssigned(unitToken or playerName) == "HEALER"
			end
		else
			return myRole == "HEALER"
		end
	end

	--- Check if your talent tree role is DAMAGER.
	-- @string[opt] playerName check if the chosen role of a specific player is set to DAMAGER according to LibSpecialization data
	-- @string[opt] unitToken check if the chosen role of a specific unit token is set to DAMAGER according to Blizz custom role selection
	-- @return boolean
	function boss:Damager(playerName, unitToken)
		if playerName then
			local role = GetSpecializationRole(playerName)
			if role then
				return role == "DAMAGER"
			else
				return UnitGroupRolesAssigned(unitToken or playerName) == "DAMAGER"
			end
		else
			if myRole == "DAMAGER" then
				return myRolePosition
			end
		end
	end
end

petUtilityFrame:SetScript("OnEvent", function()
	UpdateDispelStatus()
	UpdateInterruptStatus()
end)

do
	local IsSpellKnownOrInSpellBook = loader.IsSpellKnownOrInSpellBook
	local GetInventoryItemID, GetItemInfoInstant = GetInventoryItemID, C_Item.GetItemInfoInstant
	local function HasShieldEquipped()
		local itemID = GetInventoryItemID("player", 17) -- Get the item ID of the off hand slot (shield)
		if itemID then
			local _, _, _, _, _, itemClassID, itemSubClassID = GetItemInfoInstant(itemID)
			if itemClassID == 4 and itemSubClassID == 6 then -- Enum.ItemClass.Armor == 4 || Enum.ItemArmorSubclass.Shield == 6
				return true
			end
		end
	end
	do
		local offensiveDispel_Magic, offensiveDispel_Enrage, defensiveDispel_Magic, defensiveDispel_Disease, defensiveDispel_Poison, defensiveDispel_Curse, defensiveDispel_Movement
		if isVanilla or isForever then -- Vanilla (1.x) & Forever
			-- Offensive
			offensiveDispel_Magic = {
				[988] = 0, -- Dispel Magic Rank 2 (Priest)
				[527] = 0, -- Dispel Magic Rank 1 (Priest)
				[8012] = 0, -- Purge Rank 2 (Shaman)
				[370] = 0, -- Purge Rank 1 (Shaman)
				[23925] = 0, -- Shield Slam Rank 4 (Warrior)
				[23924] = 0, -- Shield Slam Rank 3 (Warrior)
				[23923] = 0, -- Shield Slam Rank 2 (Warrior)
				[23922] = 0, -- Shield Slam Rank 1 (Warrior)
				[19736] = 1, -- Devour Magic Rank 4 (Warlock Felhunter)
				[19734] = 1, -- Devour Magic Rank 3 (Warlock Felhunter)
				[19731] = 1, -- Devour Magic Rank 2 (Warlock Felhunter)
				[19505] = 1, -- Devour Magic Rank 1 (Warlock Felhunter)
			}
			offensiveDispel_Enrage = {
				[19801] = 0, -- Tranquilizing Shot (Hunter)
			}
			-- Defensive
			defensiveDispel_Magic = {
				[4987] = 0, -- Cleanse (Paladin)
				[988] = 0, -- Dispel Magic Rank 2 (Priest)
				[527] = 0, -- Dispel Magic Rank 1 (Priest)
				[19736] = 1, -- Devour Magic Rank 4 (Warlock Felhunter)
				[19734] = 1, -- Devour Magic Rank 3 (Warlock Felhunter)
				[19731] = 1, -- Devour Magic Rank 2 (Warlock Felhunter)
				[19505] = 1, -- Devour Magic Rank 1 (Warlock Felhunter)
			}
			defensiveDispel_Disease = {
				[1152] = 0, -- Purify (Paladin)
				[4987] = 0, -- Cleanse (Paladin)
				[528] = 0, -- Cure Disease (Priest)
				[552] = 0, -- Abolish Disease (Priest)
				[2870] = 0, -- Cure Disease (Shaman)
				[8170] = 0, -- Disease Cleansing Totem (Shaman)
			}
			defensiveDispel_Poison = {
				[2893] = 0, -- Abolish Poison (Druid)
				[8946] = 0, -- Cure Poison (Druid)
				[1152] = 0, -- Purify (Paladin)
				[4987] = 0, -- Cleanse (Paladin)
				[526] = 0, -- Cure Poison (Shaman)
				[8166] = 0, -- Poison Cleansing Totem (Shaman)
			}
			defensiveDispel_Curse = {
				[2782] = 0, -- Remove Curse (Druid)
				[475] = 0, -- Remove Lesser Curse (Mage)
			}
			defensiveDispel_Movement = {
				[1044] = 0, -- Blessing of Freedom (Paladin)
			}
		elseif isCata then -- Cataclysm (4.x)
			-- Offensive
			offensiveDispel_Magic = {
				[19801] = 0, -- Tranquilizing Shot (Hunter)
				[30449] = 0, -- Spellsteal (Mage)
				[370] = 0, -- Purge (Shaman)
				[527] = 0, -- Dispel Magic (Priest)
				[32375] = 0, -- Mass Dispel (Priest)
				[23922] = 0, -- Shield Slam (Warrior)
				[19505] = 1, -- Devour Magic (Warlock Pet)
			}
			offensiveDispel_Enrage = {
				[2908] = 0, -- Soothe (Druid)
				[19801] = 0, -- Tranquilizing Shot (Hunter)
				[5938] = 0, -- Shiv (Rogue)
			}
			-- Defensive
			defensiveDispel_Magic = {
				[88423] = 0, -- Nature's Cure (Druid)
				[77130] = 0, -- Improved Cleanse Spirit (Shaman)
				[53551] = 0, -- Sacred Cleansing (Paladin)
				[527] = 0, -- Dispel Magic (Priest)
				[32375] = 0, -- Mass Dispel (Priest)
				[89808] = 1, -- Singe Magic (Warlock Pet)
			}
			defensiveDispel_Disease = {
				[4987] = 0, -- Cleanse (Paladin)
				[528] = 0, -- Cure Disease (Priest)
			}
			defensiveDispel_Poison = {
				[2782] = 0, -- Remove Corruption (Druid)
				[4987] = 0, -- Cleanse (Paladin)
			}
			defensiveDispel_Curse = {
				[2782] = 0, -- Remove Corruption (Druid)
				[475] = 0, -- Remove Curse (Mage)
				[51886] = 0, -- Cleanse Spirit (Shaman)
			}
			defensiveDispel_Movement = {
				[1044] = 0, -- Hand of Freedom (Paladin)
			}
		elseif isMists then -- Mists of Pandaria (5.x)
			-- Offensive
			offensiveDispel_Magic = {
				[19801] = 0, -- Tranquilizing Shot (Hunter)
				[30449] = 0, -- Spellsteal (Mage)
				[370] = 0, -- Purge (Shaman)
				[528] = 0, -- Dispel Magic (Priest)
				[32375] = 0, -- Mass Dispel (Priest)
				[58375] = 0, -- Glyph of Shield Slam (Warrior)
				[19505] = 1, -- Devour Magic (Warlock Pet)
			}
			offensiveDispel_Enrage = {
				[2908] = 0, -- Soothe (Druid)
				[19801] = 0, -- Tranquilizing Shot (Hunter)
				[5938] = 0, -- Shiv (Rogue)
			}
			-- Defensive
			defensiveDispel_Magic = {
				[88423] = 0, -- Nature's Cure (Druid)
				[77130] = 0, -- Purify Spirit (Shaman)
				[53551] = 0, -- Sacred Cleansing (Paladin)
				[527] = 0, -- Purify (Priest)
				[32375] = 0, -- Mass Dispel (Priest)
				[89808] = 1, -- Singe Magic (Warlock Pet)
				[115451] = 0, -- Internal Medicine (Monk)
			}
			defensiveDispel_Disease = {
				[4987] = 0, -- Cleanse (Paladin)
				[527] = 0, -- Purify (Priest)
				[115450] = 0, -- Detox (Monk)
			}
			defensiveDispel_Poison = {
				[88423] = 0, -- Nature's Cure (Druid)
				[2782] = 0, -- Remove Corruption (Druid)
				[4987] = 0, -- Cleanse (Paladin)
				[115450] = 0, -- Detox (Monk)
			}
			defensiveDispel_Curse = {
				[88423] = 0, -- Nature's Cure (Druid)
				[2782] = 0, -- Remove Corruption (Druid)
				[475] = 0, -- Remove Curse (Mage)
				[51886] = 0, -- Cleanse Spirit (Shaman)
			}
			defensiveDispel_Movement = {
				[1044] = 0, -- Hand of Freedom (Paladin)
				[116841] = 0, -- Tiger's Lust (Monk)
			}
		else -- Retail
			-- Offensive
			offensiveDispel_Magic = {
				[32375] = 0, -- Mass Dispel (Priest)
				[528] = 0, -- Dispel Magic (Priest)
				[370] = 0, -- Purge (Shaman)
				[378773] = 0, -- Greater Purge (Shaman)
				[30449] = 0, -- Spellsteal (Mage)
				[278326] = 0, -- Consume Magic (Demon Hunter)
				[19505] = 1, -- Devour Magic (Warlock Pet)
				[19801] = 0, -- Tranquilizing Shot (Hunter)
			}
			offensiveDispel_Enrage = {
				[2908] = 0, -- Soothe (Druid)
				[19801] = 0, -- Tranquilizing Shot (Hunter)
				[5938] = 0, -- Shiv (Rogue)
				[450432] = 0, -- Pressure Points (Monk)
			}
			-- Defensive
			defensiveDispel_Magic = {
				[527] = 0, -- Purify (Priest)
				[77130] = 0, -- Purify Spirit (Shaman)
				[115450] = 0, -- Detox (Monk)
				[4987] = 0, -- Cleanse (Paladin)
				[88423] = 0, -- Nature's Cure (Druid)
				[360823] = 0, -- Naturalize (Evoker)
				[89808] = 1, -- Singe Magic (Warlock Pet)
			}
			defensiveDispel_Disease = {
				[390632] = 0, -- Improved Purify (Priest)
				[213634] = 0, -- Purify Disease (Priest)
				[388874] = 0, -- Improved Detox (Monk)
				[218164] = 0, -- Detox (Monk)
				[393024] = 0, -- Improved Cleanse (Paladin)
				[213644] = 0, -- Cleanse Toxins (Paladin)
			}
			defensiveDispel_Poison = {
				[392378] = 0, -- Improved Nature's Cure (Druid)
				[2782] = 0, -- Remove Corruption (Druid)
				[388874] = 0, -- Improved Detox (Monk)
				[218164] = 0, -- Detox (Monk)
				[393024] = 0, -- Improved Cleanse (Paladin)
				[213644] = 0, -- Cleanse Toxins (Paladin)
				[360823] = 0, -- Naturalize (Evoker)
				[365585] = 0, -- Expunge (Evoker)
			}
			defensiveDispel_Curse = {
				[392378] = 0, -- Improved Nature's Cure (Druid)
				[2782] = 0, -- Remove Corruption (Druid)
				[383016] = 0, -- Improved Purify Spirit (Shaman)
				[51886] = 0, -- Cleanse Spirit (Shaman)
				[475] = 0, -- Remove Curse (Mage)
			}
			defensiveDispel_Movement = {
				[1044] = 0, -- Blessing of Freedom (Paladin)
				[116841] = 0, -- Tiger's Lust (Monk)
			}
		end

		local offDispel, defDispel = {}, {}
		function UpdateDispelStatus()
			offDispel, defDispel = {}, {}
			for spellId, playerOrPet in next, offensiveDispel_Magic do
				if IsSpellKnownOrInSpellBook(spellId, playerOrPet) then
					if spellId == 23925 or spellId == 23924 or spellId == 23923 or spellId == 23922 or spellId == 58375 then -- Shield Slam (Warrior, requires a shield)
						if HasShieldEquipped() then
							offDispel.magic = true
						end
					else
						offDispel.magic = true
					end
					break
				end
			end
			for spellId, playerOrPet in next, offensiveDispel_Enrage do
				if IsSpellKnownOrInSpellBook(spellId, playerOrPet) then
					offDispel.enrage = true
					break
				end
			end
			for spellId, playerOrPet in next, defensiveDispel_Magic do
				if IsSpellKnownOrInSpellBook(spellId, playerOrPet) then
					defDispel.magic = true
					break
				end
			end
			for spellId, playerOrPet in next, defensiveDispel_Disease do
				if IsSpellKnownOrInSpellBook(spellId, playerOrPet) then
					defDispel.disease = true
					break
				end
			end
			for spellId, playerOrPet in next, defensiveDispel_Poison do
				if IsSpellKnownOrInSpellBook(spellId, playerOrPet) then
					defDispel.poison = true
					break
				end
			end
			for spellId, playerOrPet in next, defensiveDispel_Curse do
				if IsSpellKnownOrInSpellBook(spellId, playerOrPet) then
					defDispel.curse = true
					break
				end
			end
			for spellId, playerOrPet in next, defensiveDispel_Movement do
				if IsSpellKnownOrInSpellBook(spellId, playerOrPet) then
					defDispel.movement = true
					break
				end
			end
		end

		--- Check if you can dispel.
		-- @string dispelType dispel type (magic, enrage, disease, poison, curse, movement)
		-- @bool[opt] isOffensive true if dispelling a buff from an enemy (magic), nil if dispelling a friendly
		-- @param[opt] key module option key to check
		-- @return boolean
		function boss:Dispeller(dispelType, isOffensive, key)
			if key then
				local o = self.db.profile.toggles[key]
				if not o then core:Print(format("Module %s uses %q as a dispel lookup, but it doesn't exist in the module options.", self.name, key)) return end
				if band(o, C.DISPEL) ~= C.DISPEL then return true end
			end
			local dispelTable = isOffensive and offDispel or defDispel
			return dispelTable[dispelType]
		end
	end

	do
		local canInterrupt = false
		if isVanilla or isForever then -- Vanilla (1.x) & Forever
			local spellList = {
				16979, -- Feral Charge (Druid, talent in Feral tree)
				1238122, -- Feral Charge (Druid, talent in Feral tree, WoW Forever)
				2139, -- Counterspell (Mage)
				15487, -- Silence (Priest, talent in Shadow tree)
				1769, -- Kick Rank 4 (Rogue)
				1768, -- Kick Rank 3 (Rogue)
				1767, -- Kick Rank 2 (Rogue)
				1766, -- Kick Rank 1 (Rogue)
				10414, -- Earth Shock Rank 7 (Shaman)
				10413, -- Earth Shock Rank 6 (Shaman)
				10412, -- Earth Shock Rank 5 (Shaman)
				8046, -- Earth Shock Rank 4 (Shaman)
				8045, -- Earth Shock Rank 3 (Shaman)
				8044, -- Earth Shock Rank 2 (Shaman)
				8042, -- Earth Shock Rank 1 (Shaman)
				1672, -- Shield Bash Rank 3 (Warrior, requires a shield, requires battle/defensive stance)
				1671, -- Shield Bash Rank 2 (Warrior, requires a shield, requires battle/defensive stance)
				72, -- Shield Bash Rank 1 (Warrior, requires a shield, requires battle/defensive stance)
				6554, -- Pummel Rank 2 (Warrior, requires berserker stance)
				6552, -- Pummel Rank 1 (Warrior, requires berserker stance)
			}
			local petSpellList = {
				19647, -- Spell Lock Rank 2 (Warlock Felhunter)
				19244, -- Spell Lock Rank 1 (Warlock Felhunter)
			}
			function UpdateInterruptStatus()
				canInterrupt = false
				for i = 1, #spellList do
					local spellID = spellList[i]
					if IsSpellKnownOrInSpellBook(spellID) then
						if spellID == 72 or spellID == 1671 or spellID == 1672 then -- Shield Bash (Warrior)
							if HasShieldEquipped() then
								canInterrupt = spellID
								return
							end
						else
							canInterrupt = spellID
							return
						end
					end
				end
				for i = 1, #petSpellList do
					local spellID = petSpellList[i]
					if IsSpellKnownOrInSpellBook(spellID, 1) then
						canInterrupt = spellID
						return
					end
				end
			end
		elseif isCata then -- Cataclysm (4.x)
			local spellList = {
				78675, -- Solar Beam (Druid-Balance)
				80964, -- Skull Bash (Druid-Feral-Bear)
				80965, -- Skull Bash (Druid-Feral-Cat)
				34490, -- Silencing Shot (Hunter-Marksmanship)
				57994, -- Wind Shear (Shaman)
				47528, -- Mind Freeze (Death Knight)
				96231, -- Rebuke (Paladin)
				15487, -- Silence (Priest-Shadow)
				2139, -- Counterspell (Mage)
				1766, -- Kick (Rogue)
				6552, -- Pummel (Warrior)
			}
			local petSpellList = {
				19647, -- Spell Lock (Warlock Felhunter)
				26090, -- Pummel (Hunter Gorilla)
				50318, -- Serenity Dust (Hunter Moth)
				50479, -- Nether Shock (Hunter Nether Ray)
			}
			function UpdateInterruptStatus()
				canInterrupt = false
				for i = 1, #spellList do
					local spell = spellList[i]
					if IsSpellKnownOrInSpellBook(spell) then
						if spell == 80964 then -- Skull Bash (Druid-Feral-Bear)
							if myRole == "TANK" then
								canInterrupt = spell
							elseif myRolePosition == "RANGED" then
								return
							else
								canInterrupt = 80965 -- Skull Bash (Druid-Feral-Cat)
							end
						else
							canInterrupt = spell
						end
						return
					end
				end
				for i = 1, #petSpellList do
					local spell = petSpellList[i]
					if IsSpellKnownOrInSpellBook(spell, 1) then
						canInterrupt = spell
						return
					end
				end
			end
		elseif isMists then -- Mists of Pandaria (5.x)
			local spellList = {
				78675, -- Solar Beam (Druid-Balance)
				106839, -- Skull Bash (Druid)
				147362, -- Counter Shot (Hunter)
				57994, -- Wind Shear (Shaman)
				47528, -- Mind Freeze (Death Knight)
				96231, -- Rebuke (Paladin)
				15487, -- Silence (Priest-Shadow)
				2139, -- Counterspell (Mage)
				1766, -- Kick (Rogue)
				6552, -- Pummel (Warrior)
				116705, -- Spear Hand Strike (Monk)
			}
			function UpdateInterruptStatus()
				if IsSpellKnownOrInSpellBook(19647, 1) then -- Spell Lock (Warlock Felhunter)
					canInterrupt = 19647
					return
				end
				canInterrupt = false
				for i = 1, #spellList do
					local spell = spellList[i]
					if IsSpellKnownOrInSpellBook(spell) then
						if spell == 147362 then -- Counter Shot
							if IsSpellKnownOrInSpellBook(34490) then -- Silencing Shot (replaces Counter Shot for Marksmanship)
								canInterrupt = 34490
								return
							end
						end
						canInterrupt = spell
						return
					end
				end
			end
		else -- Retail
			local spellList = {
				78675, -- Solar Beam (Druid-Balance)
				106839, -- Skull Bash (Druid)
				116705, -- Spear Hand Strike (Monk)
				147362, -- Counter Shot (Hunter)
				187707, -- Muzzle (Hunter-Survival)
				57994, -- Wind Shear (Shaman)
				47528, -- Mind Freeze (Death Knight)
				96231, -- Rebuke (Paladin)
				15487, -- Silence (Priest)
				2139, -- Counterspell (Mage)
				1766, -- Kick (Rogue)
				6552, -- Pummel (Warrior)
				183752, -- Disrupt (Demon Hunter)
				351338, -- Quell (Evoker)
			}
			function UpdateInterruptStatus()
				if IsSpellKnownOrInSpellBook(19647, 1) then -- Spell Lock (Warlock Felhunter), Enum.SpellBookSpellBank.Pet
					canInterrupt = 19647
					return
				end
				canInterrupt = false
				for i = 1, #spellList do
					local spell = spellList[i]
					if IsSpellKnownOrInSpellBook(spell) then
						canInterrupt = spell
						return
					end
				end
			end
		end

		local GetSpellCooldown = loader.GetSpellCooldown
		if isModern then
			--- Check if you can interrupt.
			-- @return number|nil, spellID if the player can interrupt
			-- @return boolean, if the interrupt is off cooldown and ready to use
			function boss:Interrupter()
				if canInterrupt then
					local cooldownInfoTable = GetSpellCooldown(canInterrupt)
					if cooldownInfoTable then
						if cooldownInfoTable.isActive and not cooldownInfoTable.isOnGCD then
							return canInterrupt, false
						end
						return canInterrupt, true
					end
				end
			end
		else
			function boss:Interrupter(guid)
				if canInterrupt then
					local ready = true
					local cooldownInfoTable = GetSpellCooldown(canInterrupt)
					if cooldownInfoTable then
						local start, duration = cooldownInfoTable.startTime, cooldownInfoTable.duration
						if start > 0 then -- On cooldown currently
							local endTime = start + duration
							local t = GetTime()
							if endTime - t > 1 then -- Greater than 1 second remaining on cooldown, not ready
								ready = false
							end
						end
					end

					if guid then
						if UnitGUID("target") == guid or UnitGUID("focus") == guid then
							return canInterrupt, ready
						end
						return
					end

					return canInterrupt, ready
				end
			end
		end
	end
end

do
	local COMBATLOG_OBJECT_REACTION_HOSTILE = 0x00000040
	local COMBATLOG_OBJECT_REACTION_FRIENDLY = 0x00000010
	local COMBATLOG_OBJECT_TYPE_PLAYER = 0x00000400

	--- Check if the unit is hostile.
	-- @string flags unit bit flags
	-- @return boolean if the unit is hostile
	function boss:Hostile(flags)
		return band(flags, COMBATLOG_OBJECT_REACTION_HOSTILE) == COMBATLOG_OBJECT_REACTION_HOSTILE
	end

	--- Check if the unit is friendly.
	-- @string flags unit bit flags
	-- @return boolean if the unit is friendly
	function boss:Friendly(flags)
		return band(flags, COMBATLOG_OBJECT_REACTION_FRIENDLY) == COMBATLOG_OBJECT_REACTION_FRIENDLY
	end

	--- Check if the unit is a player.
	-- @string flags unit bit flags
	-- @return boolean if the unit is a player
	function boss:Player(flags)
		return band(flags, COMBATLOG_OBJECT_TYPE_PLAYER) == COMBATLOG_OBJECT_TYPE_PLAYER
	end
end

-------------------------------------------------------------------------------
-- Option flag check
-- @section toggles
--

local checkFlag
do
	local noDefaultError   = "Module %s uses %q as a toggle option, but it does not exist in the modules default values."
	--local notNumberError   = "Module %s tried to access %q, but in the database it's a %s."
	local nilKeyError      = "Module %s tried to check the bitflags for a nil option key."
	local invalidFlagError = "Module %s tried to check for an invalid flag type %q (%q). Flags must be bits."
	local noDBError        = "Module %s does not have a .db property, which is weird."
	checkFlag = function(self, key, flag)
		if key == false then return true end -- Allow optionless abilities
		if type(key) == "nil" then core:Print(format(nilKeyError, self.moduleName)) return end
		if type(flag) ~= "number" then core:Print(format(invalidFlagError, self.moduleName, type(flag), tostring(flag))) return end
		if type(self.db) ~= "table" then local msg = format(noDBError, self.moduleName) core:Print(msg) error(msg) return end
		if type(self.db.profile.toggles[key]) ~= "number" then
			if not self.toggleDefaults[key] then
				core:Print(format(noDefaultError, self.moduleName, key))
				return
			end
			--if debug then
			--	core:Print(format(notNumberError, self.moduleName, key, type(self.db.profile.toggles[key])))
			--	return
			--end
			self.db.profile.toggles[key] = self.toggleDefaults[key]
		end

		local fullKey = self.db.profile.toggles[key]
		if band(fullKey, C.TANK) == C.TANK and not self:Tank() then return end
		if band(fullKey, C.HEALER) == C.HEALER and not self:Healer() then return end
		if band(fullKey, C.TANK_HEALER) == C.TANK_HEALER and not self:Tank() and not self:Healer() then return end
		return band(fullKey, flag) == flag
	end
	--- Check if an option has a flag set.
	-- @param key the option key
	-- @string flag the option flag
	-- @return boolean
	function boss:CheckOption(key, flag)
		return checkFlag(self, key, C[flag])
	end
	--- Check if the player passes the role restrictions for this option key.
	-- @param key the option key
	-- @return boolean
	function boss:CanPassRoleRestrictions(key)
		if key == false then
			return true -- Allow optionless abilities
		elseif type(key) == "nil" then
			core:Print(format(nilKeyError, self.moduleName))
			return
		elseif type(self.db) ~= "table" then
			local msg = format(noDBError, self.moduleName)
			core:Print(msg)
			error(msg)
			return
		elseif type(self.db.profile.toggles[key]) ~= "number" then
			if not self.toggleDefaults[key] then
				core:Print(format(noDefaultError, self.moduleName, key))
				return
			end
			--if debug then
			--	core:Print(format(notNumberError, self.moduleName, key, type(self.db.profile.toggles[key])))
			--	return
			--end
			self.db.profile.toggles[key] = self.toggleDefaults[key]
		else
			local fullKey = self.db.profile.toggles[key]
			if band(fullKey, C.TANK) == C.TANK and not self:Tank() then
				return
			elseif band(fullKey, C.HEALER) == C.HEALER and not self:Healer() then
				return
			elseif band(fullKey, C.TANK_HEALER) == C.TANK_HEALER and not self:Tank() and not self:Healer() then
				return
			else
				return true
			end
		end
	end
	--- Check if an option key has a specific flag set.
	-- @param key the option key
	-- @string flag the option flag to check
	-- @return boolean
	function boss:CheckFlag(key, flag)
		return band(self.db.profile.toggles[key], flag) == flag
	end
end

-------------------------------------------------------------------------------
-- AltPower.
-- @section AltPower
--

--- Open the "Alternate Power" display.
-- @param key the option key to check
-- @param title the title of the window, either a spell id or string
-- @string[opt] sorting "ZA" for descending sort, "AZ" or nil for ascending sort
-- @bool[opt] sync if true, queries values from other players (for use if phasing prevents reliable updates)
function boss:OpenAltPower(key, title, sorting, sync)
	if checkFlag(self, key, C.ALTPOWER) then
		self:SendMessage("BigWigs_ShowAltPower", self, type(title) == "number" and spells[title] or title, sorting == "ZA" and sorting or "AZ", sync)
	end
	if sync then
		self:SendMessage("BigWigs_StartSyncingPower", self)
	end
end

--- Close the "Alternate Power" display.
-- @param[opt] key the option key to check ("altpower" if nil)
function boss:CloseAltPower(key)
	if checkFlag(self, key or "altpower", C.ALTPOWER) then
		self:SendMessage("BigWigs_HideAltPower", self)
	end
end

-------------------------------------------------------------------------------
-- InfoBox.
-- @section InfoBox
--

--- Update a specific line on the "Info Box" display.
-- @param key the option key to check
-- @number line the line to update
-- @string text the new text to show
-- @number[opt] r red part of rgb, 0-1
-- @number[opt] g green part of rgb, 0-1
-- @number[opt] b blue part of rgb, 0-1
function boss:SetInfo(key, line, text, r, g, b)
	if checkFlag(self, key, C.INFOBOX) then
		self:SendMessage("BigWigs_SetInfoBoxLine", self, line, text, r, g, b)
	end
end

--- Set the "Info Box" display to show a list of players and their assigned values in ascending order.
-- @param key the option key to check
-- @param[type=table] tbl a table in the format of {player = number}
-- @number[opt] tableEntries how many table entries should be displayed
-- @number[opt] lineStart what specific line to start displaying names at
-- @bool[opt] reverseOrder Set as true to sort in reverse (0 before 1)
function boss:SetInfoByTable(key, tbl, tableEntries, lineStart, reverseOrder)
	if checkFlag(self, key, C.INFOBOX) then
		self:SendMessage("BigWigs_SetInfoBoxTable", self, tbl, tableEntries, lineStart, reverseOrder)
	end
end

--- Set the "Info Box" display to show a list of players and their assigned values in ascending order with bars counting down a specified duration.
-- @param key the option key to check
-- @param[type=table] tbl a table in the format of {player = {amount, barDuration, startAt}}
-- @bool reverseOrder Set as true to sort in reverse (0 before 1, then by lowest time to expire)
function boss:SetInfoBarsByTable(key, tbl, reverseOrder)
	if checkFlag(self, key, C.INFOBOX) then
		self:SendMessage("BigWigs_SetInfoBoxTableWithBars", self, tbl, reverseOrder)
	end
end

--- Update the title of an already open "Info Box".
-- @param key the option key to check
-- @string title the title of the window
function boss:SetInfoTitle(key, title)
	if checkFlag(self, key, C.INFOBOX) then
		self:SendMessage("BigWigs_SetInfoBoxTitle", self, title)
	end
end

--- Show a background bar in an already open "Info Box".
-- @param key the option key to check
-- @number line the line to update
-- @number percentage width of the bar between 0 and 1
-- @number[opt] r red part of rgb, 0-1
-- @number[opt] g green part of rgb, 0-1
-- @number[opt] b blue part of rgb, 0-1
-- @number[opt] a alpha, 0-1
function boss:SetInfoBar(key, line, percentage, r, g, b, a)
	if checkFlag(self, key, C.INFOBOX) then
		self:SendMessage("BigWigs_SetInfoBoxBar", self, line, percentage, r, g, b, a)
	end
end

--- Start a timer bar in an already open "Info Box".
-- @param key the option key to check
-- @number line the line to place the bar on
-- @number[opt] textLine which line the text depicting the time remaining shows on
-- @number startTime the time the bar should start e.g. GetTime() if it should start now
-- @number duration the duration of the bar
-- @number[opt] r red part of rgb, 0-1
-- @number[opt] g green part of rgb, 0-1
-- @number[opt] b blue part of rgb, 0-1
-- @number[opt] a alpha, 0-1
function boss:SetInfoTimerBar(key, line, textLine, startTime, duration, r, g, b, a)
	if checkFlag(self, key, C.INFOBOX) then
		self:SendMessage("BigWigs_SetInfoBoxTimerBar", self, line, textLine, startTime, duration, r, g, b, a)
	end
end

--- Open the "Info Box" display.
-- @param key the option key to check
-- @string title the title of the window
-- @number[opt] lines the number of lines to show
function boss:OpenInfo(key, title, lines)
	if checkFlag(self, key, C.INFOBOX) then
		self:SendMessage("BigWigs_ShowInfoBox", self, title, lines)
	end
end

--- Close the "Info Box" display.
-- @param key the option key to check
function boss:CloseInfo(key)
	if checkFlag(self, key, C.INFOBOX) then
		self:StopInfoUpdater()
		self:SendMessage("BigWigs_HideInfoBox", self)
	end
end

do
	local infoBoxUpdaters = {}

	--- Repeatedly invoke a callback while the "Info Box" is open.
	-- Automatically canceled on CloseInfo or module Disable.
	-- @param key the option key to check
	-- @number interval delay in seconds between updates
	-- @param func callback function invoked with (self) on each interval
	function boss:StartInfoUpdater(key, interval, func)
		if checkFlag(self, key, C.INFOBOX) then
			local state = infoBoxUpdaters[self]
			if not state then
				state = {
					func = func,
					interval = interval,
					active = true,
					map = NewTimedSignalMap(function()
						state.func(self)
						if state.active then
							state.map:SignalAfter(1, state.interval)
						end
					end),
				}
				infoBoxUpdaters[self] = state
			else
				state.func = func
				state.interval = interval
				state.active = true
			end
			state.map:SignalAfter(1, interval)
		end
	end

	--- Stop the currently running "Info Box" updater, if any.
	function boss:StopInfoUpdater()
		local state = infoBoxUpdaters[self]
		if state then
			state.active = false
			state.map:CancelAllSignals()
		end
	end
end

-------------------------------------------------------------------------------
-- Proximity.
-- @section proximity
--

--- Open the proximity display.
-- @param key the option key to check
-- @number range the distance to check
-- @param[opt] player the player name for a target proximity or a table containing multiple players
-- @bool[opt] isReverse if true, reverse the logic to warn if not within range
function boss:OpenProximity(key, range, player, isReverse)
	--if not solo and checkFlag(self, key, C.PROXIMITY) then
	--	if type(key) == "number" then
	--		self:SendMessage("BigWigs_ShowProximity", self, range, key, player, isReverse, spells[key], icons[key])
	--	else
	--		self:SendMessage("BigWigs_ShowProximity", self, range, key, player, isReverse)
	--	end
	--end
end

--- Close the proximity display.
-- @param[opt] key the option key to check ("proximity" if nil)
function boss:CloseProximity(key)
	--if not solo and checkFlag(self, key or "proximity", C.PROXIMITY) then
	--	self:SendMessage("BigWigs_HideProximity", self, key or "proximity")
	--end
end

-------------------------------------------------------------------------------
-- Messages.
-- @section messages
--

--- Cancel a delayed message.
-- @string text the text of the message to cancel
function boss:CancelDelayedMessage(text)
	if self.scheduledMessages and self.scheduledMessages[text] then
		self:CancelTimer(self.scheduledMessages[text])
		self.scheduledMessages[text] = nil
	end
end

--- Schedule a delayed message.
-- The messages are keyed by their text, so scheduling the same message will
-- overwrite the previous message's delay.
-- @param key the option key
-- @number delay the delay in seconds
-- @string color the message color category
-- @param[opt] text the message text (if nil, key is used)
-- @param[opt] icon the message icon (spell id or texture name)
-- @string[opt] sound the message sound
function boss:DelayedMessage(key, delay, color, text, icon, sound)
	if checkFlag(self, key, C.MESSAGE) then
		self:CancelDelayedMessage(text or key)
		if not self.scheduledMessages then self.scheduledMessages = {} end
		self.scheduledMessages[text or key] = self:ScheduleTimer("MessageOld", delay, key, color, sound, text, icon or false)
	end
end

--- Display a colored message. [DEPRECATED]
-- @param key the option key
-- @string color the message color category
-- @string[opt] sound the message sound
-- @param[opt] text the message text (if nil, key is used)
-- @param[opt] icon the message icon (spell id or texture name)
function boss:MessageOld(key, color, sound, text, icon)
	if icon == nil then icon = type(text) == "number" and text or key end
	self:Message(key, color, text, icon)
	if sound then
		self:PlaySound(key, sound)
	end
end

--- Display a colored message.
-- @param key the option key
-- @string color the message color category
-- @param[opt] text the message text (string) or fetch a spell name from a spellID (number) (if nil, key is assumed to be a spellID and is used instead)
-- @param[opt] icon the message icon as a texture name (string) or as a spell ID to fetch its texture (number) or use false (bool) to disable the icon
-- @bool[opt] disableEmphasize if true then this message can never emphasize regardless of user settings
-- @number[opt] customDisplayTime overwrite the user display time (the time the message stays on screen) with a defined one
function boss:Message(key, color, text, icon, disableEmphasize, customDisplayTime)
	if self:CanPassRoleRestrictions(key) then
		local isEmphasized = not disableEmphasize and self:CheckFlag(key, C.EMPHASIZE)
		if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
			local msg
			if not text and self:IsRenameAvailable(key) then
				msg = self:GetRename(key, 1)
			else
				msg = type(text) == "string" and text or spells[text or key]
			end
			self:SendMessage("BigWigs_Message", self, key, msg, color, icon ~= false and icons[icon or key], isEmphasized, customDisplayTime)
		end
	end
end

--- Display a personal message in blue.
-- @param key the option key
-- @param[opt] localeString if nil then the "%s on YOU" string will be used, if false then the text field will be printed directly, otherwise the common locale will be referenced via CL[localeString]
-- @param[opt] text the message text (if nil, key is used)
-- @param[opt] icon the message icon (spell id or texture name)
function boss:PersonalMessage(key, localeString, text, icon)
	if self:CanPassRoleRestrictions(key) then
		local isEmphasized = self:CheckFlag(key, C.EMPHASIZE) or self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
		if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
			local str = localeString and CL[localeString] or CL.you
			local msg
			if not text and self:IsRenameAvailable(key) then
				msg = localeString == false and self:GetRename(key, 1) or format(str, self:GetRename(key, 1))
			else
				msg = localeString == false and text or format(str, type(text) == "string" and text or spells[text or key])
			end
			self:SendMessage("BigWigs_Message", self, key, msg, "blue", icon ~= false and icons[icon or key], isEmphasized)
		end
	end
end

--- Display a buff/debuff stack warning message. [DEPRECATED]
-- @param key the option key
-- @string player the player to display
-- @number stack the stack count
-- @string color the message color category
-- @string[opt] sound the message sound
-- @param[opt] text the message text (if nil, key is used)
-- @param[opt] icon the message icon (spell id or texture name)
function boss:StackMessageOld(key, player, stack, color, sound, text, icon)
	if icon == nil then icon = type(text) == "number" and text or key end
	self:StackMessage(key, color, player, stack, 0, text, icon)
	if sound then
		self:PlaySound(key, sound)
	end
end

--- Display a buff/debuff stack warning message.
-- @param key the option key
-- @string color the message color category
-- @string player the player to display
-- @number stack the stack count
-- @number noEmphUntil prevent the emphasize function taking effect until this amount of stacks has been reached
-- @param[opt] text the message text (if nil, key is used)
-- @param[opt] icon the message icon (spell id or texture name)
function boss:StackMessage(key, color, player, stack, noEmphUntil, text, icon)
	if self:CanPassRoleRestrictions(key) then
		local msg
		if not text and self:IsRenameAvailable(key) then
			msg = self:GetRename(key, 1)
		else
			msg = type(text) == "string" and text or spells[text or key]
		end
		local amount = stack or 1
		if player == myName then
			local isEmphasized = (self:CheckFlag(key, C.EMPHASIZE) or self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)) and amount >= noEmphUntil
			if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
				self:SendMessage("BigWigs_Message", self, key, format(CL.stackyou, amount, msg), "blue", icon ~= false and icons[icon or key], isEmphasized)
			end
		elseif not self:CheckFlag(key, C.ME_ONLY) then
			local isEmphasized = self:CheckFlag(key, C.EMPHASIZE) and amount >= noEmphUntil
			if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
				self:SendMessage("BigWigs_Message", self, key, format(CL.stack, amount, msg, self:ColorName(player)), color, icon ~= false and icons[icon or key], isEmphasized)
			end
		end
	end
end

--- Display a target message. [DEPRECATED]
-- @param key the option key
-- @string player the player to display
-- @string color the message color category
-- @string[opt] sound the message sound
-- @param[opt] text the message text (if nil, key is used)
-- @param[opt] icon the message icon (spell id or texture name)
-- @bool[opt] alwaysPlaySound if true, play the sound even if player is not you
function boss:TargetMessageOld(key, player, color, sound, text, icon, alwaysPlaySound)
	if icon == nil then icon = type(text) == "number" and text or key end
	if type(player) == "table" then
		self:TargetsMessage(key, color, player, #player, text, icon)
		if sound then
			if alwaysPlaySound then
				self:PlaySound(key, sound)
			else
				for i = 1, #player do
					local playerInTable = player[i]
					if playerInTable == myNameWithColor or playerInTable == myName then
						self:PlaySound(key, sound)
						break
					end
				end
			end
		end
		twipe(player)
	else
		self:TargetMessage(key, color, player, text, icon)
		if sound and (alwaysPlaySound or player == myName) then
			self:PlaySound(key, sound, nil, player)
		end
	end
end

do
	local function printTargets(self, key, playerTable, color, text, icon, markers)
		local playersInTable = #playerTable
		if playersInTable ~= 0 then -- Might fire twice (1st from timer, 2nd from reaching max playerCount)
			local textType = type(text)
			local msg = textType == "string" and text or spells[text or key]
			local texture = icon ~= false and icons[icon or textType == "number" and text or key]
			if playersInTable == 1 and (playerTable[1] == myNameWithColor or playerTable[1] == myName) then
				local meEmphasized = band(self.db.profile.toggles[key], C.ME_ONLY_EMPHASIZE) == C.ME_ONLY_EMPHASIZE
				if not meEmphasized then -- We already did a ME_ONLY_EMPHASIZE print in :TargetsMessage
					local emphasized = band(self.db.profile.toggles[key], C.EMPHASIZE) == C.EMPHASIZE
					if markers then
						self:SendMessage("BigWigs_Message", self, key, format(CL.you_icon, msg, markers[1]), "blue", texture, emphasized)
					else
						self:SendMessage("BigWigs_Message", self, key, format(CL.you, msg), "blue", texture, emphasized)
					end
				end
			else
				if markers then
					for i = 1, playersInTable do
						playerTable[i] = self:GetIconTexture(markers[i]) .. playerTable[i]
					end
				end
				local list = self:TableToString(playerTable, playersInTable)
				-- Don't Emphasize if it's on other people when both EMPHASIZE and ME_ONLY_EMPHASIZE are enabled.
				local isEmphasized = band(self.db.profile.toggles[key], C.EMPHASIZE) == C.EMPHASIZE and band(self.db.profile.toggles[key], C.ME_ONLY_EMPHASIZE) ~= C.ME_ONLY_EMPHASIZE
				self:SendMessage("BigWigs_Message", self, key, format(CL.other, msg, list), color, texture, isEmphasized)
			end
			twipe(playerTable)
			if markers then
				twipe(markers)
			end
		end
	end

	--- Display a target message of multiple players using a table. [DEPRECATED]
	-- @param key the option key
	-- @string color the message color category
	-- @param playerTable a table containing the list of players
	-- @number playerCount the max amount of players you expect to be included, message will instantly print when this max is reached
	-- @param[opt] text the message text (if nil, key is used)
	-- @param[opt] icon the message icon (spell id or texture name, key is used if nil)
	-- @number[opt] customTime how long to wait to reach the max players in the table. If the max is not reached, it will print after this value (0.3s is used if nil)
	-- @param[opt] markers a table containing the markers that should be attached next to the player names e.g. {1, 2, 3}
	function boss:TargetsMessageOld(key, color, playerTable, playerCount, text, icon, customTime, markers)
		local playersInTable = #playerTable
		if band(self.db.profile.toggles[key], C.ME_ONLY) == C.ME_ONLY then -- We allow ME_ONLY even if MESSAGE off
			if (playerTable[playersInTable] == myNameWithColor or playerTable[playersInTable] == myName) and checkFlag(self, key, C.ME_ONLY) then -- Use checkFlag for the role check
				local isEmphasized = band(self.db.profile.toggles[key], C.EMPHASIZE) == C.EMPHASIZE or band(self.db.profile.toggles[key], C.ME_ONLY_EMPHASIZE) == C.ME_ONLY_EMPHASIZE
				local textType = type(text)
				local msg = textType == "string" and text or spells[text or key]
				local texture = icon ~= false and icons[icon or textType == "number" and text or key]
				if markers then
					self:SendMessage("BigWigs_Message", self, key, format(CL.you_icon, msg, markers[playersInTable]), "blue", texture, isEmphasized)
				else
					self:SendMessage("BigWigs_Message", self, key, format(CL.you, msg), "blue", texture, isEmphasized)
				end
			end
			if playersInTable == playerCount then
				twipe(playerTable)
				if markers then twipe(markers) end
			elseif playersInTable == 1 then
				SimpleTimer(customTime or 0.3, function()
					twipe(playerTable)
					if markers then twipe(markers) end
				end)
			end
		elseif checkFlag(self, key, C.MESSAGE) then
			if (playerTable[playersInTable] == myNameWithColor or playerTable[playersInTable] == myName) and band(self.db.profile.toggles[key], C.ME_ONLY_EMPHASIZE) == C.ME_ONLY_EMPHASIZE then
				local textType = type(text)
				local msg = textType == "string" and text or spells[text or key]
				local texture = icon ~= false and icons[icon or textType == "number" and text or key]
				if markers then
					self:SendMessage("BigWigs_Message", self, key, format(CL.you_icon, msg, markers[playersInTable]), "blue", texture, true)
				else
					self:SendMessage("BigWigs_Message", self, key, format(CL.you, msg), "blue", texture, true)
				end
			end
			if playersInTable == playerCount then
				printTargets(self, key, playerTable, color, text, icon, markers)
			elseif playersInTable == 1 then
				SimpleTimer(customTime or 0.3, function()
					printTargets(self, key, playerTable, color, text, icon, markers)
				end)
			end
		else
			if playersInTable == playerCount then
				twipe(playerTable)
				if markers then twipe(markers) end
			elseif playersInTable == 1 then
				SimpleTimer(customTime or 0.3, function()
					twipe(playerTable)
					if markers then twipe(markers) end
				end)
			end
		end
	end
end

do
	local function printTargets(self, key, playerTable, color, text, icon)
		local playersInTable = #playerTable
		if playersInTable > 0 and (not playerTable.prevPlayersInTable or playerTable.prevPlayersInTable < playersInTable) then
			local texture = icon ~= false and icons[icon or key]
			local previousAmount = playerTable.prevPlayersInTable or 0
			if playersInTable-previousAmount == 1 and playerTable[playersInTable] == myName then
				local meEmphasized = self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
				if not meEmphasized then -- We already did a ME_ONLY_EMPHASIZE print in :TargetsMessage
					local emphasized = self:CheckFlag(key, C.EMPHASIZE)
					local marker = playerTable[myName]
					if self:CheckFlag(key, C.MESSAGE) or emphasized then
						local msg
						if self:IsRenameAvailable(key) then
							msg = self:GetRename(key, 1)
						else
							msg = type(text) == "string" and text or spells[text or key]
						end
						if marker then
							self:SendMessage("BigWigs_Message", self, key, format(CL.you_icon, msg, marker), "blue", texture, emphasized)
						else
							self:SendMessage("BigWigs_Message", self, key, format(CL.you, msg), "blue", texture, emphasized)
						end
					end
				end
			else
				local startFromEntry = previousAmount+1
				local tbl = {}
				for i = startFromEntry, playersInTable do
					local name = playerTable[i]
					local hasMarker = playerTable[name]
					if hasMarker then
						local markerFromTable = self:GetIconTexture(hasMarker)
						if markerFromTable then
							tbl[#tbl+1] = markerFromTable .. self:ColorName(name)
						else
							tbl[#tbl+1] = self:ColorName(name)
							core:Error(format("Option %q is trying to set invalid marker %q on a player table.", key, tostring(hasMarker)))
						end
					else
						tbl[#tbl+1] = self:ColorName(name)
					end
				end
				local list = self:TableToString(tbl, #tbl)
				-- Don't Emphasize if it's on other people when both EMPHASIZE and ME_ONLY_EMPHASIZE are enabled.
				local isEmphasized = self:CheckFlag(key, C.EMPHASIZE) and not self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
				local msg = self:IsRenameAvailable(key) and self:GetRename(key, text[1]) or type(text) == "string" and text or spells[text or key]
				if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
					self:SendMessage("BigWigs_Message", self, key, format(CL.other, msg, list), color, texture, isEmphasized)
				end
			end
			playerTable.prevPlayersInTable = playersInTable
		end
	end

	--- Display a target message of multiple players using a table.
	-- @param key the option key
	-- @string color the message color category
	-- @param playerTable a table containing the list of players
	-- @number playerCount the max amount of players you expect to be included, message will instantly print when this max is reached
	-- @param[opt] text the message text (if nil, key is used)
	-- @param[opt] icon the message icon (spell id or texture name, key is used if nil)
	-- @number[opt] customTime how long to wait to reach the max players in the table. If the max is not reached, it will print after this value (0.3s is used if nil)
	function boss:TargetsMessage(key, color, playerTable, playerCount, text, icon, customTime)
		if self:CanPassRoleRestrictions(key) then
			local playersInTable = #playerTable
			if self:CheckFlag(key, C.ME_ONLY) then
				if playerTable[playersInTable] == myName then
					local isEmphasized = self:CheckFlag(key, C.EMPHASIZE) or self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
					if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
						local textType = type(text)
						local texture = icon ~= false and icons[icon or key]
						local marker = playerTable[myName]
						if self:IsRenameAvailable(key) then
							local msg = self:GetRename(key, text[2])
							if marker then
								self:SendMessage("BigWigs_Message", self, key, msg .. "|T13700" .. marker .. ":0|t", "blue", texture, isEmphasized)
							else
								self:SendMessage("BigWigs_Message", self, key, msg, "blue", texture, isEmphasized)
							end
						else
							local msg = textType == "string" and text or spells[text or key]
							if marker then
								self:SendMessage("BigWigs_Message", self, key, format(CL.you_icon, msg, marker), "blue", texture, isEmphasized)
							else
								self:SendMessage("BigWigs_Message", self, key, format(CL.you, msg), "blue", texture, isEmphasized)
							end
						end
					end
				end
			else
				if playerTable[playersInTable] == myName and self:CheckFlag(key, C.ME_ONLY_EMPHASIZE) then
					local texture = icon ~= false and icons[icon or key]
					local marker = playerTable[myName]
					if self:IsRenameAvailable(key) then
						local msg = self:GetRename(key, text[2])
						if marker then
							self:SendMessage("BigWigs_Message", self, key, msg .. "|T13700" .. marker .. ":0|t", "blue", texture, true)
						else
							self:SendMessage("BigWigs_Message", self, key, msg, "blue", texture, true)
						end
					else
						local msg = type(text) == "string" and text or spells[text or key]
						if marker then
							self:SendMessage("BigWigs_Message", self, key, format(CL.you_icon, msg, marker), "blue", texture, true)
						else
							self:SendMessage("BigWigs_Message", self, key, format(CL.you, msg), "blue", texture, true)
						end
					end
				end
				local playersAddedSinceLastPrint = playersInTable - (playerTable.prevPlayersInTable or 0)
				if playersAddedSinceLastPrint == playerCount then
					printTargets(self, key, playerTable, color, text, icon)
				elseif playersAddedSinceLastPrint == 1 then
					SimpleTimer(customTime or 0.3, function()
						printTargets(self, key, playerTable, color, text, icon)
					end)
				end
			end
		end
	end
end

--- Display a target message of a single player.
-- @param key the option key
-- @string color the message color category
-- @string player the player name
-- @param[opt] text the message text (if nil, key is used)
-- @param[opt] icon the message icon (spell id or texture name, key is used if nil)
function boss:TargetMessage(key, color, player, text, icon)
	if self:CanPassRoleRestrictions(key) then
		local texture = icon ~= false and icons[icon or key]
		if not player then
			local isEmphasized = self:CheckFlag(key, C.EMPHASIZE)
			if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
				local msg = not text and self:IsRenameAvailable(key) and self:GetRename(key, text[1]) or type(text) == "string" and text or spells[text or key]
				self:SendMessage("BigWigs_Message", self, key, format(CL.other, msg, "???"), color, texture, isEmphasized)
			end
		elseif player == myName then
			local isEmphasized = self:CheckFlag(key, C.EMPHASIZE) or self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
			if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
				if not text and self:IsRenameAvailable(key) then
					local msg = self:GetRename(key, text[2])
					self:SendMessage("BigWigs_Message", self, key, msg, "blue", texture, isEmphasized)
				else
					local msg = type(text) == "string" and text or spells[text or key]
					self:SendMessage("BigWigs_Message", self, key, format(CL.you, msg), "blue", texture, isEmphasized)
				end
			end
		else
			-- Don't Emphasize if it's on other people when both EMPHASIZE and ME_ONLY_EMPHASIZE are enabled.
			local isEmphasized = self:CheckFlag(key, C.EMPHASIZE) and not self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
			if not self:CheckFlag(key, C.ME_ONLY) and (self:CheckFlag(key, C.MESSAGE) or isEmphasized) then
				local msg = not text and self:IsRenameAvailable(key) and self:GetRename(key, text[1]) or type(text) == "string" and text or spells[text or key]
				self:SendMessage("BigWigs_Message", self, key, format(CL.other, msg, self:ColorName(player)), color, texture, isEmphasized)
			end
		end
	end
end

do
	local blizzMessageBlocker = 0
	local function Decrement()
		blizzMessageBlocker = blizzMessageBlocker - 1
		if blizzMessageBlocker < 0 then blizzMessageBlocker = 0 end -- Should never occur
		if blizzMessageBlocker == 0 then
			core:SendMessage("BigWigs_AllowBlizzMessages")
			if Transcriptor then
				Transcriptor:AddCustomEvent("BigWigs_Debug", "BigWigs", "AllowBlizzMessages")
			end
		end
	end
	--- Temporarily prevent any Blizzard boss messages from showing for the specified duration
	-- @number duration the duration the block should last
	function boss:StopBlizzMessages(duration)
		if type(duration) == "number" then
			blizzMessageBlocker = blizzMessageBlocker + 1
			self:SimpleTimer(Decrement, duration)
			self:SendMessage("BigWigs_BlockBlizzMessages")
			self:Debug("BlockBlizzMessages", duration, blizzMessageBlocker)
		end
	end
end

do
	local GetPlayerInfoByGUID = GetPlayerInfoByGUID
	--- Temporarily replace the next Blizzard boss message with a TargetMessage
	-- @param key the option key
	-- @number duration the duration the block should last
	-- @string color the message color category
	-- @param[opt] text the message text (if nil, key is used)
	-- @param[opt] icon the message icon (spell id or texture name, key is used if nil)
	function boss:TargetMessageFromBlizzMessage(key, duration, color, text, icon)
		self:StopBlizzMessages(duration)

		if self.blizzMessageTimer then
			self:CancelTimer(self.blizzMessageTimer)
		end
		self.blizzMessageTimer = self:ScheduleTimer(function()
			self:UnregisterEvent("ENCOUNTER_WARNING")
		end, duration)

		self:RegisterEvent("ENCOUNTER_WARNING", function(event, info)
			if info.targetGUID == nil then return end

			self:CancelTimer(self.blizzMessageTimer)
			self.blizzMessageTimer = nil
			self:UnregisterEvent(event)

			local player = info.targetName
			local _, class = GetPlayerInfoByGUID(info.targetGUID)
			if class and classColorMessages then
				local classColor = GetClassColor(class)
				if classColor then
					player = classColor:WrapTextInColorCode(player)
				end
			end
			local msg
			if not text and self:IsRenameAvailable(key) then
				msg = self:GetRename(key, 1)
			else
				msg = text or self:SpellName(key)
			end
			self:Message(key, color, CL.other:format(msg, player), icon)
		end)
	end

	--- Similar to TargetMessage but expects the player name to be a secret
	-- @param key the option key
	-- @string color the message color category
	-- @param info this is the table containing the player data, the one provided by the ENCOUNTER_WARNING event, or a unit to fetch its spell target from
	-- @param[opt] text the message text (if nil, key is used)
	-- @param[opt] icon the message icon (spell id or texture name, key is used if nil)
	function boss:SecretTargetMessage(key, color, info, text, icon)
		if self:CanPassRoleRestrictions(key) then
			local player, class
			local isUnit = false
			if type(info) == "table" then
				player = info.targetName
				if player and classColorMessages and info.targetGUID then
					local _
					_, class = GetPlayerInfoByGUID(info.targetGUID)
				end
			elseif info then
				isUnit = true
				player = UnitSpellTargetName(info)
				if player and classColorMessages then
					class = UnitSpellTargetClass(info)
				end
			end
			if class then
				local classColor = GetClassColor(class)
				if classColor then
					player = classColor:WrapTextInColorCode(player)
				end
			end
			local baseMsg
			if not text and self:IsRenameAvailable(key) then
				baseMsg = self:GetRename(key, 1)
			else
				baseMsg = text or self:SpellName(key)
			end
			local msg = player and CL.other:format(baseMsg, player) or baseMsg
			local meOnlyEmph = self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
			if isUnit and player and meOnlyEmph then
				local isOnMe = PlayerIsSpellTarget(info)
				self:SendMessage("BigWigs_SecretEmphasizedMessage", self, key, CL.you:format(baseMsg), "blue", isOnMe)
				if not self:CheckFlag(key, C.ME_ONLY) then
					self:Message(key, color, msg, icon, true)
				end
			else
				self:Message(key, color, msg, icon, meOnlyEmph)
			end
		end
	end
end

--- Temporarily replace the next Blizzard boss message with a personal message in blue
-- @param key the option key
-- @number duration the duration the block should last
-- @param[opt] localeString if nil then the "%s on YOU" string will be used, if false then the text field will be printed directly, otherwise the common locale will be referenced via CL[localeString]
-- @param[opt] text the message text (if nil, key is used, if true, the raw Blizzard message is used)
-- @param[opt] icon the message icon (spell id or texture name or true to use the Blizzard provided icon)
-- @bool[opt] mustDefineTarget if true, a message will only be shown if Blizzard defines a player target in the boss message
-- @param[opt] callbackIfOnMe an optional function to run
function boss:PersonalMessageFromBlizzMessage(key, duration, localeString, text, icon, mustDefineTarget, callbackIfOnMe)
	self:StopBlizzMessages(duration)

	if self:CanPassRoleRestrictions(key) then
		local isEmphasized = self:CheckFlag(key, C.EMPHASIZE) or self:CheckFlag(key, C.ME_ONLY_EMPHASIZE)
		if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
			if self.blizzMessageTimer then
				self:CancelTimer(self.blizzMessageTimer)
			end
			self.blizzMessageTimer = self:ScheduleTimer(function()
				self:UnregisterEvent("ENCOUNTER_WARNING")
			end, duration)

			self:RegisterEvent("ENCOUNTER_WARNING", function(event, infoTable)
				if infoTable.targetGUID == nil and mustDefineTarget then return end

				self:CancelTimer(self.blizzMessageTimer)
				self.blizzMessageTimer = nil
				self:UnregisterEvent(event)

				if text == true then
					local iconToUse = nil
					if icon == true then
						iconToUse = infoTable.iconFileID
					elseif icon ~= false then
						iconToUse = icons[icon or key]
					end
					self:SendMessage("BigWigs_Message", self, key, infoTable.text, "blue", iconToUse, isEmphasized)
				else
					local str = localeString and CL[localeString] or CL.you
					local msg
					if not text and self:IsRenameAvailable(key) then
						msg = localeString == false and self:GetRename(key, 1) or format(str, self:GetRename(key, 1))
					else
						msg = localeString == false and text or format(str, type(text) == "string" and text or spells[text or key])
					end
					self:SendMessage("BigWigs_Message", self, key, msg, "blue", icon ~= false and icons[icon or key], isEmphasized)
				end
				if callbackIfOnMe then
					callbackIfOnMe(self)
				end
			end)
		end
	end
end

--- Show a message for a secret spellId.
-- @param key the option key
-- @string color the message color category
-- @number spellId the secret spellId from which the icon and text are derived
-- @param[opt] unit the casting unit, used to add its target to the message
function boss:SecretMessage(key, color, spellId, unit)
	local isEmphasized = self:CheckFlag(key, C.EMPHASIZE)
	if self:CheckFlag(key, C.MESSAGE) or isEmphasized then
		local text = GetSpellName(spellId)
		if unit then
			local targetName = UnitSpellTargetName(unit)
			if targetName then
				local class = classColorMessages and UnitSpellTargetClass(unit)
				local classColor = class and GetClassColor(class)
				if classColor then
					targetName = classColor:WrapTextInColorCode(targetName)
				end
				text = CL.other:format(text, targetName)
			end
		end
		self:SendMessage("BigWigs_Message", self, key, text, color, GetSpellTexture(spellId), isEmphasized)
	end
end

--- Prevent any middle-screen boss emotes from showing.
--- Only allowed for trash or world modules, normal modules do this automatically.
--- If your module doesn't disable, you will need to manually allow them again.
function boss:BlockBossEmotes()
	if self:IsTrashModule() or self:IsWorldModule() then
		self:SendMessage("BigWigs_BlockBossEmotes", self)
	end
end

--- Allow middle-screen boss emotes to show, use after blocking them.
--- This will be called automatically on module disable, so you don't need to call this unless your module doesn't disable itself.
function boss:AllowBossEmotes()
	if self:IsTrashModule() or self:IsWorldModule() then
		self:SendMessage("BigWigs_AllowBossEmotes", self)
	end
end

-------------------------------------------------------------------------------
-- Bars.
-- @section bars
--

do
	local badBar = "Attempted to start bar %q without a valid time."
	local badTargetBar = "Attempted to start target bar %q without a valid time."

	local countString = "%((%d%d?)%)"
	if myLocale == "zhCN" or myLocale == "zhTW" then
		countString = "（(%d%d?)）"
	end

	--- Display a bar.
	-- @param key the option key
	-- @param length the bar duration in seconds, or a table containing {remaining duration, max duration, max queue duration}
	-- @param[opt] text the bar text (if nil, key is used)
	-- @param[opt] icon the bar icon (spell id or texture name)
	-- @param[opt] eventId the timeline event ID (Retail only)
	function boss:Bar(key, length, text, icon, eventId)
		local lengthType = type(length)
		if not length then
			if not self.missing then self.missing = {} end
			local stage = self:GetStage() or 0
			if not self.missing[key] then
				local t = GetTime()
				self.missing[key] = {[stage] = {t}}
			elseif not self.missing[key][stage] then
				local t = GetTime()
				self.missing[key][stage] = {t}
			else
				local t, c = GetTime(), #self.missing[key][stage]
				self.missing[key][stage][c+1] = t
			end
			return
		elseif lengthType ~= "number" and lengthType ~= "table" then
			core:Print(format(badBar, key))
			return
		elseif length == 0 then
			return
		end
		local time, maxTime, maxQueueDuration = length, nil, false
		if lengthType == "table" then
			time = length[1]
			maxTime = length[2]
			if length[3] ~= nil then
				maxQueueDuration = length[3]
			end
		end
		local textType = type(text)
		local msg
		if not text and self:IsRenameAvailable(key) then
			msg = self:GetRename(key, 1)
		else
			msg = textType == "string" and text or spells[text or key]
		end
		local isBarEnabled = checkFlag(self, key, C.BAR)
		if isBarEnabled then
			self:SendMessage("BigWigs_StartBar", self, key, msg, time, icons[icon or textType == "number" and text or key], maxQueueDuration, maxTime, nil, eventId)
		end
		if checkFlag(self, key, C.COUNTDOWN) then
			self:SendMessage("BigWigs_StartCountdown", self, key, msg, time)
		end
		local counter = msg:match(countString)
		self:SendMessage("BigWigs_Timer", self, key, time, maxTime, msg, counter and tonumber(counter) or 0, icons[icon or textType == "number" and text or key], false, isBarEnabled)
	end

	--- Display a cooldown bar.
	-- Indicates an unreliable duration by prefixing the time with "~"
	-- @param key the option key
	-- @param length the bar duration in seconds, or a table containing {current duration, max duration, max queue duration}
	-- @param[opt] text the bar text (if nil, key is used)
	-- @param[opt] icon the bar icon (spell id or texture name)
	-- @param[opt] eventId the timeline event ID (Retail only)
	function boss:CDBar(key, length, text, icon, eventId)
		local lengthType = type(length)
		if not length then
			if not self.missing then self.missing = {} end
			local stage = self:GetStage() or 0
			if not self.missing[key] then
				local t = GetTime()
				self.missing[key] = {[stage] = {t}}
			elseif not self.missing[key][stage] then
				local t = GetTime()
				self.missing[key][stage] = {t}
			else
				local t, c = GetTime(), #self.missing[key][stage]
				self.missing[key][stage][c+1] = t
			end
			return
		elseif lengthType ~= "number" and lengthType ~= "table" then
			core:Print(format(badBar, key))
			return
		elseif length == 0 then
			return
		end
		local time, maxTime, maxQueueDuration = length, nil, true
		if lengthType == "table" then
			time = length[1]
			maxTime = length[2]
			if length[3] ~= nil then
				maxQueueDuration = length[3]
			end
		end
		local textType = type(text)
		local msg
		if not text and self:IsRenameAvailable(key) then
			msg = self:GetRename(key, 1)
		else
			msg = textType == "string" and text or spells[text or key]
		end
		local isBarEnabled = checkFlag(self, key, C.BAR)
		if isBarEnabled then
			self:SendMessage("BigWigs_StartBar", self, key, msg, time, icons[icon or textType == "number" and text or key], maxQueueDuration, maxTime, nil, eventId)
		end
		if checkFlag(self, key, C.COUNTDOWN) then
			self:SendMessage("BigWigs_StartCountdown", self, key, msg, time)
		end
		local counter = msg:match(countString)
		self:SendMessage("BigWigs_Timer", self, key, time, maxTime, msg, counter and tonumber(counter) or 0, icons[icon or textType == "number" and text or key], true, isBarEnabled)
	end

	--- Display a target bar.
	-- @param key the option key
	-- @param length the bar duration in seconds, or a table containing {current duration, max duration}
	-- @string player the player name to show on the bar
	-- @param[opt] text the bar text (if nil, key is used)
	-- @param[opt] icon the bar icon (spell id or texture name)
	function boss:TargetBar(key, length, player, text, icon)
		local lengthType = type(length)
		if (lengthType ~= "number" and lengthType ~= "table") or length == 0 then
			core:Print(format(badTargetBar, key))
			return
		end
		local time, maxTime
		if lengthType == "table" then
			time = length[1]
			maxTime = length[2]
		else
			time = length
		end
		local textType = type(text)
		local isBarEnabled = checkFlag(self, key, C.BAR)
		if not player and isBarEnabled then
			self:SendMessage("BigWigs_StartBar", self, key, format(CL.other, textType == "string" and text or spells[text or key], "???"), time, icons[icon or textType == "number" and text or key], false, maxTime)
			return
		end
		if player == myName then
			local msg = format(CL.you, textType == "string" and text or spells[text or key])
			if isBarEnabled then
				self:SendMessage("BigWigs_StartBar", self, key, msg, time, icons[icon or textType == "number" and text or key], false, maxTime)
			end
			if checkFlag(self, key, C.COUNTDOWN) then
				self:SendMessage("BigWigs_StartCountdown", self, key, msg, time)
			end
			local counter = msg:match(countString)
			self:SendMessage("BigWigs_TargetTimer", self, key, time, maxTime, msg, counter and tonumber(counter) or 0, icons[icon or textType == "number" and text or key], player, isBarEnabled)
		else
			local msg = format(CL.other, textType == "string" and text or spells[text or key], self:ColorName(player, nil, true))
			if not checkFlag(self, key, C.ME_ONLY) and isBarEnabled then
				self:SendMessage("BigWigs_StartBar", self, key, msg, time, icons[icon or textType == "number" and text or key], false, maxTime)
			end
			local counter = msg:match(countString)
			self:SendMessage("BigWigs_TargetTimer", self, key, time, maxTime, msg, counter and tonumber(counter) or 0, icons[icon or textType == "number" and text or key], player, isBarEnabled)
		end
	end

	--- Display a cast bar.
	-- @param key the option key
	-- @param length the bar duration in seconds, or a table containing {current duration, max duration}
	-- @param[opt] text the bar text (if nil, key is used)
	-- @param[opt] icon the bar icon (spell id or texture name)
	-- @param[opt] eventId the timeline event ID (Retail only)
	function boss:CastBar(key, length, text, icon, eventId)
		local lengthType = type(length)
		if (lengthType ~= "number" and lengthType ~= "table") or length == 0 then
			core:Print(format(badBar, key))
			return
		end
		local time, maxTime
		if lengthType == "table" then
			time = length[1]
			maxTime = length[2]
		else
			time = length
		end
		local textType = type(text)
		local msg, rawText, texture
		if textType == "number" and text < 10 and self:IsRenameAvailable(key) then
			rawText = self:GetRename(key, text)
			msg = rawText
			texture = icons[icon or key]
		else
			rawText = textType == "string" and text or spells[text or key]
			msg = format(CL.cast, rawText)
			texture = icons[icon or textType == "number" and text or key]
		end
		local isBarEnabled = checkFlag(self, key, C.CASTBAR)
		if isBarEnabled then
			self:SendMessage("BigWigs_StartBar", self, key, msg, time, texture, false, maxTime, nil, eventId)
		end
		if checkFlag(self, key, C.CASTBAR_COUNTDOWN) then
			self:SendMessage("BigWigs_StartCountdown", self, key, msg, time)
		end
		local counter = msg:match(countString)
		self:SendMessage("BigWigs_CastTimer", self, key, time, maxTime, msg, counter and tonumber(counter) or 0, texture, rawText, isBarEnabled)
	end
end

--- Stop a bar.
-- @param text the bar text, or a spellId which is converted into the spell name and used
-- @string[opt] player the player name if stopping a target bar
function boss:StopBar(text, player)
	local msg = type(text) == "number" and spells[text] or text
	if player then
		if player == myName then
			msg = format(CL.you, msg)
			self:SendMessage("BigWigs_StopBar", self, msg)
			self:SendMessage("BigWigs_StopCountdown", self, msg)
		else
			self:SendMessage("BigWigs_StopBar", self, format(CL.other, msg, self:ColorName(player, nil, true)))
		end
	else
		self:SendMessage("BigWigs_StopBar", self, msg)
		self:SendMessage("BigWigs_StopCountdown", self, msg)
	end
	self:Debug(":StopBar", msg, player)
end

--- Stop a cast bar.
-- @param textOrKey the bar text, a spellId which is converted into the spell name, or the option key when using renamePosition
-- @number[opt] renamePosition the rename position to look up via GetRename
function boss:StopCastBar(textOrKey, renamePosition)
	local msg
	if renamePosition then
		msg = self:GetRename(textOrKey, renamePosition)
	else
		msg = format(CL.cast, type(textOrKey) == "number" and spells[textOrKey] or textOrKey)
	end
	self:SendMessage("BigWigs_StopBar", self, msg)
	self:SendMessage("BigWigs_StopCountdown", self, msg)
end

--- Pause a bar.
-- @param key the option key
-- @param[opt] text the bar text
function boss:PauseBar(key, text)
	local msg = text or spells[key]
	self:SendMessage("BigWigs_PauseBar", self, msg)
	self:SendMessage("BigWigs_StopCountdown", self, msg)
end

--- Resume a paused bar.
-- @param key the option key
-- @param[opt] text the bar text
function boss:ResumeBar(key, text)
	local msg = text or spells[key]
	self:SendMessage("BigWigs_ResumeBar", self, msg)
	if checkFlag(self, key, C.COUNTDOWN) then
		local seconds = self:BarTimeLeft(msg)
		if seconds > 0 then
			self:SendMessage("BigWigs_StartCountdown", self, key, msg, seconds)
		end
	end
end

--- Get the time left for a running bar.
-- @param text the bar text
-- @return the remaining duration in seconds or 0
function boss:BarTimeLeft(text)
	local bars = plugins.Bars
	if bars then
		return bars:GetBarTimeLeft(self, type(text) == "number" and spells[text] or text)
	end
	return 0
end

-------------------------------------------------------------------------------
-- Nameplates.
-- @section nameplates
--

do
	--- Start showing a nameplate icon.
	-- @param key the option key
	-- @number seconds the duration in seconds
	-- @string guid Anchor to a unit's nameplate by GUID
	-- @param[opt] customIconOrText a custom icon (File ID as a number) or text to show text instead
	function boss:Nameplate(key, seconds, guid, customIconOrText)
		if not engagedGUIDs[guid] then
			-- in rare cases a NPC can start casting before being engaged, make sure this timer isn't overwritten
			engagedGUIDs[guid] = true
		end
		self:SendMessage("BigWigs_StartNameplate", self, guid, key, seconds, customIconOrText)
		if checkFlag(self, key, C.NAMEPLATE) and checkFlag(self, key, C.COUNTDOWN) then
			self:SendMessage("BigWigs_StartCountdown", self, key, spells[key], seconds, guid)
		end
	end

	--- Stop showing a nameplate icon.
	-- @param key the option key
	-- @string guid nameplate unit's guid
	-- @string[opt] text the specific text to clear, if clearing text instead of an icon
	function boss:StopNameplate(key, guid, text)
		self:SendMessage("BigWigs_StopNameplate", self, guid, key, text)
		if checkFlag(self, key, C.COUNTDOWN) then
			self:SendMessage("BigWigs_StopCountdown", self, spells[key], guid)
		end
	end

	--- Clear everything on a nameplate.
	-- @string guid nameplate unit's guid
	function boss:ClearNameplate(guid)
		self:SendMessage("BigWigs_ClearNameplate", self, guid)
	end
end

--- [DEPRECATED] Toggle showing hostile nameplates to the enabled state.
function boss:ShowPlates()
	self:SendMessage("BigWigs_EnableHostileNameplates", self)
end

--- [DEPRECATED] Toggle showing hostile nameplates to the disabled state.
function boss:HidePlates()
	self:SendMessage("BigWigs_DisableHostileNameplates", self)
end

--- [DEPRECATED] Add icon to hostile nameplate.
-- @number spellId the associated spell id
-- @string guid the hostile unit guid
-- @number[opt] duration the duration of the aura
-- @bool[opt] desaturate true if the texture should be desaturated
function boss:AddPlateIcon(spellId, guid, duration, desaturate)
	self:SendMessage("BigWigs_AddNameplateIcon", self, guid, icons[spellId], duration, desaturate)
end

--- [DEPRECATED] Remove icon from hostile nameplate.
-- @number spellId the associated spell id, passing nil removes all icons
-- @string guid the hostile unit guid
function boss:RemovePlateIcon(spellId, guid)
	self:SendMessage("BigWigs_RemoveNameplateIcon", self, guid, spellId and icons[spellId])
end

-------------------------------------------------------------------------------
-- Icons.
-- @section icons
--

--- Set the primary (skull by default) raid target icon. No icon will be set if the player already has one on them.
-- @param key the option key
-- @string[opt] player the player to mark (if nil, the icon is removed)
function boss:PrimaryIcon(key, player)
	if isModern then return end
	if key and not checkFlag(self, key, C.ICON) then return end
	if not player then
		self:SendMessage("BigWigs_RemoveRaidIcon", self, 1)
	else
		self:SendMessage("BigWigs_SetRaidIcon", self, player, 1)
	end
end

--- Set the secondary (cross by default) raid target icon. No icon will be set if the player already has one on them.
-- @param key the option key
-- @string[opt] player the player to mark (if nil, the icon is removed)
function boss:SecondaryIcon(key, player)
	if isModern then return end
	if key and not checkFlag(self, key, C.ICON) then return end
	if not player then
		self:SendMessage("BigWigs_RemoveRaidIcon", self, 2)
	else
		self:SendMessage("BigWigs_SetRaidIcon", self, player, 2)
	end
end

--- Directly set any raid target icon on a unit based on a custom option key.
-- @param key the option key
-- @string unit the unit (player/npc) to mark
-- @number[opt] icon the icon to mark the player with, numbering from 1-8 (if nil, the icon is removed)
function boss:CustomIcon(key, unit, icon)
	if isModern then return end
	if key == false or self:GetOption(key) then
		if solo then -- setting the same icon twice while not in a group removes it
			SetRaidTarget(unit, 0)
		end
		SetRaidTarget(unit, icon or 0)
		self:Debug(":CustomIcon", key, unit, icon)
	end
end

do
	local flagToIcon = {
		[0x00000001] = 1, -- COMBATLOG_OBJECT_RAIDTARGET1
		[0x00000002] = 2, -- COMBATLOG_OBJECT_RAIDTARGET2
		[0x00000004] = 3, -- COMBATLOG_OBJECT_RAIDTARGET3
		[0x00000008] = 4, -- COMBATLOG_OBJECT_RAIDTARGET4
		[0x00000010] = 5, -- COMBATLOG_OBJECT_RAIDTARGET5
		[0x00000020] = 6, -- COMBATLOG_OBJECT_RAIDTARGET6
		[0x00000040] = 7, -- COMBATLOG_OBJECT_RAIDTARGET7
		[0x00000080] = 8, -- COMBATLOG_OBJECT_RAIDTARGET8
	}
	local GetRaidTargetIndex = GetRaidTargetIndex
	--- Get the raid target icon currently set on a unit based on a unit token (string) or combat log flags (number).
	-- @param unitOrFlags unit token or combat log flags
	-- @return number The number based on the icon ranging from 1-8 (nil if no icon is set)
	function boss:GetIcon(unitOrFlags)
		if type(unitOrFlags) == "string" then
			local icon = GetRaidTargetIndex(unitOrFlags)
			return icon
		else
			local flag = band(unitOrFlags, 255) -- COMBATLOG_OBJECT_RAIDTARGET_MASK = 255
			return flagToIcon[flag]
		end
	end
end

do
	local markerIcons = {
		"|T137001:0|t",
		"|T137002:0|t",
		"|T137003:0|t",
		"|T137004:0|t",
		"|T137005:0|t",
		"|T137006:0|t",
		"|T137007:0|t",
		"|T137008:0|t",
	}
	--- Get the raid target icon texture from a number ranging from 1-8
	-- @number position The number from 1-8
	-- @return string A texture you can embed into a string
	function boss:GetIconTexture(position)
		return markerIcons[position]
	end
end

-------------------------------------------------------------------------------
-- Chat.
-- @section chat
--

do
	local on = "%s on %s"
	--- Send a message in SAY. Generally used for abilities where you need to spread out or run away.
	-- @param key the option key
	-- @param msg the message to say (if nil, key is used)
	-- @bool[opt] directPrint if true, skip formatting the message and print the string directly to chat.
	-- @string[opt] englishText The text string to replace the message with if the user has enabled the option to only print messages in English
	function boss:Say(key, msg, directPrint, englishText)
		if not checkFlag(self, key, C.SAY) then return end
		if directPrint then
			SendChatMessage(englishSayMessages and englishText or msg, "SAY")
		else
			if englishSayMessages and englishText then
				SendChatMessage(format(on, englishText, myName), "SAY")
			else
				SendChatMessage(format(CL.on, msg and (type(msg) == "number" and spells[msg] or msg) or spells[key], myName), "SAY")
			end
		end
		self:Debug(":Say", key, msg, directPrint, englishText)
	end

	--- Send a message in YELL. Generally used for abilities where you need to group up.
	-- @param key the option key
	-- @param msg the message to yell (if nil, key is used)
	-- @bool[opt] directPrint if true, skip formatting the message and print the string directly to chat.
	-- @string[opt] englishText The text string to replace the message with if the user has enabled the option to only print messages in English
	function boss:Yell(key, msg, directPrint, englishText)
		if not checkFlag(self, key, C.SAY) then return end
		if directPrint then
			SendChatMessage(englishSayMessages and englishText or msg, "YELL")
		else
			if englishSayMessages and englishText then
				SendChatMessage(format(on, englishText, myName), "YELL")
			else
				SendChatMessage(format(CL.on, msg and (type(msg) == "number" and spells[msg] or msg) or spells[key], myName), "YELL")
			end
		end
		self:Debug(":Yell", key, msg, directPrint, englishText)
	end
end

--- Cancel a countdown using say messages.
-- @param key the option key
function boss:CancelSayCountdown(key)
	if not checkFlag(self, key, C.SAY_COUNTDOWN) then return end
	local tbl = self.sayCountdowns[key]
	if tbl then
		tbl[1] = true
	end
end

--- Cancel a countdown using yell messages.
-- @param key the option key
function boss:CancelYellCountdown(key)
	if not checkFlag(self, key, C.SAY_COUNTDOWN) then return end
	local tbl = self.sayCountdowns[key]
	if tbl then
		tbl[1] = true
	end
end

do
	local iconList = {
		"{rt1}","{rt2}","{rt3}","{rt4}","{rt5}","{rt6}","{rt7}","{rt8}",
	}
	--- Start a countdown using say messages. Generally used for abilities where you need to spread out or run away.
	-- @param key the option key
	-- @number seconds the amount of time in seconds until the countdown expires
	-- @param[opt] textOrIcon Attach additional text to the countdown if passed a text string, attach a raid icon if passed a number [1-8]
	-- @number[opt] startAt When to start sending messages in say, default value is at 3 seconds remaining
	-- @string[opt] englishText The text string to replace the message with if the user has enabled the option to only print messages in English
	function boss:SayCountdown(key, seconds, textOrIcon, startAt, englishText)
		if not checkFlag(self, key, C.SAY_COUNTDOWN) then return end
		local start = startAt or 3
		local tbl = {false}
		local text = (type(textOrIcon) == "number" and iconList[textOrIcon]) or (englishSayMessages and englishText) or textOrIcon
		local function printTime()
			if not tbl[1] then
				SendChatMessage(text and format("%s %d", text, start) or start, "SAY")
				start = start - 1
			end
		end
		local startOffset = start + 0.2
		for i = 1.2, startOffset do
			SimpleTimer(seconds-i, printTime)
		end
		self.sayCountdowns[key] = tbl
	end

	--- Start a countdown using yell messages. Generally used for abilities where you need to group up.
	-- @param key the option key
	-- @number seconds the amount of time in seconds until the countdown expires
	-- @param[opt] textOrIcon Attach additional text to the countdown if passed a text string, attach a raid icon if passed a number [1-8]
	-- @number[opt] startAt When to start sending messages in yell, default value is at 3 seconds remaining
	-- @string[opt] englishText The text string to replace the message with if the user has enabled the option to only print messages in English
	function boss:YellCountdown(key, seconds, textOrIcon, startAt, englishText)
		if not checkFlag(self, key, C.SAY_COUNTDOWN) then return end
		local start = startAt or 3
		local tbl = {false}
		local text = (type(textOrIcon) == "number" and iconList[textOrIcon]) or (englishSayMessages and englishText) or textOrIcon
		local function printTime()
			if not tbl[1] then
				SendChatMessage(text and format("%s %d", text, start) or start, "YELL")
				start = start - 1
			end
		end
		local startOffset = start + 0.2
		for i = 1.2, startOffset do
			SimpleTimer(seconds-i, printTime)
		end
		self.sayCountdowns[key] = tbl
	end
end

-------------------------------------------------------------------------------
-- Misc.
-- @section misc
--

do
	local issecretvalue = issecretvalue
	--- Check if a value is flagged as being a secret
	-- @param value the value to check
	function boss:IsSecret(value)
		return issecretvalue(value)
	end
end

--- Trigger a function after a specific delay
-- @param func callback function to trigger after the delay
-- @number delay how long to wait until triggering the function
function boss:SimpleTimer(func, delay)
	SimpleTimer(delay, func)
end

do
	local Timer = loader.CTimerNewTimer
	function boss:ScheduleTimer(func, delay, one, two, three, four, five, six, seven, eight)
		if type(func) == "function" then
			local timerId = Timer(delay, function() func(one, two, three, four, five, six, seven, eight) end)
			scheduledEvents[self][timerId] = true
			return timerId
		else
			local timerId = Timer(delay, function() self[func](self, one, two, three, four, five, six, seven, eight) end)
			scheduledEvents[self][timerId] = true
			return timerId
		end
	end
end

do
	local Ticker = loader.CTimerNewTicker
	function boss:ScheduleRepeatingTimer(func, delay, one, two, three, four, five, six, seven, eight)
		if type(func) == "function" then
			local timerId = Ticker(delay, function() func(one, two, three, four, five, six, seven, eight) end)
			scheduledEvents[self][timerId] = true
			return timerId
		else
			local timerId = Ticker(delay, function() self[func](self, one, two, three, four, five, six, seven, eight) end)
			scheduledEvents[self][timerId] = true
			return timerId
		end
	end
end

function boss:CancelTimer(timerId)
	if scheduledEvents[self] and scheduledEvents[self][timerId] then
		timerId:Cancel()
		scheduledEvents[self][timerId] = nil
	end
end

function boss:CancelAllTimers()
	for k in next, scheduledEvents[self] do
		k:Cancel()
	end
	scheduledEvents[self] = {}
end

do
	local function setNameCallback(self, name, func)
		local state = scheduledCallbacksByName[self]
		if not state then
			state = {
				keyToId = {},
				idToKey = {},
				callbacks = {},
				nextId = 0,
				map = NewTimedSignalMap(function(id)
					local callback = state.callbacks[id]
					if callback then
						local key = state.idToKey[id]
						state.idToKey[id] = nil
						state.callbacks[id] = nil
						if key ~= nil and state.keyToId[key] == id then
							state.keyToId[key] = nil
						end
						callback()
					end
				end),
			}
			scheduledCallbacksByName[self] = state
		end
		local id = state.keyToId[name]
		if not id then
			id = state.nextId + 1
			state.nextId = id
			state.keyToId[name] = id
			state.idToKey[id] = name
		end
		state.callbacks[id] = func
		return state.map, id
	end

	--- Schedule or replace a keyed callback after a delay.
	-- @param key numeric ID or string name
	-- @number delay how long to wait in seconds until triggering the function
	-- @param func callback function to trigger after the delay
	function boss:ScheduleCallback(key, delay, func)
		if type(key) == "number" then
			local state = scheduledCallbacksByID[self]
			state.callbacks[key] = func
			state.map:SignalAfter(key, delay)
		else
			local map, id = setNameCallback(self, key, func)
			map:SignalAfter(id, delay)
		end
	end

	--- Schedule or replace a keyed callback at a specific GetTime() timestamp.
	-- @param key numeric ID or string name
	-- @number timestamp the GetTime() value at which to trigger the function
	-- @param func callback function to trigger at the timestamp
	function boss:ScheduleCallbackAt(key, timestamp, func)
		if type(key) == "number" then
			local state = scheduledCallbacksByID[self]
			state.callbacks[key] = func
			state.map:SignalAt(key, timestamp)
		else
			local map, id = setNameCallback(self, key, func)
			map:SignalAt(id, timestamp)
		end
	end
end

--- Cancel a callback scheduled with ScheduleCallback or ScheduleCallbackAt.
-- @param key numeric ID or string name
function boss:CancelCallback(key)
	if type(key) == "number" then
		local state = scheduledCallbacksByID[self]
		state.map:CancelSignal(key)
		state.callbacks[key] = nil
		return
	end
	local state = scheduledCallbacksByName[self]
	if not state then return end
	local id = state.keyToId[key]
	if not id then return end
	state.map:CancelSignal(id)
	state.keyToId[key] = nil
	state.idToKey[id] = nil
	state.callbacks[id] = nil
end

--- Check whether a keyed callback is currently scheduled.
-- @param key numeric ID or string name
-- @return boolean
function boss:HasCallback(key)
	if type(key) == "number" then
		return scheduledCallbacksByID[self].map:HasSignal(key)
	end
	local state = scheduledCallbacksByName[self]
	if not state then return false end
	local id = state.keyToId[key]
	if not id then return false end
	return state.map:HasSignal(id)
end

--- Get the remaining time for a scheduled keyed callback.
-- @param key numeric ID or string name
-- @return number
function boss:GetCallbackRemainingTime(key)
	local signalTime
	if type(key) == "number" then
		signalTime = scheduledCallbacksByID[self].map:GetSignalTime(key)
	else
		local state = scheduledCallbacksByName[self]
		if not state then return 0 end
		local id = state.keyToId[key]
		if not id then return 0 end
		signalTime = state.map:GetSignalTime(id)
	end
	if not signalTime then return 0 end
	local remaining = signalTime - GetTime()
	return remaining > 0 and remaining or 0
end

--- Flash the screen edges.
-- @param key the option key
-- @param[opt] icon the icon to pulse if PULSE is set (if nil, key is used)
function boss:Flash(key, icon)
	--if checkFlag(self, key, C.FLASH) then
	--	self:SendMessage("BigWigs_Flash", self, key)
	--end
	--if checkFlag(self, key, C.PULSE) then
	--	self:SendMessage("BigWigs_Pulse", self, key, icons[icon or key])
	--end
end

--- Play a sound.
-- @param key the option key
-- @string sound the sound to play
-- @string[opt] voice command to play when using a voice pack
-- @param[opt] player either a string or a table of players to prevent playing a sound if ME_ONLY is enabled
function boss:PlaySound(key, sound, voice, player)
	if checkFlag(self, key, C.SOUND) then
		if player then
			local meOnly = checkFlag(self, key, C.ME_ONLY)
			if type(player) == "table" then
				if meOnly then
					if player[#player] == myNameWithColor or player[#player] == myName then -- Old table format, new table format
						if hasVoice and checkFlag(self, key, C.VOICE) then
							self:SendMessage("BigWigs_Voice", self, key, sound, true)
						else
							self:SendMessage("BigWigs_Sound", self, key, sound)
						end
					end
				elseif #player == 1 then
					if hasVoice and checkFlag(self, key, C.VOICE) then
						self:SendMessage("BigWigs_Voice", self, key, sound, player[1] == myNameWithColor or player[1] == myName)
					else
						self:SendMessage("BigWigs_Sound", self, key, sound)
					end
				end
			else
				if not meOnly or (meOnly and player == myName) then
					if hasVoice and checkFlag(self, key, C.VOICE) then
						self:SendMessage("BigWigs_Voice", self, key, sound, player == myName)
					else
						self:SendMessage("BigWigs_Sound", self, key, sound)
					end
				end
			end
		else
			if hasVoice and checkFlag(self, key, C.VOICE) then
				self:SendMessage("BigWigs_Voice", self, key, sound)
			else
				self:SendMessage("BigWigs_Sound", self, key, sound)
			end
		end
	end
end

--- Request to play the victory sound.
function boss:PlayVictorySound()
	self:SendMessage("BigWigs_VictorySound", self)
end

--- Play a sound file.
-- @param sound Either a FileID (number), or the path to a sound file (string)
-- @string[opt] channel the channel the sound should play on, defaults to "Master"
function boss:PlaySoundFile(sound, channel)
	PlaySoundFile(sound, channel or "Master")
end

do
	local SendAddonMessage, IsInGroup = loader.SendAddonMessage, IsInGroup
	--- Send an addon sync to other players.
	-- @param msg the sync message/prefix
	-- @param[opt] extra other optional value you want to send
	-- @bool[opt] noResend if true, no re-send will be attempted if the message fails to send
	-- @usage self:Sync("abilityPrefix", data)
	-- @usage self:Sync("ability")
	function boss:Sync(msg, extra, noResend)
		if msg then
			if IsInGroup() then
				local messageToTransmit
				if extra then
					messageToTransmit = "B^".. msg .."^".. extra
				else
					messageToTransmit = "B^".. msg
				end
				local result = SendAddonMessage("BigWigs", messageToTransmit, IsInGroup(2) and "INSTANCE_CHAT" or "RAID")
				if type(result) == "number" and result > 0 then
					if result == 3 or result == 8 or result == 9 then -- AddonMessageThrottle, ChannelThrottle, GeneralError
						if not noResend then
							self:SimpleTimer(function() if self:IsEnabled() then self:Sync(msg, extra) end end, 1)
							return
						end
					elseif result ~= 11 then -- AddOnMessageLockdown
						local errorMsg = format("Failed to send boss comm %q. Error code: %d", messageToTransmit, result)
						core:Error(errorMsg, nil, self.isLittleWigs)
					end
				end
				self:SendMessage("BigWigs_BossComm", msg, extra, myName)
			else
				self:SendMessage("BigWigs_BossComm", msg, extra, myName)
			end
		end
	end
end

do
	if myLocale == "zhCN" or myLocale == "zhTW" or myLocale == "koKR" then
		function boss:AbbreviateNumber(amount)
			if amount >= 100000000 then -- 100,000,000
				return format(CL.amount_one, amount/100000000)
			elseif amount >= 10000 then -- 10,000
				return format(CL.amount_two, amount/10000)
			elseif amount >= 1000 then -- 1,000
				return format(CL.amount_three, amount/1000)
			else
				return format("%d", amount)
			end
		end
	else
		--- Return a string as a formatted abbreviated number.
		-- @number amount the number you wish to abbreviate
		-- @return string the formatted string e.g. 10M or 10K
		function boss:AbbreviateNumber(amount)
			if amount >= 1000000000 then -- 1,000,000,000
				return format(CL.amount_one, amount/1000000000)
			elseif amount >= 1000000 then -- 1,000,000
				return format(CL.amount_two, amount/1000000)
			elseif amount >= 1000 then -- 1,000
				return format(CL.amount_three, amount/1000)
			else
				return format("%d", amount)
			end
		end
	end
end

do
	local moduleBlockedHealthCheckList = {}

	--- Check if this unit should not be shown in the wipe health check.
	-- @number creatureID the creature ID to check
	-- @return boolean
	function boss:IsUnitBlockedFromWipeHealthCheck(creatureID)
		if not moduleBlockedHealthCheckList[self] or not moduleBlockedHealthCheckList[self][creatureID] then
			return false
		else
			return true
		end
	end

	--- Assign a list of units that should never show in the wipe health check.
	-- @param listOfUnits the table storing the list of units via creature IDs e.g. {[12345] = true}
	function boss:SetBlockedUnitsForWipeHealthCheck(listOfUnits)
		if moduleBlockedHealthCheckList[self] then
			error(("Module %q already has a list of blocked health check units set."):format(self.moduleName))
			return
		end
		moduleBlockedHealthCheckList[self] = listOfUnits
	end
end

--- Start a "berserk" bar, and optionally also show an engage message, and multiple reminder messages.
-- @number seconds the time before the boss enrages/berserks
-- @param[opt] noMessages if any value, don't display an engage message. If set to 0, don't display any messages
-- @string[opt] customBoss set a custom boss name
-- @string[opt] customBerserk set a custom berserk name (and icon if a spell id), defaults to "Berserk"
-- @string[opt] customFinalMessage set a custom message to display when the berserk timer finishes
-- @string[opt] customBarText set a custom text to display on the Berserk bar
function boss:Berserk(seconds, noMessages, customBoss, customBerserk, customFinalMessage, customBarText)
	local name = customBoss or self.displayName
	local key = "berserk"

	-- There are many Berserks, but we use 26662 because Brutallus uses this one.
	-- Brutallus is da bomb.
	local icon = 26662
	local berserk = spells[icon]
	if type(customBerserk) == "number" then
		key = customBerserk
		berserk = spells[customBerserk]
		icon = customBerserk
	elseif type(customBerserk) == "string" then
		berserk = customBerserk
	end

	self:Bar(key, seconds, customBarText or berserk, icon)

	if not noMessages then
		-- Engage warning with minutes to enrage
		self:Message(key, "yellow", format(CL.custom_start, name, berserk, seconds / 60), false)
	end

	if noMessages ~= 0 then
		self:DelayedMessage(key, seconds - 60, "orange", format(CL.custom_min, berserk, 1))
		self:DelayedMessage(key, seconds - 30, "orange", format(CL.custom_sec, berserk, 30))
		self:DelayedMessage(key, seconds - 10, "orange", format(CL.custom_sec, berserk, 10))
		self:DelayedMessage(key, seconds - 5, "orange", format(CL.custom_sec, berserk, 5))
		self:DelayedMessage(key, seconds, "red", customFinalMessage or format(CL.custom_end, name, berserk), icon, "Alarm")
	end
end

--- Stop a "berserk" bar, and any related messages.
-- @string barText The text the bar is using
-- @string[opt] customBoss the text that was set as a custom boss name
-- @string[opt] customFinalMessage the text that was set for the final message
function boss:StopBerserk(barText, customBoss, customFinalMessage)
	self:StopBar(barText)
	self:CancelDelayedMessage(format(CL.custom_min, barText, 1))
	self:CancelDelayedMessage(format(CL.custom_sec, barText, 30))
	self:CancelDelayedMessage(format(CL.custom_sec, barText, 10))
	self:CancelDelayedMessage(format(CL.custom_sec, barText, 5))
	self:CancelDelayedMessage(customFinalMessage or format(CL.custom_end, customBoss or self.displayName, barText))
end
