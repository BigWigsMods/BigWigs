
--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Sszorak", 3004, 2871)
if not mod then return end
mod:RegisterEnableMob(257347)
mod:SetEncounterID(3420)
mod:SetRespawnTime(30)
mod:UseCustomTimers(true)

--------------------------------------------------------------------------------
-- Locals
--


local durationEventCount = {}

local maelstromCount = 1
local predatorCount = 1
local surgeCount = 1
local crosswindsCount = 1

--------------------------------------------------------------------------------
-- Localization
--

--local L = mod:SetDefaultLocale({
--})

--------------------------------------------------------------------------------
-- Renames
--

mod:SetRenames({
	[1285732] = {1285732}, -- Howling Maelstrom
	[1296898] = {26662, CL.custom_end:format(mod.displayName, mod:SpellName(26662)), notes = {CL.timerNote, CL.messageNote}}, -- Unbound Ferocity
	[1277025] = {CL.tank_combo}, -- Apex Predator
	[1305959] = { -- Venomous Surge
		CL.bombs, CL.you:format(CL.bomb),
		notes = {CL.generalNote, CL.messageOnYouNote},
		original = {1305959, CL.you:format(mod:SpellName(1305959))}
	},
	[1285425] = { -- Raging Crosswinds
		CL.winds, CL.you:format(CL.winds),
		notes = {CL.generalNote, CL.messageOnYouNote},
		original = {1285425, CL.you:format(mod:SpellName(1285425))}
	},
})

--------------------------------------------------------------------------------
-- Options
--

mod:SetAuraData({
	{1305963, soundOnApplied = "warning", header = CL.important}, -- Venomous Surge
	{1285419, 1285425, 1285453, 1297096, 1297111, soundOnApplied = "alert"}, -- Raging Crosswinds
	{1305621, soundOnApplied = "warning", difficulty = "mythic"}, -- Serpent's Fury,
	{1297707, soundOnApplied = "warning", note = CL.left, difficulty = "mythic"}, -- Virulence (Left)
	{1299899, soundOnApplied = "warning", note = CL.right, difficulty = "mythic"}, -- Virulence (Right)

	{1277105, soundOnApplied = "none", soundOnAppliedDose = "none", note = CL.debuffHitByCastNote:format(mod:SpellName(1277002)), header = mod:SpellName(1277105)}, -- Ravage
	{1277051, soundOnApplied = "none", note = CL.debuffHitByCastNote:format(mod:SpellName(1277027))}, -- Mutilated Gash
	{1287083, soundOnApplied = "alarm", soundOnAppliedDose = "none", dispel = "poison", mechanic = "snared", note = CL.debuffFailureMoveFromCastNote:format(mod:SpellName(1287083))}, -- Tempest

	{1282873, soundOnApplied = "none", note = CL.tank_debuff, header = CL.general}, -- Corroding Venom
	{1287205, soundOnApplied = "none", note = CL.debuffAddsCast:format(mod:SpellName(1287008))}, -- Viscous Cyst
	{1296667, soundOnApplied = "underyou"}, -- Caustic Residue
})

function mod:GetOptions()
	return {
		1285732, -- Howling Maelstrom
		1277025, -- Apex Predator
		1305959, -- Venomous Surge
		1285425, -- Raging Crosswinds
		-- Mythic
		1296898, -- Unbound Ferocity
	}, {
		[1296898] = "mythic",
	}
end

--------------------------------------------------------------------------------
-- Initialization
--

function mod:OnEncounterStart()
	durationEventCount = {}

	maelstromCount = 1
	predatorCount = 1
	surgeCount = 1
	crosswindsCount = 1

	self:SetTimelineHandler("Timeline")
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

function mod:Timeline(eventInfo)
	local barInfo = nil

	-- local stage = self:GetStage()
	local duration = eventInfo.duration
	local rounded = self:RoundNumber(duration, 0)

	if self:Mythic() and rounded == 46 then
		rounded = 47 -- XXX short Venomous Surge? don't mess up the repeating logic
	end

	-- mythic / heroic / normal
	if rounded == 100 or rounded == 111 or rounded == 125 then
		barInfo = self:HowlingMaelstrom()
	elseif rounded == 5 or rounded == 6 then
		barInfo = self:ApexPredator()
	elseif rounded == 29 or rounded == 32 or rounded == 36 then
		barInfo = self:VenomousSurge()
	elseif rounded == 39 or rounded == 43 or rounded == 49 then
		barInfo = self:RagingCrosswinds()
	elseif rounded == 47 or rounded == 52 or rounded == 59 then
		durationEventCount[rounded] = (durationEventCount[rounded] or 0) + 1
		local count = durationEventCount[rounded]
		if count % 3 == 1 then
			barInfo = self:ApexPredator()
		elseif count % 3 == 2 then
			barInfo = self:VenomousSurge()
		else -- if count % 3 == 0 then
			-- this gets finished when the debuffs go out for the previous cast x.x
			barInfo = self:RagingCrosswinds()
			barInfo.ignoreState = true
			barInfo.noStopBar = true -- Keep the bar running when the event is removed, the timer below ends it
			self:ScheduleTimer(function()
				self:StopBar(barInfo.msg)
				barInfo:onFinished()
			end, duration)
		end
	end

	return barInfo
end

--------------------------------------------------------------------------------
-- Event Handlers
--

function mod:UnboundFerocityMessage()
	self:Message(1296898, "red", self:GetRename(1296898, 2)) -- Unbound Ferocity
	self:PlaySound(1296898, "alarm")
end

function mod:HowlingMaelstrom()
	local barText = CL.count:format(self:GetRename(1285732), maelstromCount)
	maelstromCount = maelstromCount + 1
	return {
		msg = barText,
		key = 1285732,
		onFinished = function()
			self:Message(1285732, "red", barText)
			self:PlaySound(1285732, "long")
		end,
		onCanceled = function() -- XXX gets canceled instead of finished
			self:Message(1285732, "red", barText)
			self:PlaySound(1285732, "long")
		end,
	}
end

function mod:ApexPredator()
	local barText = CL.count:format(self:GetRename(1277025), predatorCount)
	predatorCount = predatorCount + 1
	return {
		msg = barText,
		key = 1277025,
		onFinished = function()
			self:Message(1277025, "purple", barText)
			self:PlaySound(1277025, "alert")
		end,
	}
end

function mod:VenomousSurge()
	local barText = CL.count:format(self:GetRename(1305959), surgeCount)
	surgeCount = surgeCount + 1
	return {
		msg = barText,
		key = 1305959,
		onFinished = function()
			-- 2 Viscous Cyst targets over the duration of the channel
			-- Unbound Ferocity (100 energy mythic enrage) can trigger during casts and channels, both of these are severity 2 :\
			self:Message(1305959, "yellow", barText)
			self:PlaySound(1305959, "alarm")
		end,
	}
end

function mod:RagingCrosswinds()
	local barText = CL.count:format(self:GetRename(1285425), crosswindsCount)
	crosswindsCount = crosswindsCount + 1
	return {
		msg = barText,
		key = 1285425,
		onFinished = function()
			self:PersonalMessageFromBlizzMessage(1285425, 1.5, false, self:GetRename(1285425, 2))

			self:Message(1285425, "orange", barText)
			-- self:PlaySound(1285425, "alert")
		end,
	}
end
