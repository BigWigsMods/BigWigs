if not BigWigsLoader.isNext then return end

--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Noctinaxx", 3086, 2910)
if not mod then return end
-- mod:RegisterEnableMob(0)
mod:SetEncounterID(3549)
mod:SetRespawnTime(30)
mod:UseCustomTimers(true)

--------------------------------------------------------------------------------
-- Locals
--

local activeBars = {}
local backupBars = {}

local shatterfallCount = 1
local sonicBlastCount = 1
local fallingFragmentsCount = 1
local divebombCount = 1
local echoAssaultCount = 1
local resonatingScreechCount = 1

local repeatTimerCount = 1 -- 59s timers are shared by Sonic Blast, Falling Fragments and Divebomb

--------------------------------------------------------------------------------
-- Renames
--

mod:SetRenames({
	[1294387] = {1294387}, -- Shatterfall
	[1323462] = {CL.frontal}, -- Sonic Blast
	[1323566] = {CL.debuffs}, -- Falling Fragments
	[1297079] = {CL.soak}, -- Divebomb
	[1302850] = {CL.spread}, -- Echo Assault
	[1294383] = {CL.raid_damage}, -- Resonating Screech
})

--------------------------------------------------------------------------------
-- Options
--

mod:SetAuraData({
	{1328963, soundOnApplied = "alarm", soundOnAppliedDose = "alarm", header = CL.important}, -- Discordant Ringing (Sonic Blast)
	{1323564, soundOnApplied = "alarm"}, -- Falling Fragments

	{1305849, soundOnApplied = "none", header = CL.general}, -- Resonating Screech
	{1294385, soundOnApplied = "none"}, -- Azerite Shards
	{1323836, soundOnApplied = "info", soundOnAppliedDose = "none"}, -- Azerite Surge
})

function mod:GetOptions()
	return {
		1294387, -- Shatterfall
		1323462, -- Sonic Blast
		1323566, -- Falling Fragments
		1297079, -- Divebomb
		1302850, -- Echo Assault
		1294383, -- Resonating Screech
	}
end

--------------------------------------------------------------------------------
-- Initialization
--

function mod:OnEncounterStart()
	activeBars = {}
	backupBars = {}

	shatterfallCount = 1
	sonicBlastCount = 1
	fallingFragmentsCount = 1
	divebombCount = 1
	echoAssaultCount = 1
	resonatingScreechCount = 1
	repeatTimerCount = 1

	self:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_ADDED")
	self:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_STATE_CHANGED")
	self:RegisterEvent("ENCOUNTER_TIMELINE_EVENT_REMOVED")
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

function mod:ENCOUNTER_TIMELINE_EVENT_ADDED(_, eventInfo) -- Heroic PTR
	if eventInfo.source ~= 0 or self:IsWiping() then return end
	local barInfo = nil

	local duration = eventInfo.duration
	local durationRounded = self:RoundNumber(duration, 0)

	if durationRounded == 5 then
		repeatTimerCount = 1 -- new loop
		barInfo = self:Shatterfall()
	elseif durationRounded == 20 then
		barInfo = self:SonicBlast()
	elseif durationRounded == 25 then
		barInfo = self:FallingFragments()
	elseif durationRounded == 34 then
		barInfo = self:Divebomb()
	elseif durationRounded == 51 then
		barInfo = self:EchoAssault()
	elseif durationRounded == 110 then
		barInfo = self:ResonatingScreech()
	elseif durationRounded == 59 then
		if repeatTimerCount == 1 then
			barInfo = self:SonicBlast()
		elseif repeatTimerCount == 2 then
			barInfo = self:FallingFragments()
		elseif repeatTimerCount == 3 then
			barInfo = self:Divebomb()
		end
		repeatTimerCount = repeatTimerCount + 1
	end

	if barInfo then
		activeBars[eventInfo.id] = barInfo
		if self:ShouldShowBars() then
			self:CDBar(barInfo.key, barInfo.duration or eventInfo.duration, barInfo.msg, barInfo.icon, eventInfo.id)
		end
	elseif barInfo == nil and self:ShouldShowBars() then
		self:ErrorForTimelineEvent(eventInfo)
		backupBars[eventInfo.id] = true
		self:SendMessage("BigWigs_StartBar", nil, nil, ("[B] %s"):format(eventInfo.spellName), eventInfo.duration, eventInfo.iconFileID, eventInfo.maxQueueDuration, nil, eventInfo.id, eventInfo.id)

		local state = C_EncounterTimeline.GetEventState(eventInfo.id)
		if state == 1 then -- Paused
			self:SendMessage("BigWigs_PauseBar", nil, nil, eventInfo.id)
		end
	end
