
--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Kith'ix", 3095, 2896)
if not mod then return end
mod:RegisterEnableMob(267861) -- Kith'ix
mod:SetEncounterID(3513)
mod:SetRespawnTime(30)
mod:SetStage(1)
mod:UseCustomTimers(true)
mod:SetBlockedUnitsForWipeHealthCheck({[268201] = true}) -- Mindstinger Egg

--------------------------------------------------------------------------------
-- Locals
--


local durationEventCount = {}
local trackedBars = {}

local voidswarmCount = 1
local appendageCount = 1
local devastationCount = 1
local extinguishCount = 1
local horrorsCount = 1
local darknessCount = 1
local radianceCount = 1
local graspCount = 1
local nullGateCount = 1
local negationCount = 1

--------------------------------------------------------------------------------
-- Renames
--

mod:SetRenames({
	["stages"] = {CL.stage:format(2), original = CL.stage:format(2)},
	[1301511] = {CL.adds}, -- Voidswarm
	[1303681] = {CL.tentacles}, -- Twisted Appendage
	[1304930] = {CL.tank_bomb, CL.cast:format(CL.tank_bomb), notes = {CL.generalNote, CL.castTimerNote}, original = {mod:SpellName(1304930), CL.cast:format(mod:SpellName(1304930))}}, -- Dark Devastation
	[1304424] = {1304424}, -- Extinguish
	[1304508] = {CL.orbs}, -- Light's Embrace
	[1304045] = {CL.debuffs, CL.you:format(CL.fear), notes = {CL.generalNote, CL.messageOnYouNote}, original = {mod:SpellName(1304045), CL.you:format(mod:SpellName(1304045))}}, -- Unspeakable Horrors
	[1302951] = {CL.intermission}, -- Suffocating Darkness XXX Full Energy?
	[1303169] = {CL.stage:format(1)}, -- Divine Radiance XXX Full Energy? Weakened? Boss Stunned?
	[1303406] = {CL.heal_absorbs}, -- Abyssal Grasp
	[1308873] = {1308873}, -- Null Gate
	[1318467] = {CL.tank_debuff}, -- Negation
	[1301479] = {1301479}, -- Eightfold Eclipse
})

--------------------------------------------------------------------------------
-- Options
--

mod:SetAuraData({
	{1304045, soundOnApplied = "warning", note = CL.preDebuffNote, header = CL.important}, -- Unspeakable Horrors
	{1304046, soundOnApplied = "info", note = CL.postDebuffNote:format(mod:SpellName(1304045)), mechanic = "fleeing"}, -- Overwhelming Fear
	{1303406, soundOnApplied = "warning"}, -- Abyssal Grasp
	{1304948, soundOnApplied = "alarm"}, -- Devastated (tank)
	{1308873, soundOnApplied = "warning"}, -- Null Gate
	{1318467, soundOnApplied = "warning"}, -- Negation (tank)
	{1308875, soundOnApplied = "warning", soundOnAppliedDose = "warning"}, -- Nullify
	-- Adds
	{1302319, soundOnAppliedDose = "none", header = CL.adds}, -- Digestive Juice (Bomber Beetle)
	{1304040, mechanic = "stunned"}, -- Mindsting (Mindstinger)
	{1302334}, -- Voidweave (Voidweaver)
	{1302728, soundOnAppliedDose = "none"}, -- Nightfall (Voidweaver)
	-- General
	{1304526, soundOnApplied = "info", header = CL.general}, -- Light's Embrace
	{1303165}, -- Suffocating Darkness
	{1303257, soundOnApplied = "alarm"}, -- Suffocation
	{1308674}, -- Eclipse Fragment
	{1308675}, -- Lost Refulgence
	{1301110, mechanic = "stunned"}, -- Stygian Howl (Phase 2)
	{1305428, soundOnApplied = "info"}, -- Luminous Grace
})

