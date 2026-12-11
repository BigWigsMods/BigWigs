
--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Nymrissa Wavecaller", 2987, 2849)
if not mod then return end
mod:RegisterEnableMob(252959) -- Verify
mod:SetEncounterID(3379)
mod:SetRespawnTime(30)
mod:UseCustomTimers(true)

--------------------------------------------------------------------------------
-- Locals
--

local alluringBubbleCount = 1
local swirlingWhirlpoolsCount = 1
local abyssalRainCount = 1
local icebladeFlurryCount = 1
local chillingFrostCount = 1

local spellChoiceCount = 1

--------------------------------------------------------------------------------
-- Localization
--

-- local L = mod:SetDefaultLocale({ -- SetOption:skip-locale
-- })

--------------------------------------------------------------------------------
-- Renames
--

mod:SetRenames({
	[1276710] = {CL.adds}, -- Alluring Bubble (Adds)
	[1257717] = {1257717}, -- Alluring Bubble
	[1258668] = {1258668}, -- Swirling Whirlpools
	[1260837] = {1260837}, -- Abyssal Rain
	[1282937] = {CL.tank_hit}, -- Iceblade Flurry (Tank Hit)
	[1313393] = {1313393}, -- Chilling Frost
	-- Mythic
	[1268562] = {CL.tank_frontal}, -- Water Jet
})

--------------------------------------------------------------------------------
-- Options
--

mod:SetAuraData({
	{1313393, soundOnApplied = "warning", header = CL.important}, -- Chilling Frost
	{1282937, soundOnApplied = "alarm"}, -- Iceblade Flurry
	{1258901, soundOnApplied = "warning", difficulty = "mythic"}, -- Water Jet

	{1260843, soundOnApplied = "none", soundOnAppliedDose = "none", header = CL.general}, -- Abyssal Rain
	{1313448, soundOnApplied = "none"}, -- Frost Orb
	{1257654, soundOnApplied = "none"}, -- Lingering Frost
	{1295086, soundOnApplied = "none"}, -- Unending Tides
	{1282947, soundOnApplied = "none", note = CL.tank_debuff}, -- Iceblade Flurry (Vulnerability)
	{1260637, soundOnApplied = "none", soundOnAppliedDose = "none", difficulty = "mythic", note = CL.tank_debuff}, -- Water Jet (Vulnerability)
})

function mod:GetOptions()
	return {
		1276710, -- Alluring Bubble
		1257717, -- Alluring Bubble
		1258668, -- Swirling Whirlpools
		1260837, -- Abyssal Rain
		1282937, -- Iceblade Flurry
		1313393, -- Chilling Frost

		-- Mythic
		1268562, -- Water Jet
	}, {
		[1268562] = "mythic",
	}
end

--------------------------------------------------------------------------------
-- Initialization
--

function mod:OnEncounterStart()
	alluringBubbleCount = 1
	swirlingWhirlpoolsCount = 1
	abyssalRainCount = 1
	icebladeFlurryCount = 1
	chillingFrostCount = 1
	spellChoiceCount = 1

	self:SetTimelineHandler("Timeline")
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

function mod:Timeline(eventInfo)
	local barInfo = nil

	local duration = eventInfo.duration
	local durationRounded = self:RoundNumber(duration, 0)

	if durationRounded == 44 then
		if spellChoiceCount == 1 then
			barInfo = self:AlluringBubbleAdds(eventInfo)
		elseif spellChoiceCount == 2 then
			barInfo = self:ChillingFrost(eventInfo)
		elseif spellChoiceCount == 3 then
			barInfo = self:AbyssalRain(eventInfo)
		end
		spellChoiceCount = spellChoiceCount + 1
		if spellChoiceCount > 3 then
			spellChoiceCount = 1
		end
	elseif durationRounded == 18 then
		barInfo = self:AlluringBubble(eventInfo)
	elseif durationRounded == 8 or durationRounded == 23 or durationRounded == 33 then
		barInfo = self:AbyssalRain(eventInfo)
	elseif durationRounded == 22 or durationRounded == 27 or durationRounded == 9 then
		if self:Mythic() then
			barInfo = self:WaterJet(eventInfo)
		else
			barInfo = self:IcebladeFlurry(eventInfo)
		end
	elseif durationRounded == 25 or durationRounded == 7 then
		barInfo = self:AlluringBubbleAdds(eventInfo)
	elseif durationRounded == 107 or durationRounded == 89 then
		barInfo = self:SwirlingWhirlpools(eventInfo)
	elseif durationRounded == 35 or durationRounded == 17 then
		barInfo = self:ChillingFrost(eventInfo)
	end

	return barInfo
end

--------------------------------------------------------------------------------
-- Event Handlers
--

function mod:AlluringBubbleAdds(eventInfo) -- Adds
	local barText = CL.count:format(self:GetRename(1276710), alluringBubbleCount)
	alluringBubbleCount = alluringBubbleCount + 1
	self:ScheduleTimer(function() -- onFinished doesn't fire, timer just pauses until it expires
		self:Message(1276710, "cyan", barText)
		self:PlaySound(1276710, "info")
	end, eventInfo.duration)
	return {
		msg = barText,
		key = 1276710,
		onFinished = function()
			self:Message(1276710, "cyan", barText)
			self:PlaySound(1276710, "info")
		end
	}
end

function mod:AlluringBubble()
	local barText = CL.count:format(self:GetRename(1257717), alluringBubbleCount)
	alluringBubbleCount = alluringBubbleCount + 1
	return {
		msg = barText,
		key = 1257717,
		onFinished = function()
			self:Message(1257717, "cyan", barText)
		end
	}
end

function mod:SwirlingWhirlpools()
	local barText = CL.count:format(self:GetRename(1258668), swirlingWhirlpoolsCount)
	swirlingWhirlpoolsCount = swirlingWhirlpoolsCount + 1
	return {
		msg = barText,
		key = 1258668,
		onFinished = function()
			self:Message(1258668, "orange", barText)
			self:PlaySound(1258668, "alarm") -- dodge
		end
	}
end

function mod:AbyssalRain()
	local barText = CL.count:format(self:GetRename(1260837), abyssalRainCount)
	abyssalRainCount = abyssalRainCount + 1
	return {
		msg = barText,
		key = 1260837,
		onFinished = function()
			self:Message(1260837, "yellow", barText)
			self:PlaySound(1260837, "long")
		end
	}
end

function mod:IcebladeFlurry() -- Tank Hit
	local barText = CL.count:format(self:GetRename(1282937), icebladeFlurryCount)
	icebladeFlurryCount = icebladeFlurryCount + 1
	return {
		msg = barText,
		key = 1282937,
		onFinished = function()
			self:Message(1282937, "purple", barText)
			self:PlaySound(1282937, "alert")
		end
	}
end

function mod:WaterJet()
	local barText = CL.count:format(self:GetRename(1268562), icebladeFlurryCount)
	icebladeFlurryCount = icebladeFlurryCount + 1
	return {
		msg = barText,
		key = 1268562,
		onFinished = function()
			self:Message(1268562, "purple", barText)
			-- self:PlaySound(1268562, "alarm") -- tank hit
		end
	}
end

function mod:ChillingFrost()
	local barText = CL.count:format(self:GetRename(1313393), chillingFrostCount)
	chillingFrostCount = chillingFrostCount + 1
	return {
		msg = barText,
		key = 1313393,
		onFinished = function()
			self:Message(1313393, "yellow", barText)
			-- self:PlaySound(1313393, "alarm")
		end
	}
end
