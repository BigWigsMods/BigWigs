local L, BigWigsLoader, BigWigsAPI
do
	local _, tbl = ...
	BigWigsAPI = tbl.API
	L = BigWigsAPI:GetLocale("BigWigs")
	BigWigsLoader = tbl.loaderPublic
end

--------------------------------------------------------------------------------
-- Locals
--

local LibSharedMedia = LibStub("LibSharedMedia-3.0")
local PROPOSAL_DURATION = 40
local SOUND_CHANNEL_CVARS = {
	SFX = "Sound_EnableSFX",
	Music = "Sound_EnableMusic",
	Ambience = "Sound_EnableAmbience",
	Dialog = "Sound_EnableDialog",
}
local db
local ProfileUtils = {
	MinimumWidth = 80,
	MaximumWidth = 550,
	MinimumHeight = 10,
	MaximumHeight = 100,
	MinimumFontSize = 10,
}

--------------------------------------------------------------------------------
-- Saved Settings
--

do
	local fontName = "Noto Sans Medium"
	do
		local locale = GetLocale()
		if locale == "koKR" or locale == "zhCN" or locale == "zhTW" then
			fontName = LibSharedMedia:GetDefault("font")
		end
	end

	local defaults = {
		soundChannel = "Master",
		sound = "BigWigs: Ready Check",

		-- Bar
		width = 280,
		height = 18,
		texture = "Blizzard Raid Bar",
		fill = false,
		barColor = {0.25, 0.33, 0.68, 1},
		borderName = "Solid",
		borderColor = {0, 0, 0, 1},
		borderSize = 1,
		borderOffset = 0,
		backgroundName = "Solid",
		backgroundColor = {0, 0, 0, 0.7},
		backgroundEmptyOnly = false,

		-- Text
		time = true,
		fontName = fontName,
		fontSize = 12,
		outline = "OUTLINE",
		monochrome = false,
		slugRendering = false,
		fontColor = {1, 1, 1, 1},
		textShadowColor = {0, 0, 0, 0},
		align = "CENTER",
		textOffsetX = 0,
		textOffsetY = 0,
		timeDecimals = 10,

		-- Emphasize
		emphasize = true,
		emphasizeTime = 20,
		emphasizeBarColor = {1, 0, 0, 1},
		emphasizeFontColor = {1, 1, 1, 1},
		emphasizeFontSize = 14,
		emphasizeSound = "None",

		-- Position (always relative to LFGDungeonReadyPopup)
		position = {"TOP", "BOTTOM", 0, -5},
	}

	db = BigWigsLoader.db:RegisterNamespace("LFGTimer", {profile = defaults})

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

	local function ValidateColor(current, default, alphaLimit)
		for i = 1, 3 do
			local n = current[i]
			if type(n) ~= "number" or n < 0 or n > 1 then
				current[1] = default[1] -- If 1 entry is bad, reset the whole table
				current[2] = default[2]
				current[3] = default[3]
				current[4] = default[4]
				return
			end
		end
		if type(current[4]) ~= "number" or current[4] < alphaLimit or current[4] > 1 then
			current[4] = default[4]
		end
	end

	ProfileUtils.ValidateMainSettings = function()
		for k, v in next, db.profile do
			local defaultType = type(defaults[k])
			if defaultType == "nil" then
				db.profile[k] = nil
			elseif type(v) ~= defaultType then
				if defaultType == "table" then
					db.profile[k] = CopyTable(defaults[k])
				else
					db.profile[k] = defaults[k]
				end
			end
		end

		local width = db.profile.width
		if width < ProfileUtils.MinimumWidth or width > ProfileUtils.MaximumWidth or math.floor(width + 0.5) ~= width then
			db.profile.width = defaults.width
		end

		local height = db.profile.height
		if height < ProfileUtils.MinimumHeight or height > ProfileUtils.MaximumHeight or math.floor(height + 0.5) ~= height then
			db.profile.height = defaults.height
		end

		local fontSize = db.profile.fontSize
		if fontSize < ProfileUtils.MinimumFontSize or fontSize > 200 or math.floor(fontSize + 0.5) ~= fontSize then
			db.profile.fontSize = defaults.fontSize
		end

		local outline = db.profile.outline
		if outline ~= "NONE" and outline ~= "OUTLINE" and outline ~= "THICKOUTLINE" then
			db.profile.outline = defaults.outline
		end

		local align = db.profile.align
		if align ~= "LEFT" and align ~= "CENTER" and align ~= "RIGHT" then
			db.profile.align = defaults.align
		end

		local soundChannel = db.profile.soundChannel
		if soundChannel ~= "Master" then
			local channelCVar = SOUND_CHANNEL_CVARS[soundChannel]
			if not channelCVar or not C_CVar.GetCVarBool(channelCVar) then
				db.profile.soundChannel = defaults.soundChannel
			end
		end

		local borderSize = db.profile.borderSize
		if borderSize < 1 or borderSize > 32 or math.floor(borderSize + 0.5) ~= borderSize then
			db.profile.borderSize = defaults.borderSize
		end

		local borderOffset = db.profile.borderOffset
		if borderOffset < 0 or borderOffset > 32 or math.floor(borderOffset + 0.5) ~= borderOffset then
			db.profile.borderOffset = defaults.borderOffset
		end

		local textOffsetX = db.profile.textOffsetX
		if textOffsetX < -100 or textOffsetX > 100 or math.floor(textOffsetX + 0.5) ~= textOffsetX then
			db.profile.textOffsetX = defaults.textOffsetX
		end

		local textOffsetY = db.profile.textOffsetY
		if textOffsetY < -100 or textOffsetY > 100 or math.floor(textOffsetY + 0.5) ~= textOffsetY then
			db.profile.textOffsetY = defaults.textOffsetY
		end

		local timeDecimals = db.profile.timeDecimals
		if timeDecimals < 0 or timeDecimals > PROPOSAL_DURATION or math.floor(timeDecimals + 0.5) ~= timeDecimals then
			db.profile.timeDecimals = defaults.timeDecimals
		end

		local emphasizeTime = db.profile.emphasizeTime
		if emphasizeTime < 1 or emphasizeTime > 30 or math.floor(emphasizeTime + 0.5) ~= emphasizeTime then
			db.profile.emphasizeTime = defaults.emphasizeTime
		end

		local emphasizeFontSize = db.profile.emphasizeFontSize
		if emphasizeFontSize < ProfileUtils.MinimumFontSize or emphasizeFontSize > 200 or math.floor(emphasizeFontSize + 0.5) ~= emphasizeFontSize then
			db.profile.emphasizeFontSize = defaults.emphasizeFontSize
		end

		local position = db.profile.position
		if type(position[1]) ~= "string" or type(position[2]) ~= "string"
		or type(position[3]) ~= "number" or type(position[4]) ~= "number"
		or position[3] < -2048 or position[3] > 2048
		or position[4] < -2048 or position[4] > 2048
		or not BigWigsAPI.IsValidFramePoint(position[1]) or not BigWigsAPI.IsValidFramePoint(position[2]) then
			db.profile.position = CopyTable(defaults.position)
		else
			local x = math.floor(position[3] + 0.5)
			if x ~= position[3] then
				position[3] = x
			end
			local y = math.floor(position[4] + 0.5)
			if y ~= position[4] then
				position[4] = y
			end
		end

		ValidateColor(db.profile.barColor, defaults.barColor, 0)
		ValidateColor(db.profile.borderColor, defaults.borderColor, 0.3)
		ValidateColor(db.profile.backgroundColor, defaults.backgroundColor, 0.3)
		ValidateColor(db.profile.fontColor, defaults.fontColor, 0.3)
		ValidateColor(db.profile.textShadowColor, defaults.textShadowColor, 0)
		ValidateColor(db.profile.emphasizeBarColor, defaults.emphasizeBarColor, 0)
		ValidateColor(db.profile.emphasizeFontColor, defaults.emphasizeFontColor, 0.3)
	end

	ProfileUtils.ValidateMediaSettings = function()
		local texturePath = LibSharedMedia:IsValid("statusbar", db.profile.texture) and LibSharedMedia:Fetch("statusbar", db.profile.texture)
		if not texturePath or not BigWigsAPI.IsValidMediaPath(texturePath) then
			db.profile.texture = defaults.texture
		end

		local fontPath = LibSharedMedia:IsValid("font", db.profile.fontName) and LibSharedMedia:Fetch("font", db.profile.fontName)
		if not fontPath or not BigWigsAPI.IsValidMediaPath(fontPath) then
			db.profile.fontName = defaults.fontName
		end

		if db.profile.borderName ~= "None" then
			local borderPath = LibSharedMedia:IsValid("border", db.profile.borderName) and LibSharedMedia:Fetch("border", db.profile.borderName)
			if not borderPath or not BigWigsAPI.IsValidMediaPath(borderPath) then
				db.profile.borderName = defaults.borderName
				db.profile.borderSize = defaults.borderSize
				db.profile.borderOffset = defaults.borderOffset
			end
		end

		if db.profile.backgroundName ~= "None" then
			local backgroundPath = LibSharedMedia:IsValid("background", db.profile.backgroundName) and LibSharedMedia:Fetch("background", db.profile.backgroundName)
			if not backgroundPath or not BigWigsAPI.IsValidMediaPath(backgroundPath) then
				db.profile.backgroundName = defaults.backgroundName
			end
		end

		if db.profile.sound ~= "None" then
			local soundPath = LibSharedMedia:IsValid("sound", db.profile.sound) and LibSharedMedia:Fetch("sound", db.profile.sound)
			if not soundPath or not BigWigsAPI.IsValidMediaPath(soundPath) then
				db.profile.sound = defaults.sound
			end
		end

		if db.profile.emphasizeSound ~= "None" then
			local emphasizeSoundPath = LibSharedMedia:IsValid("sound", db.profile.emphasizeSound) and LibSharedMedia:Fetch("sound", db.profile.emphasizeSound)
			if not emphasizeSoundPath or not BigWigsAPI.IsValidMediaPath(emphasizeSoundPath) then
				db.profile.emphasizeSound = defaults.emphasizeSound
			end
		end
	end

	ProfileUtils.ResetGeneral = function()
		db.profile.width = defaults.width
		db.profile.height = defaults.height
		db.profile.texture = defaults.texture
		db.profile.fill = defaults.fill
		db.profile.barColor = CopyTable(defaults.barColor)
		db.profile.borderName = defaults.borderName
		db.profile.borderColor = CopyTable(defaults.borderColor)
		db.profile.borderSize = defaults.borderSize
		db.profile.borderOffset = defaults.borderOffset
		db.profile.backgroundName = defaults.backgroundName
		db.profile.backgroundColor = CopyTable(defaults.backgroundColor)
		db.profile.backgroundEmptyOnly = defaults.backgroundEmptyOnly
	end

	ProfileUtils.ResetText = function()
		db.profile.time = defaults.time
		db.profile.fontName = defaults.fontName
		db.profile.fontSize = defaults.fontSize
		db.profile.outline = defaults.outline
		db.profile.monochrome = defaults.monochrome
		db.profile.slugRendering = defaults.slugRendering
		db.profile.fontColor = CopyTable(defaults.fontColor)
		db.profile.textShadowColor = CopyTable(defaults.textShadowColor)
		db.profile.align = defaults.align
		db.profile.textOffsetX = defaults.textOffsetX
		db.profile.textOffsetY = defaults.textOffsetY
		db.profile.timeDecimals = defaults.timeDecimals
	end

	ProfileUtils.ResetEmphasize = function()
		db.profile.emphasize = defaults.emphasize
		db.profile.emphasizeTime = defaults.emphasizeTime
		db.profile.emphasizeBarColor = CopyTable(defaults.emphasizeBarColor)
		db.profile.emphasizeFontColor = CopyTable(defaults.emphasizeFontColor)
		db.profile.emphasizeFontSize = defaults.emphasizeFontSize
		db.profile.emphasizeSound = defaults.emphasizeSound
	end

	ProfileUtils.ResetSound = function()
		db.profile.soundChannel = defaults.soundChannel
		db.profile.sound = defaults.sound
	end

	ProfileUtils.ResetPosition = function()
		db.profile.position = CopyTable(defaults.position)
	end

	ProfileUtils.ResetAll = function()
		ProfileUtils.ResetGeneral()
		ProfileUtils.ResetText()
		ProfileUtils.ResetEmphasize()
		ProfileUtils.ResetSound()
		ProfileUtils.ResetPosition()
	end
