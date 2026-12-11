
--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Fallen-King Salhadaar", 2912, 2736)
if not mod then return end
mod:RegisterEnableMob(240432) -- Fallen-King Salhadaar
mod:SetEncounterID(3179)
mod:SetRespawnTime(30)
mod:SetPrivateAuraSounds({
	{1250828, sound = "underyou"}, -- Void Exposure
	{1250991, sound = "alarm"}, -- Dark Radiation
	1245960, -- Void Infusion
	{1245592, sound = "underyou"}, -- Torturous Extract
	{1260030, sound = "underyou"}, -- Umbral Beams
	{1253024, 1268992}, -- Shattering Twilight (tank, others)
	{1251213, sound = "underyou"}, -- Twilight Spikes
	1248697, -- Despotic Command
	{1248709, sound = "alarm"}, -- Oppressive Darkness
	{1250686, sound = "none"}, -- Twisting Obscurity (Raid damage/dot)
	{1271577, sound = "alarm"}, -- Destabilizing Strikes
})
mod:UseCustomTimers(true)

--------------------------------------------------------------------------------
-- Locals
--


local nextEntropicUnraveling = 0

local voidConvergenceCount = 1
local entropicUnravelingCount = 1
local shatteringTwilightCount = 1
local fracturedProjectionCount = 1
local despoticCommandCount = 1
local twistingObscurityCount = 1

--------------------------------------------------------------------------------
-- Renames
--

mod:SetRenames({
	[1247738] = {CL.orbs}, -- Void Convergence (Orbs)
	[1246175] = {CL.full_energy}, -- Entropic Unraveling (Full Energy)
	[1250803] = {CL.spikes}, -- Shattering Twilight (Spikes)
	[1254081] = {CL.kicks}, -- Fractured Projection (Kicks)
	[1248697] = {CL.pools}, -- Despotic Command (Pools)
	[1250686] = {CL.raid_damage}, -- Twisting Obscurity (Raid Damage)
})

--------------------------------------------------------------------------------
-- Initialization
--

function mod:GetOptions()
	return {
		"berserk",
		1247738, -- Void Convergence
		1246175, -- Entropic Unraveling
		1250803, -- Shattering Twilight
		1254081, -- Fractured Projection
		1248697, -- Despotic Command
		1250686, -- Twisting Obscurity
	}
end


function mod:OnEncounterStart()
	nextEntropicUnraveling = 0

	voidConvergenceCount = 1
	entropicUnravelingCount = 1
	shatteringTwilightCount = 1
	fracturedProjectionCount = 1
	despoticCommandCount = 1
	twistingObscurityCount = 1

	self:SetTimelineHandler(self:Mythic() and "TimersMythic" or "TimersOther")
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

