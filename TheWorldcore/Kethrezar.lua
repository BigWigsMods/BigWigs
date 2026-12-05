if not BigWigsLoader.isNext then return end

--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Keth'rezar, Oblivion's Grasp", 3051, 2903)
if not mod then return end
-- mod:RegisterEnableMob(0)
mod:SetEncounterID(3541)
mod:SetRespawnTime(30)
mod:SetStage(1)
mod:UseCustomTimers(true)

--------------------------------------------------------------------------------
-- Renames
--

-- mod:SetRenames({
-- })

--------------------------------------------------------------------------------
-- Options
--

-- mod:SetAuraData({
-- })

function mod:GetOptions()
	return {
		"stages", -- Placeholder
	}
end

--------------------------------------------------------------------------------
-- Initialization
--

function mod:OnEncounterStart()
	self:SetTimelineHandler("Timeline")

	self:Message("stages", "cyan", mod.name.." engaged!", false) -- Placeholder
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

function mod:Timeline(eventInfo)
	local barInfo = nil

	local duration = eventInfo.duration
	local durationRounded = self:RoundNumber(duration, 0)

	return barInfo
end

--------------------------------------------------------------------------------
-- Event Handlers
--
