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
	shatterfallCount = 1
	sonicBlastCount = 1
	fallingFragmentsCount = 1
	divebombCount = 1
	echoAssaultCount = 1
	resonatingScreechCount = 1
	repeatTimerCount = 1

	self:SetTimelineHandler("Timeline")
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

function mod:Timeline(eventInfo) -- Heroic PTR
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

	return barInfo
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
