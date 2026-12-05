
--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Rotmire", 1592, 2711)
if not mod then return end
mod:RegisterEnableMob(238693)
mod:SetEncounterID(3159)
mod:SetRespawnTime(30)
mod:UseCustomTimers(true)

--------------------------------------------------------------------------------
-- Locals
--

local countForDuration = {}
local tankList = {}

local fungalBloomCount = 1
local awakenFungiCount = 1
local burstingPustulesCount = 1
local putridFistCount = 1
local festeringVinesCount = 1

--------------------------------------------------------------------------------
-- Localization
--

local L = mod:SetDefaultLocale({ -- SetOption:skip-locale
	custom_select_tank_counter_reset = CL.counter_reset_name:format(mod:SpellName(1221781)),
	custom_select_tank_counter_reset_desc = CL.counter_reset_desc,
	custom_select_tank_counter_reset_icon = 1221781,
	custom_select_tank_counter_reset_value1 = CL.reset_casts:format(2),
	custom_select_tank_counter_reset_value2 = CL.reset_casts:format(3),
	custom_select_tank_counter_reset_value3 = CL.reset_never,
})

--------------------------------------------------------------------------------
-- Renames
--

mod:SetRenames({
	[1221622] = {CL.adds}, -- Awaken Fungi (Adds)
	[1221637] = {CL.full_energy}, -- Fungal Bloom (Full Energy)
	[1222088] = {CL.debuffs, CL.you:format(CL.vines), notes = {CL.generalNote, CL.messageOnYouNote}, original = {1222088, CL.you:format(mod:SpellName(1222088))}}, -- Festering Vines (Debuffs)
	[1221787] = {CL.raid_damage}, -- Bursting Pustules (Raid Damage)
	[1221781] = { -- Putrid Fist (Tank Hit)
		CL.tank_hit, CL.you:format(CL.tank_hit), CL.tank_hit,
		notes = {CL.generalNote, CL.messageOnYouNote, CL.messageTauntNowNote},
		original = {1221781, CL.you:format(mod:SpellName(1221781)), 1221781}
	},
})

--------------------------------------------------------------------------------
-- Options
--

mod:SetPrivateAuraSounds({
	{1221639, sound = "warning", note = CL.fixate}, -- Shroomling fixate
	{1299508, sound = "warning", note = CL.fixate}, -- Fungling fixate
	{1222088, sound = "warning", note = CL.vines}, -- Festering Vines
	{1221714, sound = "none"}, -- Poison Burst
	{1221787, sound = "none"}, -- Bursting Pustules
	{1222495, sound = "none", mythic = "true"}, -- Bursting Doom Shroom
})

function mod:GetOptions()
	return {
		1221622, -- Awaken Fungi
		1221637, -- Fungal Bloom
		{1222088, "ME_ONLY_EMPHASIZE"}, -- Festering Vines
		1221787, -- Bursting Pustules
		{1221781, "TANK"}, -- Putrid Fist
		"custom_select_tank_counter_reset",
		"berserk",
	}
end

--------------------------------------------------------------------------------
-- Initialization
--

function mod:OnEncounterStart()
	countForDuration = {}

	fungalBloomCount = 1
	awakenFungiCount = 1
	burstingPustulesCount = 1
	putridFistCount = 1
	festeringVinesCount = 1

	self:RegisterEvent("GROUP_ROSTER_UPDATE")
	self:GROUP_ROSTER_UPDATE()

	self:Berserk(528, true)

	self:SetTimelineHandler("Timeline")
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

function mod:Timeline(eventInfo)
	local durationRounded = self:RoundNumber(eventInfo.duration, 0)

	if durationRounded == 8 or durationRounded == 21 then -- Bursting Pustules
		return self:BurstingPustules()
	elseif durationRounded == 13 then
		countForDuration[durationRounded] = (countForDuration[durationRounded] or 0) + 1
		if countForDuration[durationRounded] % 2 == 1 then -- Awaken Fungi -> Putred Fist
			return self:AwakenFungi()
		end
		return self:PutridFist()
	elseif durationRounded == 24 or durationRounded == 12 then -- Putrid Fist
		return self:PutridFist()
	elseif durationRounded == 41 then -- Festering Vines
		return self:FesteringVines()
	elseif durationRounded == 114 then -- Fungal Bloom
		return self:FungalBloom()
	elseif durationRounded == 49 then
		countForDuration[durationRounded] = (countForDuration[durationRounded] or 0) + 1
		if countForDuration[durationRounded] % 3 == 1 then -- Awaken Fungi -> Bursting Pustules -> Festering Vines
			return self:AwakenFungi()
		elseif countForDuration[durationRounded] % 3 == 2 then
			return self:BurstingPustules()
		end
		return self:FesteringVines()
	end
