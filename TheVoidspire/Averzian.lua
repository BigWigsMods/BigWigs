
--------------------------------------------------------------------------------
-- Module Declaration
--

local mod, CL = BigWigs:NewBoss("Imperator Averzian", 2912, 2733)
if not mod then return end
mod:RegisterEnableMob(240435) -- Imperator Averzian
mod:SetEncounterID(3176)
mod:SetRespawnTime(30)
mod:SetPrivateAuraSounds({
	{1255680, sound = "alarm"}, -- Gnashing Void
	{1275059, sound = "alert"}, -- Black Miasma
	{1249265, 1260203}, -- Umbral Collapse (Targetted)
	-- {1249309, sound = "alarm"}, -- Umbral Collapse (DoT effect), still used?
	-- {1249716, 1265398}, -- Umbral Collapse (Unknown Aura)
	1280023, -- Void Marked
	{1280075, sound = "info"}, -- Lingering Darkness (DoT effect after dispel)
	{1260981, sound = "underyou"}, -- March of the Endless
	{1265540, sound = "alarm"}, -- Blackening Wounds
	1283069, -- Weakened
})
mod:UseCustomTimers(true)

--------------------------------------------------------------------------------
-- Locals
--

local durationEventCount = {}

local shadowAdvanceCount = 1
local umbralCollapseCount = 1
local voidMarkedCount = 1
local oblivionsWrathCount = 1
local voidFallCount = 1
local darkUpheavalCount = 1

--------------------------------------------------------------------------------
-- Renames
--

mod:SetRenames({
	[1251361] = {CL.adds}, -- Shadow's Advance (Adds)
	[1262036] = {CL.beams}, -- Void Rupture (Beams)
	[1249262] = {CL.soak}, -- Umbral Collapse (Soak)
	[1280015] = {CL.marks}, -- Void Marked (Marks)
	[1260712] = {CL.dodge}, -- Oblivion's Wrath (Dodge)
	[1258883] = {CL.knockback}, -- Void Fall (Knockback)
	[1249251] = {CL.raid_damage}, -- Dark Upheaval (Raid Damage)
})

--------------------------------------------------------------------------------
-- Initialization
--
function mod:GetOptions()
	return {
		1251361, -- Shadow's Advance
		1262036, -- Void Rupture
		1249262, -- Umbral Collapse
		1280015, -- Void Marked
		1260712, -- Oblivion's Wrath
		1258883, -- Void Fall
		1249251, -- Dark Upheaval
	}
end

function mod:OnEncounterStart()
	durationEventCount = {}

	shadowAdvanceCount = 1
	umbralCollapseCount = 1
	voidMarkedCount = 1
	oblivionsWrathCount = 1
	voidFallCount = 1
	darkUpheavalCount = 1

	self:SetTimelineHandler(self:Mythic() and "TimersMythic" or "TimersOther")
end

--------------------------------------------------------------------------------
-- Timeline Event Handlers
--

function mod:TimersMythic(eventInfo)
	local durationRounded = self:RoundNumber(eventInfo.duration, 0)
	eventInfo.durationRounded = durationRounded
	local barInfo

	if durationRounded == 160 then -- Void Fall
		barInfo = self:VoidFall(eventInfo)
		-- This starts a new rotation, reset counters
		durationEventCount = {}
	elseif durationRounded == 94 or durationRounded == 14 then -- Shadow's Advance
		barInfo = self:ShadowsAdvance(eventInfo)
	elseif durationRounded == 20 then -- Void Marked
		barInfo = self:VoidMarked(eventInfo)
	elseif durationRounded == 4 or durationRounded == 48 or durationRounded == 36 then -- Dark Upheaval
		barInfo = self:DarkUpheaval(eventInfo)
	elseif durationRounded == 32 then -- Umbral Collapse
		barInfo = self:UmbralCollapse(eventInfo)
	elseif durationRounded == 60 or durationRounded == 18 then -- Oblivion's Wrath
		barInfo = self:OblivionsWrath(eventInfo)
	elseif durationRounded == 80 then -- Void Marked, Umbral Collapse, Shadow's Advance (after first stage)
		durationEventCount[durationRounded] = (durationEventCount[durationRounded] or 0) + 1
		if (voidFallCount == 2 and durationEventCount[durationRounded] == 1)
		or (voidFallCount >= 3 and durationEventCount[durationRounded] == 2) then -- Void Marked
			barInfo = self:VoidMarked(eventInfo)
		elseif (voidFallCount == 2 and durationEventCount[durationRounded] == 2)
		or (voidFallCount >= 3 and durationEventCount[durationRounded] == 3) then -- Umbral Collapse
			self:DummyUmbralEvent(eventInfo)
			return false
		elseif voidFallCount >= 3 and durationEventCount[durationRounded] == 1 then -- Shadow's Advance
			barInfo = self:ShadowsAdvance(eventInfo)
		end
	end

	if barInfo then
		barInfo.noBar = true -- Every handler starts its own bar
	end
	return barInfo
end

function mod:DummyUmbralEvent(eventInfo) -- Blizzard cancels this timer, but it does happen. We Schedule it ourselves.
	local duration = eventInfo.duration
	local fakeInfo = self:UmbralCollapse(eventInfo)
	self:ScheduleTimer(function()
		self:StopBar(fakeInfo.msg)
		if self:ShouldShowBars() and fakeInfo.onFinished then
			fakeInfo.onFinished()
		end
	end, duration)
end