end

--------------------------------------------------------------------------------
-- Widgets & Events
--

local UpdateStyle, ApplyColors, UpdateFormat, UpdatePosition, UpdateEmphasizeState
local StartTest, StopTest
local isTesting, isProposalActive = false, false

do
	local BIGWIGS_ICON = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t"
	local PlaySound, StopSound, GetTime, GetLFGProposal = PlaySound, StopSound, GetTime, GetLFGProposal
	local isEmphasized = false
	local emphasizeTimer = nil

	local mockPopup = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
	mockPopup:Hide()
	mockPopup:SetSize(306, 223)
	mockPopup:SetPoint("TOP", UIParent, "TOP", 0, -135)
	mockPopup:SetFrameStrata("DIALOG")
	mockPopup:SetBackdrop({
		bgFile = "Interface\\Buttons\\WHITE8X8",
		edgeFile = "Interface\\Buttons\\WHITE8X8",
		edgeSize = 2,
	})
	mockPopup:SetBackdropColor(0, 0, 0, 0.4)
	mockPopup:SetBackdropBorderColor(1, 1, 1, 0.5)

	local mockText = mockPopup:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	mockText:SetPoint("CENTER")
	mockText:SetText(L.lfgTimerTitle)

	local barFrame = CreateFrame("StatusBar", nil, LFGDungeonReadyPopup)

	local backgroundTexture = barFrame:CreateTexture(nil, "BACKGROUND")
	backgroundTexture:SetSnapToPixelGrid(false)
	backgroundTexture:SetTexelSnappingBias(0)

	local statusBarTexture = barFrame:CreateTexture()
	statusBarTexture:SetSnapToPixelGrid(false)
	statusBarTexture:SetTexelSnappingBias(0)
	barFrame:SetStatusBarTexture(statusBarTexture)

	local borderFrame = CreateFrame("Frame", nil, barFrame, "BackdropTemplate")

	local text = borderFrame:CreateFontString(nil, "OVERLAY")
	text:SetShadowOffset(1, -1)

	local durationObject = C_DurationUtil.CreateDuration()
	local durationBinding = C_DurationUtil.CreateDurationTextBinding()
	local formatter = C_StringUtil.CreateNumericRuleFormatter()

	local noDecimalsBreakpoints = {
		{ threshold = 0, format = BIGWIGS_ICON .. "%.0f" },
	}
	local customDecimalsBreakpoint = { threshold = 10, format = BIGWIGS_ICON .. "%.0f" }
	local customDecimalsBreakpoints = {
		{ threshold = 0, format = BIGWIGS_ICON .. "%.1f" },
		customDecimalsBreakpoint,
	}
	local allDecimalsBreakpoints = {
		{ threshold = 0, format = BIGWIGS_ICON .. "%.1f" },
	}

	durationBinding:SetFontString(text)
	durationBinding:SetDuration(durationObject)
	durationBinding:SetEnabled(false)

	function UpdatePosition()
		local anchorFrame = isTesting and mockPopup or LFGDungeonReadyPopup
		local position = db.profile.position
		barFrame:ClearAllPoints()
		barFrame:SetPoint(position[1], anchorFrame, position[2], position[3], position[4])
	end

	local function ApplyFont()
		local monochrome = db.profile.monochrome
		local outline = db.profile.outline
		local flags = nil
		if monochrome and outline ~= "NONE" then
			flags = "MONOCHROME," .. outline
		elseif monochrome then
			flags = "MONOCHROME"
		elseif outline ~= "NONE" then
			flags = outline
		end
		if db.profile.slugRendering then
			if not flags then
				flags = "SLUG"
			else
				flags = flags .. ",SLUG"
			end
		end
		local fontPath = LibSharedMedia:Fetch("font", db.profile.fontName)
		local fontSize = isEmphasized and db.profile.emphasizeFontSize or db.profile.fontSize
		text:SetFont(fontPath, fontSize, flags)
	end

	function ApplyColors()
		local barColor = isEmphasized and db.profile.emphasizeBarColor or db.profile.barColor
		barFrame:SetStatusBarColor(barColor[1], barColor[2], barColor[3], barColor[4])

		local fontColor = isEmphasized and db.profile.emphasizeFontColor or db.profile.fontColor
		text:SetTextColor(fontColor[1], fontColor[2], fontColor[3], fontColor[4])

		local textShadowColor = db.profile.textShadowColor
		text:SetShadowColor(textShadowColor[1], textShadowColor[2], textShadowColor[3], textShadowColor[4])

		if db.profile.backgroundName ~= "None" then
			local backgroundColor = db.profile.backgroundColor
			backgroundTexture:SetVertexColor(backgroundColor[1], backgroundColor[2], backgroundColor[3], backgroundColor[4])
		end

		if db.profile.borderName ~= "None" then
			local borderColor = db.profile.borderColor
			borderFrame:SetBackdropBorderColor(borderColor[1], borderColor[2], borderColor[3], borderColor[4])
		end
	end

	function UpdateFormat()
		local decimalsThreshold = db.profile.timeDecimals
		if decimalsThreshold <= 0 then
			formatter:SetBreakpoints(noDecimalsBreakpoints)
		elseif decimalsThreshold < PROPOSAL_DURATION then
			customDecimalsBreakpoint.threshold = decimalsThreshold
			formatter:SetBreakpoints(customDecimalsBreakpoints)
		else
			formatter:SetBreakpoints(allDecimalsBreakpoints)
		end

		durationBinding:SetFormatter(formatter)
		local zeroText = formatter:FormatNumber(0)
		durationBinding:SetExpiredText(zeroText)
		durationBinding:SetZeroDurationText(zeroText)

		if db.profile.time and barFrame:IsVisible() and (isTesting or isProposalActive) then
			durationBinding:UpdateFontString()
		end
	end

	local function OnEmphasizeTimer()
		emphasizeTimer = nil
		isEmphasized = true
		ApplyFont()
		ApplyColors()
		if isProposalActive and db.profile.emphasizeSound ~= "None" then
			local proposalExists, _, _, _, _, _, _, hasResponded = GetLFGProposal()
			if proposalExists and not hasResponded then
				local soundPath = LibSharedMedia:Fetch("sound", db.profile.emphasizeSound)
				BigWigsLoader.PlaySoundFile(soundPath, db.profile.soundChannel)
			end
		end
	end

	function UpdateEmphasizeState(skipVisualApply)
		if emphasizeTimer then
			emphasizeTimer:Cancel()
			emphasizeTimer = nil
		end
		local wasEmphasized = isEmphasized
		if not (isTesting or isProposalActive) or not db.profile.emphasize then
			isEmphasized = false
		else
			local remainingSeconds = durationObject:GetRemainingDuration()
			if remainingSeconds <= db.profile.emphasizeTime then
				isEmphasized = true
			else
				isEmphasized = false
				local delay = remainingSeconds - db.profile.emphasizeTime
				emphasizeTimer = BigWigsLoader.CTimerNewTimer(delay, OnEmphasizeTimer)
			end
		end
		if not skipVisualApply and isEmphasized ~= wasEmphasized then
			ApplyFont()
			ApplyColors()
		end
	end

	function UpdateStyle()
		barFrame:SetSize(db.profile.width, db.profile.height)
		UpdatePosition()

		local texturePath = LibSharedMedia:Fetch("statusbar", db.profile.texture)
		barFrame:SetStatusBarTexture(texturePath)
		-- Enum.StatusBarInterpolation.Immediate = 0 | Enum.StatusBarTimerDirection: ElapsedTime = 0, RemainingTime = 1
		barFrame:SetTimerDuration(durationObject, 0, db.profile.fill and 0 or 1)

		UpdateEmphasizeState(true)
		ApplyFont()

		local align = db.profile.align
		text:ClearAllPoints()
		text:SetPoint(align, barFrame, align, (align == "LEFT" and 2 or align == "RIGHT" and -2 or 0) + db.profile.textOffsetX, db.profile.textOffsetY)
		text:SetJustifyH(align)
		UpdateFormat()

		if db.profile.time then
			text:Show()
			if barFrame:IsVisible() and (isTesting or isProposalActive) then
				durationBinding:SetEnabled(true)
			end
		else
			text:Hide()
			durationBinding:SetEnabled(false)
			text:ClearText()
		end

		if db.profile.backgroundName ~= "None" then
			backgroundTexture:ClearAllPoints()
			if db.profile.backgroundEmptyOnly then
				local fillTexture = barFrame:GetStatusBarTexture()
				backgroundTexture:SetPoint("TOPLEFT", fillTexture, "TOPRIGHT")
				backgroundTexture:SetPoint("BOTTOMRIGHT", barFrame, "BOTTOMRIGHT")
			else
				backgroundTexture:SetAllPoints(barFrame)
			end
			local backgroundPath = LibSharedMedia:Fetch("background", db.profile.backgroundName)
			backgroundTexture:SetTexture(backgroundPath)
			backgroundTexture:Show()
		else
			backgroundTexture:Hide()
			backgroundTexture:SetTexture(nil)
		end

		if db.profile.borderName ~= "None" then
			local borderOffset = db.profile.borderOffset
			borderFrame:ClearAllPoints()
			borderFrame:SetPoint("TOPLEFT", barFrame, "TOPLEFT", -borderOffset, borderOffset)
			borderFrame:SetPoint("BOTTOMRIGHT", barFrame, "BOTTOMRIGHT", borderOffset, -borderOffset)
			local borderPath = LibSharedMedia:Fetch("border", db.profile.borderName)
			borderFrame:SetBackdrop({
				edgeFile = borderPath,
				edgeSize = db.profile.borderSize,
			})
		else
			borderFrame:ClearBackdrop()
		end

		ApplyColors()
	end

	local testTicker
	function StartTest()
		if isTesting or isProposalActive then return end
		isTesting = true
		local now = GetTime()
		durationObject:SetTimeFromStart(now, PROPOSAL_DURATION)
		UpdateEmphasizeState()
		barFrame:SetParent(mockPopup)
		UpdatePosition()
		mockPopup:Show()
		testTicker = BigWigsLoader.CTimerNewTicker(PROPOSAL_DURATION, function()
			local currentTime = GetTime()
			durationObject:SetTimeFromStart(currentTime, PROPOSAL_DURATION)
			UpdateEmphasizeState()
			if db.profile.time and barFrame:IsVisible() then
				durationBinding:UpdateFontString()
			end
		end)
	end

	function StopTest()
		if not isTesting then return end
		isTesting = false
		if testTicker then
			testTicker:Cancel()
			testTicker = nil
		end
		UpdateEmphasizeState()
		durationBinding:SetEnabled(false)
		durationObject:Reset()
		text:ClearText()
		mockPopup:Hide()
		barFrame:SetParent(LFGDungeonReadyPopup)
		UpdatePosition()
	end

	barFrame:SetScript("OnShow", function()
		if db.profile.time and (isTesting or isProposalActive) then
			durationBinding:SetEnabled(true)
			durationBinding:UpdateFontString()
		end
	end)

	barFrame:SetScript("OnHide", function()
		durationBinding:SetEnabled(false)
	end)

	barFrame:SetScript("OnEvent", function(self, event)
		if event == "LFG_PROPOSAL_SHOW" then
			if C_CVar.GetCVarBool("Sound_EnableSFX") then -- The Blizz sound plays over SFX
				-- Using false as third arg to avoid the "only one of each sound at a time" throttle.
				local _, blizzHandle = PlaySound(8960, "Master", false) -- SOUNDKIT.READY_CHECK
				if blizzHandle then
					StopSound(blizzHandle)
					StopSound(blizzHandle - 1) -- Should work most of the time to stop the blizz sound
				end
			end
			if db.profile.sound ~= "None" then
				local soundPath = LibSharedMedia:Fetch("sound", db.profile.sound)
				BigWigsLoader.PlaySoundFile(soundPath, db.profile.soundChannel)
			end

			local wasTesting = isTesting
			if isTesting then
				StopTest()
			end

			if LFGDungeonReadyPopup:IsShown() then
				isProposalActive = true
				local now = GetTime()
				durationObject:SetTimeFromStart(now, PROPOSAL_DURATION)
				UpdateEmphasizeState()
				if db.profile.time and barFrame:IsVisible() then
					durationBinding:SetEnabled(true)
					durationBinding:UpdateFontString()
				end
				self:RegisterEvent("LFG_PROPOSAL_DONE")
				self:RegisterEvent("LFG_PROPOSAL_FAILED")
				self:RegisterEvent("LFG_PROPOSAL_SUCCEEDED")
			end
			if wasTesting or isProposalActive then
				local acr = LibStub("AceConfigRegistry-3.0", true)
				if acr then
					acr:NotifyChange("BigWigsTools")
				end
			end
		else -- LFG_PROPOSAL_DONE, LFG_PROPOSAL_FAILED, LFG_PROPOSAL_SUCCEEDED
			self:UnregisterEvent("LFG_PROPOSAL_DONE")
			self:UnregisterEvent("LFG_PROPOSAL_FAILED")
			self:UnregisterEvent("LFG_PROPOSAL_SUCCEEDED")
			isProposalActive = false
			UpdateEmphasizeState()
			durationBinding:SetEnabled(false)
			durationObject:Reset()
			if db.profile.time and barFrame:IsVisible() then
				durationBinding:UpdateFontString()
			end
			local acr = LibStub("AceConfigRegistry-3.0", true)
			if acr then
				acr:NotifyChange("BigWigsTools")
			end
		end
	end)
	barFrame:RegisterEvent("LFG_PROPOSAL_SHOW")