end

--------------------------------------------------------------------------------
-- Event Handlers
--

function mod:GROUP_ROSTER_UPDATE() -- Compensate for quitters (LFR)
	tankList = {}
	for unit in self:IterateGroup() do
		local name = self:UnitName(unit)
		if self:Tank(name, unit) then
			tankList[#tankList+1] = unit
		end
	end
end

function mod:AwakenFungi() -- Adds
	local barText = CL.count:format(self:GetRename(1221622), awakenFungiCount)
	awakenFungiCount = awakenFungiCount + 1
	return {
		msg = barText,
		key = 1221622,
		onFinished = function()
			self:Message(1221622, "cyan", barText)
			self:StopBlizzMessages(1)
			self:PlaySound(1221622, "info")
		end
	}
end

function mod:FungalBloom() -- Full Energy
	local barText = CL.count:format(self:GetRename(1221637), fungalBloomCount)
	fungalBloomCount = fungalBloomCount + 1
	return {
		msg = barText,
		key = 1221637,
		onFinished = function()
			self:Message(1221637, "red", barText)
			self:StopBlizzMessages(1)
			self:PlaySound(1221637, "long")
		end
	}
end

function mod:FesteringVines() -- Debuffs
	local barText = CL.count:format(self:GetRename(1222088), festeringVinesCount)
	festeringVinesCount = festeringVinesCount + 1
	return {
		msg = barText,
		key = 1222088,
		onFinished = function()
			-- XXX would be better to finish on cast end when the debuffs go out :\
			self:Message(1222088, "yellow", barText)
			self:PersonalMessageFromBlizzMessage(1222088, 2.5, false, self:GetRename(1222088, 2)) -- 2s cast + 0.5s leeway
			--self:PlaySound(1222088, "warning") -- PA sound
		end
	}
end

function mod:BurstingPustules() -- Raid Damage
	local barText = CL.count:format(self:GetRename(1221787), burstingPustulesCount)
	burstingPustulesCount = burstingPustulesCount + 1
	return {
		msg = barText,
		key = 1221787,
		onFinished = function()
			self:Message(1221787, "orange", barText)
			self:PlaySound(1221787, "alarm")
		end
	}
end

function mod:PutridFist() -- Tank Hit
	local barText = CL.count:format(self:GetRename(1221781), putridFistCount)
	putridFistCount = putridFistCount + 1
	if putridFistCount == 3 and self:GetOption("custom_select_tank_counter_reset") == 1 then putridFistCount = 1 end -- 1, 2, 1, 2...
	if putridFistCount == 4 and self:GetOption("custom_select_tank_counter_reset") == 2 then putridFistCount = 1 end -- 1, 2, 3, 1, 2, 3...
	return {
		msg = barText,
		key = 1221781,
		onFinished = function()
			for i = 1, #tankList do
				local unit = tankList[i]
				if self:ThreatTarget(unit, "boss1") then
					local name = self:UnitName(unit)
					if UnitIsUnit("player", unit) then
						self:PersonalMessage(1221781, false, self:GetRename(1221781, 2))
						self:PlaySound(1221781, "alert", nil, name) -- Use CD
					else
						if self:Tank() then
							self:TargetMessage(1221781, "purple", name, self:GetRename(1221781, 3))
							self:PlaySound(1221781, "warning", nil, name) -- Taunt now
						else
							self:TargetMessage(1221781, "purple", name, barText)
						end
					end
					return
				elseif i == #tankList then
					self:Message(1221781, "purple", barText)
					self:PlaySound(1221781, "alert")
				end
			end
		end
	}
end