do
	local function isBeforeUnraveling(duration)
		local time = GetTime()
		if nextEntropicUnraveling - (time + duration) > 0 then -- it'll happen
			return true
		end
	end

	local prev = 0
	function mod:TimersMythic(eventInfo)
		local duration = eventInfo.duration
		local durationRoundedOne = self:RoundNumber(duration, 1)
		local durationRoundedZero = self:RoundNumber(duration, 0)
		eventInfo.durationRoundedOne = durationRoundedOne
		local barInfo

		-- Pull / Timer Restart Events
		if durationRoundedOne == 11 then -- Void Convergence
			barInfo = self:VoidConvergence(eventInfo)
		elseif durationRoundedOne == 15 then -- Twisting Obscurity
			barInfo = self:TwistingObscurity(eventInfo)
		elseif durationRoundedOne == 22 then -- Despotic Command
			barInfo = self:DespoticCommand(eventInfo)
		elseif durationRoundedOne == 27 then -- Fractured Projection
			barInfo = self:FracturedProjection(eventInfo)
		elseif durationRoundedOne == 44 or durationRoundedZero == 36 or durationRoundedZero == 35 or durationRoundedZero == 34 then -- Shattering Twilight
			if durationRoundedZero == 36 or durationRoundedZero == 35 or durationRoundedZero == 34 then return false end -- These ones always get instantly canceled, ignore them.
			barInfo = self:ShatteringTwilight(eventInfo)
		elseif durationRoundedOne == 100 then -- Entropic Unraveling
			local time = GetTime()
			if time - prev > 2 then -- Throttle as it triggers 2x when timers reset
				self:EntropicUnraveling(eventInfo)
				nextEntropicUnraveling = time + duration
				prev = time
			end
			return false -- skipping barInfo checks since this is a special case
		-- During Encounter Timers
		elseif durationRoundedOne == 46.5 then -- Void Convergence
			if not isBeforeUnraveling(duration) then return false end
			barInfo = self:VoidConvergence(eventInfo)
		elseif durationRoundedOne == 46 then -- Despotic Command
			if not isBeforeUnraveling(duration) then return false end
			barInfo = self:DespoticCommand(eventInfo)
		elseif durationRoundedOne == 45 then
			if not isBeforeUnraveling(duration) then return false end
			-- Twisting Obscurity -> Fractured Projection -> Shattering Twilight
			if fracturedProjectionCount > shatteringTwilightCount then
				barInfo = self:ShatteringTwilight(eventInfo)
			elseif twistingObscurityCount > fracturedProjectionCount then
				barInfo = self:FracturedProjection(eventInfo)
			else
				barInfo = self:TwistingObscurity(eventInfo)
			end
		elseif durationRoundedOne == 370 then -- Berserk
			if self:ShouldShowBars() then
				self:Berserk(370, 0)
			end
			return false -- no need to check for barInfo
		end

		if barInfo then
			barInfo.noBar = true -- Every handler starts its own bar
		end
		return barInfo
	end

	function mod:TimersOther(eventInfo)
		local duration = eventInfo.duration
		local durationRoundedOne = self:RoundNumber(duration, 1)
		local durationRoundedZero = self:RoundNumber(duration, 0)
		eventInfo.durationRoundedOne = durationRoundedOne
		local barInfo

		-- on pull / restart
		if durationRoundedOne == 11 then -- Void Convergence
			barInfo = self:VoidConvergence(eventInfo)
		elseif durationRoundedOne == 15 then -- Twisting Obscurity
			barInfo = self:TwistingObscurity(eventInfo)
		elseif durationRoundedOne == 27 then -- Despotic Command
			barInfo = self:DespoticCommand(eventInfo)
		elseif durationRoundedOne == 18 then -- Fractured Projection
			barInfo = self:FracturedProjection(eventInfo)
		elseif durationRoundedOne == 42 or durationRoundedZero == 36 or durationRoundedZero == 35 or durationRoundedZero == 34 then -- Shattering Twilight
			if durationRoundedZero == 36 or durationRoundedZero == 35 or durationRoundedZero == 34 then return false end -- These ones always get instantly canceled, ignore them.
			barInfo = self:ShatteringTwilight(eventInfo)
		elseif durationRoundedOne == 100 then -- Entropic Unraveling
			local time = GetTime()
			if time - prev > 2 then -- Throttle as it triggers 2x when timers reset
				self:EntropicUnraveling(eventInfo)
				nextEntropicUnraveling = time + duration
				prev = time
			end
			return false -- skipping barInfo checks since this is a special case

		-- repeating
		elseif durationRoundedOne == 46.5 then -- Void Convergence
			if not isBeforeUnraveling(duration) then return false end
			barInfo = self:VoidConvergence(eventInfo)
		elseif durationRoundedOne == 46 then -- Despotic Command
			if not isBeforeUnraveling(duration) then return false end
			barInfo = self:DespoticCommand(eventInfo)
		elseif durationRoundedOne == 45 then -- Twisting Obscurity -> Fractured Projection -> Shattering Twilight
			if not isBeforeUnraveling(duration) then return false end
			-- Twisting Obscurity -> Fractured Projection -> Shattering Twilight
			if fracturedProjectionCount > shatteringTwilightCount then
				barInfo = self:ShatteringTwilight(eventInfo)
			elseif twistingObscurityCount > fracturedProjectionCount then
				barInfo = self:FracturedProjection(eventInfo)
			else
				barInfo = self:TwistingObscurity(eventInfo)
			end
		elseif durationRoundedOne == 490 then
			if self:ShouldShowBars() then
				self:Berserk(490, 0)
			end
			return false -- no need to check for barInfo
		end

		if barInfo then
			barInfo.noBar = true -- Every handler starts its own bar
		end
		return barInfo
	end