end

function mod:ENCOUNTER_TIMELINE_EVENT_STATE_CHANGED(_, eventID)
	local barInfo = activeBars[eventID]
	if barInfo then
		local state = C_EncounterTimeline.GetEventState(eventID)
		if state == 2 then -- Finished
			activeBars[eventID] = nil
			self:StopBar(barInfo.msg)
			if barInfo.onFinished and self:ShouldShowBars() then
				barInfo.onFinished()
			end
		elseif state == 3 then -- Canceled
			activeBars[eventID] = nil
			self:StopBar(barInfo.msg)
			if barInfo.onCanceled and self:ShouldShowBars() then
				barInfo.onCanceled()
			end
		end
	elseif backupBars[eventID] then
		local state = C_EncounterTimeline.GetEventState(eventID)
		if state == 0 then -- Enum.EncounterTimelineEventState.Active
			self:SendMessage("BigWigs_ResumeBar", nil, nil, eventID)
		elseif state == 1 then -- Enum.EncounterTimelineEventState.Paused
			self:SendMessage("BigWigs_PauseBar", nil, nil, eventID)
		elseif state == 2 or state == 3 then -- Enum.EncounterTimelineEventState.Finished / Enum.EncounterTimelineEventState.Canceled
			self:SendMessage("BigWigs_StopBar", nil, nil, eventID)
		end
	end
end

function mod:ENCOUNTER_TIMELINE_EVENT_REMOVED(_, eventID)
	local barInfo = activeBars[eventID]
	if barInfo then
		self:StopBar(barInfo.msg)
		activeBars[eventID] = nil
	elseif backupBars[eventID] then
		backupBars[eventID] = nil
		self:SendMessage("BigWigs_StopBar", nil, nil, eventID)
	end
end

--------------------------------------------------------------------------------
-- Event Handlers
--

function mod:Shatterfall()
	local barText = CL.count:format(self:GetRename(1294387), shatterfallCount)
	shatterfallCount = shatterfallCount + 1
	return {
		msg = barText,
		key = 1294387,
		onFinished = function()
			self:Message(1294387, "orange", barText)
			self:PlaySound(1294387, "alert")
		end
	}
end

function mod:SonicBlast()
	local barText = CL.count:format(self:GetRename(1323462), sonicBlastCount)
	sonicBlastCount = sonicBlastCount + 1
	return {
		msg = barText,
		key = 1323462,
		onFinished = function()
			self:Message(1323462, "purple", barText)
			self:PlaySound(1323462, "alert")
		end
	}
end

function mod:FallingFragments()
	local barText = CL.count:format(self:GetRename(1323566), fallingFragmentsCount)
	fallingFragmentsCount = fallingFragmentsCount + 1
	return {
		msg = barText,
		key = 1323566,
		onFinished = function()
			self:Message(1323566, "yellow", barText)
			if self:Healer() then
				self:PlaySound(1323566, "info")
			end
		end
	}
end

function mod:Divebomb()
	local barText = CL.count:format(self:GetRename(1297079), divebombCount)
	divebombCount = divebombCount + 1
	return {
		msg = barText,
		key = 1297079,
		onFinished = function()
			self:Message(1297079, "orange", barText)
			self:PlaySound(1297079, "alert") -- soak
		end
	}
end

function mod:EchoAssault()
	local barText = CL.count:format(self:GetRename(1302850), echoAssaultCount)
	echoAssaultCount = echoAssaultCount + 1
	return {
		msg = barText,
		key = 1302850,
		onFinished = function()
			self:StopBlizzMessages(1) -- "Noctinaxx prepares an Echo Assault!"
			self:Message(1302850, "yellow", barText)
			self:PlaySound(1302850, "alert") -- spread
		end
	}
end

function mod:ResonatingScreech()
	local barText = CL.count:format(self:GetRename(1294383), resonatingScreechCount)
	resonatingScreechCount = resonatingScreechCount + 1
	return {
		msg = barText,
		key = 1294383,
		onFinished = function()
			self:StopBlizzMessages(1) -- "Noctinaxx prepares to unleash a Resonating Screech!"
			self:Message(1294383, "red", barText)
			self:PlaySound(1294383, "warning") -- big raid damage
		end
	}
end