end

--------------------------------------------------------------------------------
-- Options Table
--

BigWigsAPI.RegisterToolOptions("LFGTimer", function()
	local statusbarList = LibSharedMedia:List("statusbar")
	local fontList = LibSharedMedia:List("font")
	local borderList = LibSharedMedia:List("border")
	local backgroundList = LibSharedMedia:List("background")
	local soundList = LibSharedMedia:List("sound")
	local framePointList = BigWigsAPI.GetFramePointList()
	local outlineValues = {
		NONE = L.none,
		OUTLINE = L.thin,
		THICKOUTLINE = L.thick,
	}
	local outlineSorting = {
		"NONE",
		"OUTLINE",
		"THICKOUTLINE",
	}
	local alignValues = {
		LEFT = L.LEFT,
		CENTER = L.CENTER,
		RIGHT = L.RIGHT,
	}
	local alignSorting = {
		"LEFT",
		"CENTER",
		"RIGHT",
	}
	local soundChannelLabels = {
		Master = L.masterVolume,
		SFX = L.sfx,
		Music = L.music,
		Ambience = L.ambience,
		Dialog = L.dialog,
	}
	local soundChannelOrder = {
		"Master",
		"SFX",
		"Music",
		"Ambience",
		"Dialog",
	}
	local function GetSoundChannelValues()
		local values = { Master = L.masterVolume }
		for channel, cvar in next, SOUND_CHANNEL_CVARS do
			if C_CVar.GetCVarBool(cvar) then
				values[channel] = soundChannelLabels[channel]
			end
		end
		return values
	end
	local function GetSoundChannelSorting()
		local sorting = {}
		for i = 1, #soundChannelOrder do
			local channel = soundChannelOrder[i]
			local cvar = SOUND_CHANNEL_CVARS[channel]
			if not cvar or C_CVar.GetCVarBool(cvar) then
				sorting[#sorting + 1] = channel
			end
		end
		return sorting
	end

	local function GetOption(info)
		return db.profile[info[#info]]
	end

	local function SetOption(info, value)
		db.profile[info[#info]] = value
		UpdateStyle()
	end

	local function GetColor(info)
		local colorTable = db.profile[info[#info]]
		return colorTable[1], colorTable[2], colorTable[3], colorTable[4]
	end

	local function SetColor(info, r, g, b, a)
		local colorTable = db.profile[info[#info]]
		colorTable[1] = r
		colorTable[2] = g
		colorTable[3] = b
		colorTable[4] = a
		ApplyColors()
	end

	local function SetColorRestrictedAlpha(info, r, g, b, a)
		local colorTable = db.profile[info[#info]]
		colorTable[1] = r
		colorTable[2] = g
		colorTable[3] = b
		colorTable[4] = a < 0.3 and 0.3 or a
		ApplyColors()
	end

	local function GetTexture()
		for i = 1, #statusbarList do
			if statusbarList[i] == db.profile.texture then return i end
		end
	end

	local function SetTexture(_, value)
		db.profile.texture = statusbarList[value]
		UpdateStyle()
	end

	local function GetFontName()
		for i = 1, #fontList do
			if fontList[i] == db.profile.fontName then return i end
		end
	end

	local function SetFontName(_, value)
		db.profile.fontName = fontList[value]
		UpdateStyle()
	end

	local function GetBorderName()
		for i = 1, #borderList do
			if borderList[i] == db.profile.borderName then return i end
		end
	end

	local function SetBorderName(_, value)
		db.profile.borderName = borderList[value]
		UpdateStyle()
	end

	local function GetBackgroundName()
		for i = 1, #backgroundList do
			if backgroundList[i] == db.profile.backgroundName then return i end
		end
	end

	local function SetBackgroundName(_, value)
		db.profile.backgroundName = backgroundList[value]
		UpdateStyle()
	end

	local function GetSound(info)
		local soundName = db.profile[info[#info]]
		for i = 1, #soundList do
			if soundList[i] == soundName then return i end
		end
	end

	local function SetSound(info, value)
		db.profile[info[#info]] = soundList[value]
	end

	local function IsBorderDisabled()
		return db.profile.borderName == "None"
	end

	local function IsBackgroundDisabled()
		return db.profile.backgroundName == "None"
	end

	local function IsTextDisabled()
		return not db.profile.time
	end

	local function IsEmphasizeDisabled()
		return not db.profile.emphasize
	end

	local function IsEmphasizeTextDisabled()
		return not db.profile.emphasize or not db.profile.time
	end

	local function IsSoundChannelDisabled()
		return db.profile.sound == "None" and (not db.profile.emphasize or db.profile.emphasizeSound == "None")
	end

	return {
		type = "group",
		childGroups = "tab",
		name = L.lfgTimerTitle,
		order = 6,
		get = GetOption,
		set = SetOption,
		args = {
			explainer = {
				type = "description",
				name = L.lfgTimerExplainer,
				order = 0,
				width = "full",
				fontSize = "medium",
			},
			test = {
				type = "execute",
				name = function()
					return isTesting and L.stopTest or L.startTest
				end,
				func = function()
					if isTesting then
						StopTest()
					else
						StartTest()
					end
				end,
				width = 1.5,
				order = 1,
				disabled = function()
					return isProposalActive
				end,
			},
			general = {
				type = "group",
				name = L.general,
				order = 2,
				args = {
					width = {
						type = "range",
						name = L.width,
						min = ProfileUtils.MinimumWidth,
						max = ProfileUtils.MaximumWidth,
						step = 1,
						width = 1,
						order = 1,
					},
					height = {
						type = "range",
						name = L.height,
						min = ProfileUtils.MinimumHeight,
						max = ProfileUtils.MaximumHeight,
						step = 1,
						width = 1,
						order = 2,
					},
					fill = {
						type = "toggle",
						name = L.fill,
						desc = L.fillDesc,
						width = 1,
						order = 3,
					},
					texture = {
						type = "select",
						name = L.texture,
						values = statusbarList,
						itemControl = "DDI-Statusbar",
						get = GetTexture,
						set = SetTexture,
						width = 2,
						order = 4,
					},
					barColor = {
						type = "color",
						name = L.barColor,
						hasAlpha = true,
						get = GetColor,
						set = SetColor,
						width = 1,
						order = 5,
					},
					borderHeader = {
						type = "header",
						name = L.border,
						order = 6,
					},
					borderName = {
						type = "select",
						name = L.borderName,
						values = borderList,
						get = GetBorderName,
						set = SetBorderName,
						width = 1.5,
						order = 7,
					},
					borderColor = {
						type = "color",
						name = L.borderColor,
						hasAlpha = true,
						get = GetColor,
						set = SetColorRestrictedAlpha,
						width = 1.5,
						order = 8,
						disabled = IsBorderDisabled,
					},
					borderSize = {
						type = "range",
						name = L.borderSize,
						min = 1,
						max = 32,
						step = 1,
						width = 1.5,
						order = 9,
						disabled = IsBorderDisabled,
					},
					borderOffset = {
						type = "range",
						name = L.borderOffset,
						min = 0,
						max = 32,
						step = 1,
						width = 1.5,
						order = 10,
						disabled = IsBorderDisabled,
					},
					backgroundHeader = {
						type = "header",
						name = L.background,
						order = 11,
					},
					backgroundName = {
						type = "select",
						name = L.background,
						values = backgroundList,
						get = GetBackgroundName,
						set = SetBackgroundName,
						width = 1.5,
						order = 12,
					},
					backgroundColor = {
						type = "color",
						name = L.backgroundColor,
						hasAlpha = true,
						get = GetColor,
						set = SetColorRestrictedAlpha,
						width = 1.5,
						order = 13,
						disabled = IsBackgroundDisabled,
					},
					backgroundEmptyOnly = {
						type = "toggle",
						name = L.backgroundEmptyOnly,
						desc = L.backgroundEmptyOnlyDesc,
						width = "full",
						order = 14,
						disabled = IsBackgroundDisabled,
					},
					resetHeader = {
						type = "header",
						name = "",
						order = 15,
					},
					reset = {
						type = "execute",
						name = L.reset,
						desc = L.resetDesc,
						func = function()
							ProfileUtils.ResetGeneral()
							UpdateStyle()
						end,
						order = 16,
					},
					resetAll = {
						type = "execute",
						name = L.resetAll,
						desc = L.resetAllDesc:format(L.lfgTimerTitle),
						func = function()
							ProfileUtils.ResetAll()
							UpdateStyle()
						end,
						order = 17,
					},
				},
			},
			text = {
				type = "group",
				name = L.text,
				order = 3,
				args = {
					time = {
						type = "toggle",
						name = L.time,
						desc = L.timeDesc,
						width = "full",
						order = 1,
					},
					fontName = {
						type = "select",
						name = L.font,
						values = fontList,
						itemControl = "DDI-Font",
						get = GetFontName,
						set = SetFontName,
						width = 2,
						order = 2,
						disabled = IsTextDisabled,
					},
					outline = {
						type = "select",
						name = L.outline,
						values = outlineValues,
						sorting = outlineSorting,
						width = 1,
						order = 3,
						disabled = IsTextDisabled,
					},
					fontSize = {
						type = "range",
						name = L.fontSize,
						desc = L.fontSizeDesc,
						min = ProfileUtils.MinimumFontSize,
						max = 200,
						softMax = 100,
						step = 1,
						width = 1,
						order = 4,
						disabled = IsTextDisabled,
					},
					fontColor = {
						type = "color",
						name = L.fontColor,
						hasAlpha = true,
						get = GetColor,
						set = SetColorRestrictedAlpha,
						width = 1,
						order = 5,
						disabled = IsTextDisabled,
					},
					textShadowColor = {
						type = "color",
						name = L.textShadow,
						hasAlpha = true,
						get = GetColor,
						set = SetColor,
						width = 1,
						order = 6,
						disabled = IsTextDisabled,
					},
					monochrome = {
						type = "toggle",
						name = L.monochrome,
						desc = L.monochromeDesc,
						width = "full",
						order = 7,
						disabled = IsTextDisabled,
					},
					slugRendering = {
						type = "toggle",
						name = L.slugRendering,
						desc = L.slugRenderingDesc,
						width = "full",
						order = 8,
						disabled = IsTextDisabled,
					},
					align = {
						type = "select",
						name = L.align,
						values = alignValues,
						sorting = alignSorting,
						width = 1.5,
						order = 9,
						disabled = IsTextDisabled,
						set = function(_, value)
							db.profile.align = value
							db.profile.textOffsetX = 0
							UpdateStyle()
						end,
					},
					timeDecimals = {
						type = "range",
						name = L.cooldownDecimalsThreshold,
						desc = L.cooldownDecimalsThresholdDesc,
						min = 0,
						max = PROPOSAL_DURATION,
						step = 1,
						width = 1.5,
						order = 10,
						disabled = IsTextDisabled,
						set = function(_, value)
							db.profile.timeDecimals = value
							UpdateFormat()
						end,
					},
					textOffsetX = {
						type = "range",
						name = L.positionX,
						desc = L.positionDesc,
						min = -100,
						max = 100,
						step = 1,
						width = 1.5,
						order = 11,
						disabled = IsTextDisabled,
					},
					textOffsetY = {
						type = "range",
						name = L.positionY,
						desc = L.positionDesc,
						min = -100,
						max = 100,
						step = 1,
						width = 1.5,
						order = 12,
						disabled = IsTextDisabled,
					},
					resetHeader = {
						type = "header",
						name = "",
						order = 13,
					},
					reset = {
						type = "execute",
						name = L.reset,
						desc = L.resetDesc,
						func = function()
							ProfileUtils.ResetText()
							UpdateStyle()
						end,
						order = 14,
					},
				},
			},
			emphasize = {
				type = "group",
				name = L.emphasize,
				order = 4,
				args = {
					emphasize = {
						type = "toggle",
						name = L.enable,
						width = "full",
						order = 1,
						set = function(_, value)
							db.profile.emphasize = value
							UpdateEmphasizeState()
						end,
					},
					emphasizeTime = {
						type = "range",
						name = L.emphasizeAt,
						min = 1,
						max = 30,
						step = 1,
						width = "full",
						order = 2,
						disabled = IsEmphasizeDisabled,
						set = function(_, value)
							db.profile.emphasizeTime = value
							UpdateEmphasizeState()
						end,
					},
					emphasizeBarColor = {
						type = "color",
						name = L.barColor,
						hasAlpha = true,
						get = GetColor,
						set = SetColor,
						width = 1,
						order = 3,
						disabled = IsEmphasizeDisabled,
					},
					emphasizeFontColor = {
						type = "color",
						name = L.fontColor,
						hasAlpha = true,
						get = GetColor,
						set = SetColorRestrictedAlpha,
						width = 1,
						order = 4,
						disabled = IsEmphasizeTextDisabled,
					},
					emphasizeFontSize = {
						type = "range",
						name = L.fontSize,
						desc = L.fontSizeDesc,
						min = ProfileUtils.MinimumFontSize,
						max = 200,
						softMax = 100,
						step = 1,
						width = 1,
						order = 5,
						disabled = IsEmphasizeTextDisabled,
					},
					emphasizeSound = {
						type = "select",
						name = L.sound,
						values = soundList,
						get = GetSound,
						set = SetSound,
						width = 2.5,
						dialogControl = "BigWigsSharedDropdown",
						itemControl = "DDI-Sound",
						disabled = IsEmphasizeDisabled,
						order = 6,
					},
					resetHeader = {
						type = "header",
						name = "",
						order = 7,
					},
					reset = {
						type = "execute",
						name = L.reset,
						desc = L.resetDesc,
						func = function()
							ProfileUtils.ResetEmphasize()
							UpdateStyle()
						end,
						order = 8,
					},
				},
			},
			sound = {
				type = "group",
				name = L.sound,
				order = 5,
				args = {
					sound = {
						type = "select",
						name = L.sound,
						values = soundList,
						get = GetSound,
						set = SetSound,
						width = 2.5,
						dialogControl = "BigWigsSharedDropdown",
						itemControl = "DDI-Sound",
						order = 1,
					},
					soundChannel = {
						type = "select",
						name = L.soundChannel,
						values = GetSoundChannelValues,
						sorting = GetSoundChannelSorting,
						width = 2.5,
						order = 2,
						disabled = IsSoundChannelDisabled,
						get = function()
							local channel = db.profile.soundChannel
							local cvar = SOUND_CHANNEL_CVARS[channel]
							if cvar and not C_CVar.GetCVarBool(cvar) then
								db.profile.soundChannel = "Master"
								return "Master"
							end
							return channel
						end,
						set = function(_, value)
							db.profile.soundChannel = value
						end,
					},
					resetHeader = {
						type = "header",
						name = "",
						order = 3,
					},
					reset = {
						type = "execute",
						name = L.reset,
						desc = L.resetDesc,
						func = function()
							ProfileUtils.ResetSound()
						end,
						order = 4,
					},
				},
			},
			exactPositioning = {
				type = "group",
				name = L.positionExact,
				order = 6,
				args = {
					posx = {
						type = "range",
						name = L.positionX,
						desc = L.positionDesc,
						min = -2048,
						max = 2048,
						softMin = -500,
						softMax = 500,
						step = 1,
						width = 1.5,
						order = 1,
						get = function()
							return db.profile.position[3]
						end,
						set = function(_, value)
							db.profile.position[3] = value
							UpdatePosition()
						end,
					},
					posy = {
						type = "range",
						name = L.positionY,
						desc = L.positionDesc,
						min = -2048,
						max = 2048,
						softMin = -500,
						softMax = 500,
						step = 1,
						width = 1.5,
						order = 2,
						get = function()
							return db.profile.position[4]
						end,
						set = function(_, value)
							db.profile.position[4] = value
							UpdatePosition()
						end,
					},
					sourcePoint = {
						type = "select",
						name = L.sourcePoint,
						values = framePointList,
						width = 1.5,
						order = 3,
						get = function()
							return db.profile.position[1]
						end,
						set = function(_, value)
							if BigWigsAPI.IsValidFramePoint(value) then
								db.profile.position[1] = value
								UpdatePosition()
							end
						end,
					},
					destinationPoint = {
						type = "select",
						name = L.destinationPoint,
						values = framePointList,
						width = 1.5,
						order = 4,
						get = function()
							return db.profile.position[2]
						end,
						set = function(_, value)
							if BigWigsAPI.IsValidFramePoint(value) then
								db.profile.position[2] = value
								UpdatePosition()
							end
						end,
					},
					resetHeader = {
						type = "header",
						name = "",
						order = 5,
					},
					reset = {
						type = "execute",
						name = L.reset,
						desc = L.resetDesc,
						func = function()
							ProfileUtils.ResetPosition()
							UpdatePosition()
						end,
						order = 6,
					},
				},
			},
		},
	}
end)

--------------------------------------------------------------------------------
-- Login
--

do
	local function UpdateProfile()
		ProfileUtils.ValidateMainSettings()
		ProfileUtils.ValidateMediaSettings()
		UpdateStyle()
	end
	local loginFrame = CreateFrame("Frame")
	loginFrame:SetScript("OnEvent", function(self, event)
		self:UnregisterEvent(event)
		self:SetScript("OnEvent", nil)
		UpdateProfile()
		BigWigsLoader.RegisterMessage({}, "BigWigs_ProfileUpdate", UpdateProfile)
	end)
	loginFrame:RegisterEvent("PLAYER_LOGIN")
	ProfileUtils.ValidateMainSettings()
end