function mod:GetOptions()
	return {
		"stages",

		-- Stage One: Darkness' Domain
		1301511, -- Voidswarm
		1304424, -- Extinguish
		{1304508, "EMPHASIZE"}, -- Light's Embrace
		{1304045, "ME_ONLY_EMPHASIZE"}, -- Unspeakable Horrors
		1303681, -- Twisted Appendage
		{1304930, "CASTBAR"}, -- Dark Devastation

		-- Intermission: Suffocating Darkness
		1302951, -- Suffocating Darkness
		1303406, -- Abyssal Grasp
		1303169, -- Divine Radiance

		-- Stage Two: Last Light
		1308873, -- Null Gate
		1318467, -- Negation
		1301479, -- Eightfold Eclipse
	}, {
		[1301511] = -36392, -- Stage 1
		[1302951] = ("%s: %s"):format(CL.intermission, mod:SpellName(1302951)), -- Intermission
		[1308873] = -36394, -- Stage 2
	}
end

--------------------------------------------------------------------------------
-- Initialization
--

function mod:OnEncounterStart()
	self:SetStage(1)
	durationEventCount = {}
	trackedBars = {}

	voidswarmCount = 1
	appendageCount = 1
	devastationCount = 1
	extinguishCount = 1
	horrorsCount = 1
	darknessCount = 1
	radianceCount = 1
	graspCount = 1
	nullGateCount = 1
	negationCount = 1

	self:SetTimelineHandler(self:Mythic() and "MythicTimeline" or self:Heroic() and "HeroicTimeline" or "EasyTimeline")
end

-- function mod:ResetCounts()
-- 	voidswarmCount = 1
-- 	appendageCount = 1
-- 	devastationCount = 1
-- 	extinguishCount = 1
-- 	horrorsCount = 1
-- 	graspCount = 1
-- end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