end

--------------------------------------------------------------------------------
-- Event Handlers
--

function mod:VoidConvergence(eventInfo)
	local barText = CL.count:format(self:GetRename(1247738), voidConvergenceCount)
	if self:ShouldShowBars() then
		self:Bar(1247738, eventInfo.duration, barText, nil, eventInfo.id)
	end
	voidConvergenceCount = voidConvergenceCount + 1
	return {
		msg = barText,
		key = 1247738,
		onFinished = function()
			self:Message(1247738, "orange", barText)
			self:PlaySound(1247738, "alarm")
		end
	}
end

function mod:EntropicUnraveling(eventInfo)
	local barText = CL.count:format(self:GetRename(1246175), entropicUnravelingCount)
	if self:ShouldShowBars() then
		self:Bar(1246175, eventInfo.duration, barText, nil, eventInfo.id)
		-- Scheduling since these were getting started and canceled right away
		self:ScheduleTimer(function()
			self:StopBlizzMessages(2) -- since we're not on the timeline event, can vary a bit
			self:Message(1246175, "red", barText)
			self:PlaySound(1246175, "warning")
		end, eventInfo.duration)
	end
	entropicUnravelingCount = entropicUnravelingCount + 1
end

function mod:ShatteringTwilight(eventInfo)
	local barText = CL.count:format(self:GetRename(1250803), shatteringTwilightCount)
	if self:ShouldShowBars() then
		self:Bar(1250803, eventInfo.duration, barText, nil, eventInfo.id)
	end
	shatteringTwilightCount = shatteringTwilightCount + 1
	return {
		msg = barText,
		key = 1250803,
		onFinished = function()
			self:Message(1250803, "purple", barText)
			-- Sound on PAs
		end
	}
end

function mod:FracturedProjection(eventInfo)
	local barText = CL.count:format(self:GetRename(1254081), fracturedProjectionCount)
	if self:ShouldShowBars() then
		self:Bar(1254081, eventInfo.duration, barText, nil, eventInfo.id)
	end
	fracturedProjectionCount = fracturedProjectionCount + 1
	return {
		msg = barText,
		key = 1254081,
		onFinished = function()
			self:Message(1254081, "red", barText)
			self:PlaySound(1254081, "warning")
		end
	}
end

function mod:DespoticCommand(eventInfo)
	local barText = CL.count:format(self:GetRename(1248697), despoticCommandCount)
	if self:ShouldShowBars() then
		self:Bar(1248697, eventInfo.duration, barText, nil, eventInfo.id)
	end
	despoticCommandCount = despoticCommandCount + 1
	return {
		msg = barText,
		key = 1248697,
		onFinished = function()
			self:Message(1248697, "yellow", barText)
			-- Sound on PAs
		end
	}
end

function mod:TwistingObscurity(eventInfo)
	local barText = CL.count:format(self:GetRename(1250686), twistingObscurityCount)
	if self:ShouldShowBars() then
		self:Bar(1250686, eventInfo.duration, barText, nil, eventInfo.id)
	end
	twistingObscurityCount = twistingObscurityCount + 1
	return {
		msg = barText,
		key = 1250686,
		onFinished = function()
			self:Message(1250686, "yellow", barText)
			self:PlaySound(1250686, "alert")
		end
	}
end