function mod:TimersOther(eventInfo)
	local durationRounded = self:RoundNumber(eventInfo.duration, 0)
	eventInfo.durationRounded = durationRounded
	local barInfo

	if durationRounded == 125 then -- Void Fall
		barInfo = self:VoidFall(eventInfo)
		-- This starts a new rotation, reset counters
		durationEventCount = {}
	elseif durationRounded == 84 or durationRounded == 12 then -- Shadow's Advance
		barInfo = self:ShadowsAdvance(eventInfo)
	elseif durationRounded == 4 or durationRounded == 36 then -- Dark Upheaval
		barInfo = self:DarkUpheaval(eventInfo)
	elseif durationRounded == 20 then -- Umbral Collapse
		barInfo = self:UmbralCollapse(eventInfo)
	elseif durationRounded == 48 or durationRounded == 18 then -- Oblivion's Wrath
		barInfo = self:OblivionsWrath(eventInfo)
	elseif durationRounded == 72 then -- Umbral Collapse, Shadow's Advance (after first stage)
		durationEventCount[durationRounded] = (durationEventCount[durationRounded] or 0) + 1
		if voidFallCount == 2 then -- 2 because we already incremented the count by 1 on pull
				self:DummyUmbralEvent(eventInfo)
			return false
		else
			if durationEventCount[durationRounded] == 1 then -- Shadow's Advance
				barInfo = self:ShadowsAdvance(eventInfo)
			elseif durationEventCount[durationRounded] == 2 then -- Umbral Collapse
				self:DummyUmbralEvent(eventInfo)
				return false
			end
		end
	end

	if barInfo then
		barInfo.noBar = true -- Every handler starts its own bar
	end
	return barInfo
end

--------------------------------------------------------------------------------
-- Event Handlers
--

function mod:ShadowsAdvance(eventInfo)
	local count = shadowAdvanceCount
	-- 94 and 14 appear on pull - where 94 should be bar number 2 and 14 should be bar number 1
	-- 14 also apears every reset
	if eventInfo.durationRounded == 94 or eventInfo.durationRounded == 84 then -- two initial timers 94+14 / 84+12
		count = 2
	elseif (eventInfo.durationRounded == 14 or eventInfo.durationRounded == 12) and shadowAdvanceCount <= 2 then
		count = 1
	end
	local barText = CL.count:format(self:GetRename(1251361), count)
	if self:ShouldShowBars() then
		self:Bar(1251361, eventInfo.duration, barText, nil, eventInfo.id)
	end
	shadowAdvanceCount = shadowAdvanceCount + 1
	return {
		msg = barText,
		key = 1251361,
		onFinished = function()
			self:Bar(1262036, self:Mythic() and 38.5 or 23.5, CL.count:format(self:GetRename(1262036), count)) -- Void Rupture
			self:Message(1251361, "cyan", barText)
			self:PlaySound(1251361, "long")
		end
	}
end

function mod:UmbralCollapse(eventInfo)
	local barText = CL.count:format(self:GetRename(1249262), umbralCollapseCount)
	if self:ShouldShowBars() then
		self:Bar(1249262, eventInfo.duration, barText, nil, math.abs(eventInfo.id)) -- make any id positive to handle our own started bar
	end
	umbralCollapseCount = umbralCollapseCount + 1
	return {
		msg = barText,
		key = 1249262,
		onFinished = function()
			self:ScheduleTimer(function()
				self:Message(1249262, "orange", CL.count_amount:format(self:GetRename(1249262), 2, 2))
				self:PlaySound(1249262, "warning")
			end, 7.5)
			self:Message(1249262, "orange", CL.count_amount:format(self:GetRename(1249262), 1, 2))
			self:PlaySound(1249262, "warning")
		end
	}
end

function mod:VoidMarked(eventInfo)
	local barText = CL.count:format(self:GetRename(1280015), voidMarkedCount)
	if self:ShouldShowBars() then
		self:Bar(1280015, eventInfo.duration, barText, nil, eventInfo.id)
	end
	voidMarkedCount = voidMarkedCount + 1
	return {
		msg = barText,
		key = 1280015,
		onFinished = function()
			self:Message(1280015, "yellow", barText)
			-- Sound on PAs
		end
	}
end

function mod:OblivionsWrath(eventInfo)
	local barText = CL.count:format(self:GetRename(1260712), oblivionsWrathCount)
	if self:ShouldShowBars() then
		self:Bar(1260712, eventInfo.duration, barText, nil, eventInfo.id)
	end
	oblivionsWrathCount = oblivionsWrathCount + 1
	return {
		msg = barText,
		key = 1260712,
		onFinished = function()
			self:Message(1260712, "purple", barText)
			self:PlaySound(1260712, "alarm")
		end
	}
end

function mod:VoidFall(eventInfo)
	local barText = CL.count:format(self:GetRename(1258883), voidFallCount)
	if self:ShouldShowBars() then
		self:Bar(1258883, eventInfo.duration, barText, nil, eventInfo.id)
	end
	voidFallCount = voidFallCount + 1
	return {
		msg = barText,
		key = 1258883,
		onFinished = function()
			self:Message(1258883, "cyan", barText)
			self:PlaySound(1258883, "long")
		end
	}
end

function mod:DarkUpheaval(eventInfo)
	local barText = CL.count:format(self:GetRename(1249251), darkUpheavalCount)
	if self:ShouldShowBars() then
		self:Bar(1249251, eventInfo.duration, barText, nil, eventInfo.id)
	end
	darkUpheavalCount = darkUpheavalCount + 1
	return {
		msg = barText,
		key = 1249251,
		onFinished = function()
			self:Message(1249251, "yellow", barText)
			self:PlaySound(1249251, "alert")
		end
	}
end