-- Some events are Finished and removed immediately and we need to be able to cancel them on
-- phase change. The prototype starts their bar, but they are ended by the module itself.
local function trackBar(barInfo)
	barInfo.ignoreState = true
	barInfo.noStopBar = true -- Keep the bar running when the event is removed
	trackedBars[#trackedBars + 1] = barInfo
	return barInfo
end

function mod:MythicTimeline(eventInfo)
	local barInfo = nil

	local stage = self:GetStage()
	local duration = eventInfo.duration
	local rounded = self:RoundNumber(duration, 0)

	if stage == 1 and rounded == 1 then -- Null Gate = Stage 2
		self:StageTwoStart(true)
		stage = 2
	end

	if stage == 1 then
		if rounded == 5 then
			barInfo = self:Voidswarm(duration)
		elseif rounded == 12 or rounded == 15 or rounded == 16 or rounded == 18 then
			barInfo = self:TwistedAppendage()
		elseif rounded == 19 or rounded == 20 or rounded == 23 or rounded == 66 then
			barInfo = self:DarkDevastation()
		elseif rounded == 42 or rounded == 67 then
			barInfo = self:Extinguish(duration)
		elseif rounded == 37 then
			barInfo = self:UnspeakableHorrors()
		elseif rounded == 47 then
			barInfo = trackBar(self:UnspeakableHorrors())
		elseif rounded == 52 then
			barInfo = self:SuffocatingDarkness()
		elseif rounded == 40 then
			barInfo = self:DivineRadiance()
		elseif rounded == 27 or rounded == 82 then
			barInfo = trackBar(self:AbyssalGrasp())
		elseif rounded == 29 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on pull
				barInfo = self:Extinguish(duration)
			else
				barInfo = self:TwistedAppendage()
			end
		elseif rounded == 62 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on pull
				barInfo = self:AbyssalGrasp()
			else
				barInfo = trackBar(self:UnspeakableHorrors())
			end
		elseif rounded == 109 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count % 2 == 1 then
				barInfo = self:Voidswarm(duration)
			else
				barInfo = self:SuffocatingDarkness()
			end
		end

	elseif stage == 2 then
		if rounded == 1 then
			barInfo = self:NullGate()
		elseif rounded == 16 then
			barInfo = self:Negation()
		elseif rounded == 10 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on stage start
				barInfo = self:Negation()
			else
			barInfo = trackBar(self:NullGate())
			end
		elseif rounded == 61 then
			barInfo = self:EightfoldEclipse()
		end
	end

	return self:HandleBar(barInfo, eventInfo)
end

function mod:HeroicTimeline(eventInfo)
	local barInfo = nil

	local stage = self:GetStage()
	local duration = eventInfo.duration
	local rounded = self:RoundNumber(duration, 0)

	if stage == 1 and rounded == 3 then -- Null Gate = Stage 2
		self:StageTwoStart(true)
		stage = 2
	end

	if stage == 1 then
		if rounded == 5 then
			barInfo = self:Voidswarm(duration)
		elseif rounded == 12 or rounded == 15 or rounded == 18 or rounded == 32 then
			barInfo = self:TwistedAppendage()
		elseif rounded == 20 or rounded == 22 or rounded == 69 then
			barInfo = self:DarkDevastation()
		elseif rounded == 57 then
			barInfo = self:Extinguish(duration)
		elseif rounded == 37 then
			barInfo = self:UnspeakableHorrors()
		elseif rounded == 33 or rounded == 76 then
			barInfo = trackBar(self:UnspeakableHorrors())
		elseif rounded == 40 then
			barInfo = self:DivineRadiance()
		elseif rounded == 62 then
			barInfo = self:AbyssalGrasp()
		elseif rounded == 27 or rounded == 82 then
			barInfo = trackBar(self:AbyssalGrasp())
		elseif rounded == 29 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on pull
				barInfo = self:Extinguish(duration)
			else
				barInfo = self:TwistedAppendage()
			end
		elseif rounded == 52 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on pull
				barInfo = self:SuffocatingDarkness()
			else
				barInfo = self:Extinguish(duration)
			end
		elseif rounded == 109 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count % 2 == 1 then
				barInfo = self:Voidswarm(duration)
			else
				barInfo = self:SuffocatingDarkness()
			end
		end

	elseif stage == 2 then
		if rounded == 3 then
			barInfo = self:NullGate()
		elseif rounded == 15 then
			barInfo = self:Negation()
		elseif rounded == 10 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on stage start
				barInfo = self:Negation()
			else
				barInfo = trackBar(self:NullGate())
			end
		elseif rounded == 61 then
			barInfo = self:EightfoldEclipse()
		end
	end

	return self:HandleBar(barInfo, eventInfo)
end

-- Normal, LFR and Story share stage 1, Story just doesn't have Abyssal Grasp or Unspeakable Horrors
-- XXX Normal is unconfirmed, assumed to be LFR with Heroic's Negation in stage 2
function mod:EasyTimeline(eventInfo)
	local barInfo = nil

	local stage = self:GetStage()
	local duration = eventInfo.duration
	local rounded = self:RoundNumber(duration, 0)

	if stage == 1 and (rounded == 3 or rounded == 121) then -- Null Gate (Normal/LFR) / Eightfold Eclipse (Story) = Stage 2
		self:StageTwoStart(true)
		stage = 2
	end

	if stage == 1 then
		if rounded == 5 then
			barInfo = self:Voidswarm(duration)
		elseif rounded == 15 or rounded == 21 or rounded == 34 then
			barInfo = self:TwistedAppendage()
		elseif rounded == 20 or rounded == 22 or rounded == 77 then
			barInfo = self:DarkDevastation()
		elseif rounded == 31 or rounded == 62 then
			barInfo = self:Extinguish(duration)
		elseif rounded == 40 then
			barInfo = self:UnspeakableHorrors()
		elseif rounded == 37 or rounded == 82 then
			barInfo = trackBar(self:UnspeakableHorrors())
		elseif rounded == 67 then
			barInfo = self:AbyssalGrasp()
		elseif rounded == 30 or rounded == 89 then
			barInfo = trackBar(self:AbyssalGrasp())
		elseif rounded == 45 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on pull
				barInfo = self:DarkDevastation()
			else
				barInfo = self:DivineRadiance()
			end
		elseif rounded == 57 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 then -- on pull
				barInfo = self:SuffocatingDarkness()
			else
				barInfo = self:Extinguish(duration)
			end
		elseif rounded == 119 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count % 2 == 1 then
				barInfo = self:Voidswarm(duration)
			else
				barInfo = self:SuffocatingDarkness()
			end
		end

	elseif stage == 2 then
		if rounded == 3 then
			barInfo = self:NullGate()
		elseif rounded == 15 then -- Normal
			barInfo = self:Negation()
		elseif rounded == 10 then
			durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
			local count = durationEventCount[rounded]
			if count == 1 and self:Normal() then -- on stage start, LFR has no Negation
				barInfo = self:Negation()
			else
				barInfo = trackBar(self:NullGate())
			end
		elseif rounded == 61 or rounded == 121 then
			barInfo = self:EightfoldEclipse()
		end
	end

	return self:HandleBar(barInfo, eventInfo)
end

-- Tracked bars finish when their duration runs out instead of on the event state
function mod:HandleBar(barInfo, eventInfo)
	if barInfo and barInfo.noStopBar then
		local duration = barInfo.duration or eventInfo.duration
		barInfo.stopTimer = self:ScheduleTimer("EndTrackedBar", type(duration) == "table" and duration[1] or duration, barInfo, true)
	end
	return barInfo
end

function mod:EndTrackedBar(barInfo, isFinished)
	if barInfo.ended then return end
	barInfo.ended = true
	if barInfo.stopTimer then
		self:CancelTimer(barInfo.stopTimer)
		barInfo.stopTimer = nil
	end
	self:StopBar(barInfo.msg)
	if isFinished and barInfo.onFinished and self:ShouldShowBars() and not self:IsWiping() then
		barInfo:onFinished()
	end
end

function mod:StopTrackedBars()
	for i = #trackedBars, 1, -1 do
		self:EndTrackedBar(trackedBars[i])
		trackedBars[i] = nil
	end
end

function mod:OnTimelineStateChanged(_, state)
	-- everything is canceled when stage 1 ends, but the queued bars aren't tied to their events anymore
	if state == 3 and self:GetStage() == 1 and next(trackedBars) then -- Canceled
		self:StopTrackedBars()
		-- self:StageTwoStart() -- XXX if this is reliable, we can start the p2 bars early
	end
end

--------------------------------------------------------------------------------
-- Event Handlers
--

function mod:StageTwoStart(isTimelineEvent)
	self:StopTrackedBars()
	self:SetStage(2)
	durationEventCount = {}

	if self:ShouldShowBars() then
		self:Message("stages", "cyan", self:GetRename("stages"), false) -- Stage 2
		self:PlaySound("stages", "long")

		-- if not isTimelineEvent then
		-- 	local offset = 8 -- 8s from _ADDED
		-- 	self:Bar(1308873, 1 + offset, CL.count:format(self:GetRename(1308873), 1)) -- Null Gate
		-- 	self:Bar(1318467, 10 + offset, CL.count:format(self:GetRename(1318467), 1)) -- Negation
		-- end
	end
end

-- Stage One

function mod:Voidswarm(duration)
	local barText = CL.count:format(self:GetRename(1301511), voidswarmCount)
	voidswarmCount = voidswarmCount + 1
	return {
		msg = barText,
		key = 1301511,
		timer = self:ShouldShowBars() and self:ScheduleTimer(function() self:StopBlizzMessages(1) end, duration - 0.5), -- block +/- 0.5s around the event, can fire before sometimes but is usually ~0.2 after
		onFinished = function()
			self:Message(1301511, "cyan", CL.incoming:format(barText))
			self:PlaySound(1301511, "info")
		end,
		onCanceled = function(this)
			if this.timer then
				self:CancelTimer(this.timer)
			end
		end,
	}
end

function mod:TwistedAppendage()
	local barText = CL.count:format(self:GetRename(1303681), appendageCount)
	appendageCount = appendageCount + 1
	return {
		msg = barText,
		key = 1303681,
		onFinished = function()
			self:Message(1303681, "yellow", barText)
			self:PlaySound(1303681, "alarm")
		end,
	}
end

function mod:DarkDevastation()
	local barText = CL.count:format(self:GetRename(1304930), devastationCount)
	devastationCount = devastationCount + 1
	local offset = not self:Tank() and 4 or nil -- show timer to the damage for non-tanks
	local function onCast()
		self:Message(1304930, "purple", CL.casting:format(barText))
		self:PlaySound(1304930, "alert")
		if self:Tank() then
			self:CastBar(1304930, 4, 2)
		end
	end
	return {
		msg = barText,
		key = 1304930,
		offset = offset,
		onOffset = offset and onCast, -- With an offset the bar runs past the cast
		onFinished = not offset and onCast or nil,
	}
end

function mod:Extinguish(duration)
	local count = extinguishCount
	local barText = CL.count:format(self:GetRename(1304424), count)
	extinguishCount = extinguishCount + 1

	local orbTimer
	if self:ShouldShowBars() then
		self:Bar(1304508, duration + 2, CL.count:format(self:GetRename(1304508), count)) -- Light's Embrace
		orbTimer = self:ScheduleTimer(function()
			self:Message(1304508, "green", CL.count:format(self:GetRename(1304508), count))
			self:PlaySound(1304508, "warning")
		end, duration + 2)
	end

	return {
		msg = barText,
		key = 1304424,
		offset = self:Mythic() and 7 or 8, -- show timer to the damage
		count = count,
		orbMessageTimer = orbTimer,
		onOffset = function() -- The cast, the bar runs on to the damage
			self:StopBlizzMessages(1)
			self:Message(1304424, "red", CL.casting:format(barText))
			self:PlaySound(1304424, "alarm")
		end,
		onCanceled = function(this)
			if this.orbMessageTimer then
				self:CancelTimer(this.orbMessageTimer)
				this.orbMessageTimer = nil
			end
			self:StopBar(CL.count:format(self:GetRename(1304508), this.count)) -- Light's Embrace
		end,
	}
end

function mod:UnspeakableHorrors()
	local barText = CL.count:format(self:GetRename(1304045), horrorsCount)
	horrorsCount = horrorsCount + 1
	return {
		msg = barText,
		key = 1304045,
		onFinished = function()
			local timer = self:ScheduleTimer(function()
				self:Message(1304045, "orange", barText)
				if self:Healer() then
					self:PlaySound(1304045, "alert")
				end
			end, 0.45)
			self:PersonalMessageFromBlizzMessage(1304045, 0.4, false, self:GetRename(1304045, 2), nil, true, function() self:CancelTimer(timer) end)
			--self:PlaySound(1304045, "warning") -- Aura sound
		end,
	}
end

function mod:SuffocatingDarkness()
	local barText = CL.count:format(self:GetRename(1302951), darknessCount)
	darknessCount = darknessCount + 1
	return {
		msg = barText,
		key = 1302951,
		onFinished = function()
			self:StopBlizzMessages(1)
			self:Message(1302951, "cyan", barText)
			self:PlaySound(1302951, "long")
		end,
	}
end

function mod:AbyssalGrasp()
	local barText = CL.count:format(self:GetRename(1303406), graspCount)
	graspCount = graspCount + 1
	return {
		msg = barText,
		key = 1303406,
		onFinished = function()
			-- self:PersonalMessageFromBlizzMessage
			self:Message(1303406, "yellow", barText)
			if self:Healer() then
				self:PlaySound(1303406, "alert")
			end
		end,
	}
end

function mod:DivineRadiance()
	local barText = CL.count:format(self:GetRename(1303169), radianceCount)
	radianceCount = radianceCount + 1
	return {
		msg = barText,
		key = 1303169,
		offset = 4, -- timer to when boss is stunned
		-- onOffset = function()
		-- 	mod:ResetCounts()
		-- end,
		onFinished = function()
			self:Message(1303169, "cyan", barText)
			self:PlaySound(1303169, "long")
		end,
	}
end

-- Stage Two

function mod:NullGate()
	local barText = CL.count:format(self:GetRename(1308873), nullGateCount)
	nullGateCount = nullGateCount + 1
	return {
		msg = barText,
		key = 1308873,
		onFinished = function()
			self:Message(1308873, "yellow", barText)
			self:PlaySound(1308873, "alarm")
		end,
	}
end

function mod:Negation()
	local barText = CL.count:format(self:GetRename(1318467), negationCount)
	negationCount = negationCount + 1
	return {
		msg = barText,
		key = 1318467,
		onFinished = function()
			self:Message(1318467, "purple", barText)
			self:PlaySound(1318467, "alert")
		end,
	}
end

function mod:EightfoldEclipse()
	local barText = self:GetRename(1301479)
	return {
		msg = barText,
		key = 1301479,
		onFinished = function()
			self:Message(1301479, "red", barText)
			self:PlaySound(1301479, "long")
		end,
	}
end
