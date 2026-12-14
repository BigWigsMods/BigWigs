-------------------------------------------------------------------------------
-- Module Declaration
--

local plugin, L = BigWigs:NewPlugin("Messages")
if not plugin then return end

-------------------------------------------------------------------------------
-- Locals
--

local LibSharedMedia = LibStub("LibSharedMedia-3.0")
local LibSink = LibStub("LibSink-2.0")
local FONT = LibSharedMedia.MediaType and LibSharedMedia.MediaType.FONT or "font"

local labels = {}

local colorModule = nil

local normalMessageAnchor, normalMessageFrame = nil, nil
local emphMessageAnchor, emphMessageText = nil, nil
local emphMessageFrame
local secretEmphText = nil

local labelsPrimaryPoint, labelsSecondaryPoint = nil, nil

local db = nil
local allowBlizzMessages = true

plugin.displayName = L.messages

--------------------------------------------------------------------------------
-- Profile
--

plugin.defaultDB = {
	fontName = plugin:GetDefaultFont(),
	emphFontName = plugin:GetDefaultFont(),
	monochrome = false,
	emphMonochrome = false,
	slugRendering = false,
	emphSlugRendering = false,
	outline = "THICKOUTLINE",
	emphOutline = "THICKOUTLINE",
	align = "CENTER",
	fontSize = 20,
	emphFontSize = 44,
	chat = false,
	chatOutput = 1,
	useicons = true,
	classcolor = true,
	growUpwards = false,
	displaytime = 2,
	fadetime = 1.2,
	emphUppercase = true,
	-- Designed by default to be just under the boss emote frame and grow down away from it
	-- By order from top to bottom:
	-- >> UIErrorsFrame (anchored to top of UIParent)
	-- >> RaidWarningFrame (anchored to bottom of UIErrorsFrame) which we mod from height 70 down to height 40
	-- >> RaidBossEmoteFrame (anchored to bottom of RaidWarningFrame)
	-- >> Our message frame (placed at bottom of RaidBossEmoteFrame, growing downwards)
	-- 122 (UIErrorsFrame Y position) + 60 (UIErrorsFrame height) + 40 (RaidWarningFrame modded height) + 40 (2 x 20 RaidBossEmoteFrame invidual fontstrings) = 262
	-- Worth noting: RaidWarningFrame height = 70 & RaidBossEmoteFrame height = 80, fontstrings for both are size 20 and both frames have 2 fontstrings (40 each), the rest is wasted space
	normalPosition = {"BOTTOM", "TOP", 0, -262},
	emphPosition = {"CENTER", "CENTER", 0, 0},
}

local function updateProfile()
	db = plugin.db.profile

	for k, v in next, db do
		local defaultType = type(plugin.defaultDB[k])
		if defaultType == "nil" then
			db[k] = nil
		elseif type(v) ~= defaultType then
			db[k] = plugin.defaultDB[k]
		end
	end

	if db.outline ~= "NONE" and db.outline ~= "OUTLINE" and db.outline ~= "THICKOUTLINE" then
		db.outline = plugin.defaultDB.outline
	end
	if db.emphOutline ~= "NONE" and db.emphOutline ~= "OUTLINE" and db.emphOutline ~= "THICKOUTLINE" then
		db.emphOutline = plugin.defaultDB.emphOutline
	end
	if db.align ~= "LEFT" and db.align ~= "CENTER" and db.align ~= "RIGHT" then
		db.align = plugin.defaultDB.align
	end
	if db.fontSize < 14 or db.fontSize > 200 or math.floor(db.fontSize+0.5) ~= db.fontSize then
		db.fontSize = plugin.defaultDB.fontSize
	end
	if db.emphFontSize < 20 or db.emphFontSize > 200 or math.floor(db.emphFontSize+0.5) ~= db.emphFontSize then
		db.emphFontSize = plugin.defaultDB.emphFontSize
	end
	if db.chatOutput < 1 or db.chatOutput > 10 or math.floor(db.chatOutput+0.5) ~= db.chatOutput then
		db.chatOutput = plugin.defaultDB.chatOutput
	end
	if db.displaytime < 1 or db.displaytime > 10 then
		db.displaytime = plugin.defaultDB.displaytime
	end
	if db.fadetime < 1 or db.fadetime > 10 then
		db.fadetime = plugin.defaultDB.fadetime
	end
	if not LibSharedMedia:IsValid(FONT, db.fontName) or not BigWigsAPI.IsValidMediaPath(LibSharedMedia:Fetch("font", db.fontName)) then
		db.fontName = plugin.defaultDB.fontName
	end
	if not LibSharedMedia:IsValid(FONT, db.emphFontName) or not BigWigsAPI.IsValidMediaPath(LibSharedMedia:Fetch("font", db.emphFontName)) then
		db.emphFontName = plugin.defaultDB.emphFontName
	end
	if type(db.normalPosition[1]) ~= "string" or type(db.normalPosition[2]) ~= "string"
	or type(db.normalPosition[3]) ~= "number" or type(db.normalPosition[4]) ~= "number"
	or not BigWigsAPI.IsValidFramePoint(db.normalPosition[1]) or not BigWigsAPI.IsValidFramePoint(db.normalPosition[2]) then
		db.normalPosition[1] = plugin.defaultDB.normalPosition[1]
		db.normalPosition[2] = plugin.defaultDB.normalPosition[2]
		db.normalPosition[3] = plugin.defaultDB.normalPosition[3]
		db.normalPosition[4] = plugin.defaultDB.normalPosition[4]
	else
		local x = math.floor(db.normalPosition[3]+0.5)
		if x ~= db.normalPosition[3] then
			db.normalPosition[3] = x
		end
		local y = math.floor(db.normalPosition[4]+0.5)
		if y ~= db.normalPosition[4] then
			db.normalPosition[4] = y
		end
	end
	if type(db.emphPosition[1]) ~= "string" or type(db.emphPosition[2]) ~= "string"
	or type(db.emphPosition[3]) ~= "number" or type(db.emphPosition[4]) ~= "number"
	or not BigWigsAPI.IsValidFramePoint(db.emphPosition[1]) or not BigWigsAPI.IsValidFramePoint(db.emphPosition[2]) then
		db.emphPosition[1] = plugin.defaultDB.emphPosition[1]
		db.emphPosition[2] = plugin.defaultDB.emphPosition[2]
		db.emphPosition[3] = plugin.defaultDB.emphPosition[3]
		db.emphPosition[4] = plugin.defaultDB.emphPosition[4]
	else
		local x = math.floor(db.emphPosition[3]+0.5)
		if x ~= db.emphPosition[3] then
			db.emphPosition[3] = x
		end
		local y = math.floor(db.emphPosition[4]+0.5)
		if y ~= db.emphPosition[4] then
			db.emphPosition[4] = y
		end
	end

	local emphFlags = nil
	if db.emphMonochrome and db.emphOutline ~= "NONE" then
		emphFlags = "MONOCHROME," .. db.emphOutline
	elseif db.emphMonochrome then
		emphFlags = "MONOCHROME"
	elseif db.emphOutline ~= "NONE" then
		emphFlags = db.emphOutline
	end
	if db.emphSlugRendering then
		if not emphFlags then
			emphFlags = "SLUG"
		else
			emphFlags = emphFlags .. ",SLUG"
		end
	end
	local emphFont = LibSharedMedia:Fetch(FONT, db.emphFontName)
	emphMessageText:SetFont(emphFont, db.emphFontSize, emphFlags)
	if secretEmphText then
		secretEmphText:SetFont(emphFont, db.emphFontSize, emphFlags)
	end

	normalMessageAnchor:RefixPosition()
	emphMessageAnchor:RefixPosition()
	normalMessageFrame:ClearAllPoints()
	local align = db.align == "CENTER" and "" or db.align
	if db.growUpwards then
		labelsPrimaryPoint, labelsSecondaryPoint = "BOTTOM"..align, "TOP"..align
	else
		labelsPrimaryPoint, labelsSecondaryPoint = "TOP"..align, "BOTTOM"..align
	end
	normalMessageFrame:SetPoint(labelsPrimaryPoint, normalMessageAnchor, labelsSecondaryPoint)

	local flags = nil
	if db.monochrome and db.outline ~= "NONE" then
		flags = "MONOCHROME," .. db.outline
	elseif db.monochrome then
		flags = "MONOCHROME"
	elseif db.outline ~= "NONE" then
		flags = db.outline
	end
	if db.slugRendering then
		if not flags then
			flags = "SLUG"
		else
			flags = flags .. ",SLUG"
		end
	end
	for i = 1, 4 do
		local font = labels[i]
		font.animFade:SetStartDelay(db.displaytime)
		font.icon.animFade:SetStartDelay(db.displaytime)
		font.animFade:SetDuration(db.fadetime)
		font.icon.animFade:SetDuration(db.fadetime)
		font.icon:SetSize(db.fontSize, db.fontSize)
		font:SetHeight(db.fontSize)
		font:SetFont(LibSharedMedia:Fetch(FONT, db.fontName), db.fontSize, flags)
	end
end

--------------------------------------------------------------------------------
-- Anchors & Frames
--

local inConfigureMode = false
local function showAnchors(_, mode)
	if not mode or mode == "Messages" then
		inConfigureMode = true
		normalMessageAnchor:Show()
		emphMessageAnchor:Show()
	end
end

local function hideAnchors(_, mode)
	if not mode or mode == "Messages" then
		inConfigureMode = false
		normalMessageAnchor:Hide()
		emphMessageAnchor:Hide()
	end
end

do
	local function OnDragStart(self)
		self:StartMoving()
	end
	local function OnDragStop(self)
		self:StopMovingOrSizing()
		local point, _, relPoint, x, y = self:GetPoint()
		x = math.floor(x+0.5)
		y = math.floor(y+0.5)
		plugin.db.profile[self.position] = {point, relPoint, x, y}
		self:RefixPosition()
		if BigWigsOptions and BigWigsOptions:IsOpen() then
			plugin:UpdateGUI() -- Update X/Y if GUI is open
		end
	end
	local function RefixPosition(self)
		self:ClearAllPoints()
		local point, relPoint = plugin.db.profile[self.position][1], plugin.db.profile[self.position][2]
		local x, y = plugin.db.profile[self.position][3], plugin.db.profile[self.position][4]
		self:SetPoint(point, UIParent, relPoint, x, y)
	end

	local function createAnchor(position, title, titleSize, width, height, saveHeader)
		local display = CreateFrame("Frame", nil, UIParent)
		display:EnableMouse(true)
		display:SetClampedToScreen(true)
		display:SetMovable(true)
		display:RegisterForDrag("LeftButton")
		display:SetWidth(width)
		display:SetHeight(height)
		display:SetFrameStrata("HIGH")
		display:SetFixedFrameStrata(true)
		display:SetFrameLevel(5)
		display:SetFixedFrameLevel(true)
		display:SetScript("OnDragStart", OnDragStart)
		display:SetScript("OnDragStop", OnDragStop)
		display.RefixPosition = RefixPosition
		local point, relPoint = plugin.defaultDB[position][1], plugin.defaultDB[position][2]
		local x, y = plugin.defaultDB[position][3], plugin.defaultDB[position][4]
		display:SetPoint(point, UIParent, relPoint, x, y)
		display.position = position
		display:Hide()
		local bg = display:CreateTexture()
		bg:SetAllPoints(display)
		bg:SetColorTexture(0, 0, 0, 0.3)
		local header = display:CreateFontString()
		header:SetFont(plugin:GetDefaultFont(titleSize))
		header:SetShadowOffset(1, -1)
		header:SetTextColor(1,0.82,0,1)
		header:SetText(title)
		header:SetPoint("CENTER", display, "CENTER")
		header:SetJustifyV("MIDDLE")
		header:SetJustifyH("CENTER")
		if saveHeader then
			display.header = header
		end
		return display
	end

	normalMessageAnchor = createAnchor("normalPosition", L.messages, 12, 200, 20)
	emphMessageAnchor = createAnchor("emphPosition", L.emphasizedMessages, 44, 650, 80, true)

	normalMessageFrame = CreateFrame("Frame", nil, UIParent)
	normalMessageFrame:SetWidth(2000)
	normalMessageFrame:SetHeight(80)
	normalMessageFrame:SetFrameStrata("FULLSCREEN_DIALOG")
	normalMessageFrame:SetFixedFrameStrata(true)
	normalMessageFrame:SetFrameLevel(20) -- Behind GUI (level 100) & behind emphasized messages (level 30)
	normalMessageFrame:SetFixedFrameLevel(true)

	local function FontFinish(self)
		self:GetParent():Hide()
		if not labels[1]:IsShown() and not labels[2]:IsShown() and not labels[3]:IsShown() and not labels[4]:IsShown() then
			normalMessageFrame:Hide()
		end
	end
	local function IconFinish(self)
		self:GetParent():Hide()
	end

	for i = 1, 4 do
		local fs = normalMessageFrame:CreateFontString()
		--if fs.SetSmoothScaling then -- XXX [Mainline:✓ MoP:✗ Wrath:✗ TBC:✗ Vanilla:✗]
			--fs:SetSmoothScaling(true)
		--end
		fs:SetWidth(0)
		fs:SetHeight(0)
		fs.elapsed = 0
		fs:Hide()

		fs.anim = fs:CreateAnimationGroup()
		fs.anim:SetScript("OnFinished", FontFinish)
		fs.animFade = fs.anim:CreateAnimation("Alpha")
		fs.animFade:SetFromAlpha(1)
		fs.animFade:SetToAlpha(0)

		local icon = normalMessageFrame:CreateTexture()
		icon:SetPoint("RIGHT", fs, "LEFT")
		icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
		icon:Hide()
		fs.icon = icon

		icon.anim = icon:CreateAnimationGroup()
		icon.anim:SetScript("OnFinished", IconFinish)
		icon.animFade = icon.anim:CreateAnimation("Alpha")
		icon.animFade:SetFromAlpha(1)
		icon.animFade:SetToAlpha(0)

		labels[i] = fs
	end
end

--------------------------------------------------------------------------------
-- Options
--

do
	local testCount = 0
	local colors = {"green", "red", "orange", "yellow", "cyan", "blue", "purple"}
	local sounds = {"Long", "Warning", "Alert", "Alarm", "Info", "underyou", "Info"}
	local testIcons = {
		"Interface\\AddOns\\BigWigs\\Media\\Icons\\minimap_legacy.tga",
		"Interface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid.tga",
		"Interface\\AddOns\\BigWigs\\Media\\Icons\\minimap_party.tga",
	}
	plugin.pluginOptions = {
		type = "group",
		name = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\Menus\\Messages:20|t ".. L.messages,
		childGroups = "tab",
		get = function(info) return plugin.db.profile[info[#info]] end,
		set = function(info, value)
			plugin.db.profile[info[#info]] = value
			updateProfile()
		end,
		order = 2,
		args = {
			anchorsButton = {
				type = "execute",
				name = function()
					if inConfigureMode then
						return L.toggleAnchorsBtnHide
					else
						return L.toggleAnchorsBtnShow
					end
				end,
				desc = function()
					if inConfigureMode then
						return L.toggleAnchorsBtnHide_desc
					else
						return L.toggleMessagesAnchorsBtnShow_desc
					end
				end,
				func = function()
					if inConfigureMode then
						plugin:SendMessage("BigWigs_StopConfigureMode", "Messages")
					else
						plugin:SendMessage("BigWigs_StartConfigureMode", "Messages")
					end
				end,
				width = 1.5,
				order = 0.2,
			},
			testButton = {
				type = "execute",
				name = L.testMessagesBtn,
				desc = L.testMessagesBtn_desc,
				func = function()
					local function DoTest()
						testCount = testCount + 1
						local color = colors[testCount]
						local sound = sounds[testCount]
						local emphasized = testCount == 2
						plugin:SendMessage("BigWigs_Message", plugin, nil, L[color], color, testIcons[(testCount%3)+1], false)
						plugin:SendMessage("BigWigs_Sound", plugin, nil, sound)
						if testCount == 7 then testCount = 0 end
					end
					plugin:SimpleTimer(DoTest, 0.3) -- Avoid lag from everything else in the execution path (AceGUI processing)
				end,
				width = 1.5,
				order = 0.4,
			},
			normal = {
				type = "group",
				name = L.messages,
				order = 1,
				args = {
					fontName = {
						type = "select",
						name = L.font,
						order = 1,
						values = LibSharedMedia:List(FONT),
						itemControl = "DDI-Font",
						get = function()
							for i, v in next, LibSharedMedia:List(FONT) do
								if v == plugin.db.profile.fontName then return i end
							end
						end,
						set = function(_, value)
							local list = LibSharedMedia:List(FONT)
							plugin.db.profile.fontName = list[value]
							updateProfile()
						end,
						width = 2,
					},
					outline = {
						type = "select",
						name = L.outline,
						order = 2,
						values = {
							NONE = L.none,
							OUTLINE = L.thin,
							THICKOUTLINE = L.thick,
						},
					},
					monochrome = {
						type = "toggle",
						name = L.monochrome,
						desc = L.monochromeDesc,
						order = 3,
					},
					slugRendering = {
						type = "toggle",
						name = L.slugRendering,
						desc = L.slugRenderingDesc,
						order = 4,
					},
					fontSize = {
						type = "range",
						name = L.fontSize,
						desc = L.fontSizeDesc,
						order = 5,
						width = 1.2,
						softMax = 100, max = 200, min = 14, step = 1,
					},
					align = {
						type = "select",
						name = L.align,
						values = {
							L.LEFT,
							L.CENTER,
							L.RIGHT,
						},
						style = "radio",
						order = 6,
						get = function() return plugin.db.profile.align == "LEFT" and 1 or plugin.db.profile.align == "RIGHT" and 3 or 2 end,
						set = function(_, value)
							plugin.db.profile.align = value == 1 and "LEFT" or value == 3 and "RIGHT" or "CENTER"
							updateProfile()
						end,
					},
					useicons = {
						type = "toggle",
						name = L.useIcons,
						desc = L.useIconsDesc,
						order = 7,
					},
					classcolor = {
						type = "toggle",
						name = L.classColors,
						desc = L.classColorsDesc,
						order = 8,
					},
					growUpwards = {
						type = "toggle",
						name = L.growingUpwards,
						desc = L.growingUpwardsDesc,
						order = 9,
					},
					displaytime = {
						type = "range",
						name = L.displayTime,
						desc = L.displayTimeDesc,
						min = 1,
						max = 10,
						step = 0.5,
						order = 10,
						width = 1.5,
					},
					fadetime = {
						type = "range",
						name = L.fadeTime,
						desc = L.fadeTimeDesc,
						min = 1,
						max = 10,
						step = 0.5,
						order = 11,
						width = 1.5,
					},
					newline1 = {
						type = "description",
						name = "\n",
						order = 12,
					},
					chat = {
						type = "toggle",
						name = L.chatFrameMessages,
						desc = L.chatFrameMessagesDesc,
						order = 13,
						width = 1.5,
					},
					chatOutput = {
						type = "select",
						name = L.chatFrameChoice,
						order = 14,
						values = function()
							local tbl = {}
							for i = 1, 10 do
								local text = ""
								local widget = _G[("ChatFrame%dTab"):format(i)]
								if widget and widget.Text then
									text = widget.Text:GetText()
								end
								tbl[i] = L.chatFrame:format(i, text)
							end
							return tbl
						end,
						width = 1.5,
						disabled = function() return not plugin.db.profile.chat end,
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
							db.fontName = plugin.defaultDB.fontName
							db.outline = plugin.defaultDB.outline
							db.monochrome = plugin.defaultDB.monochrome
							db.slugRendering = plugin.defaultDB.slugRendering
							db.fontSize = plugin.defaultDB.fontSize
							db.align = plugin.defaultDB.align
							db.useicons = plugin.defaultDB.useicons
							db.classcolor = plugin.defaultDB.classcolor
							db.growUpwards = plugin.defaultDB.growUpwards
							db.displaytime = plugin.defaultDB.displaytime
							db.fadetime = plugin.defaultDB.fadetime
							db.chat = plugin.defaultDB.chat
							db.chatOutput = plugin.defaultDB.chatOutput
							updateProfile()
						end,
						order = 16,
					},
					resetAll = {
						type = "execute",
						name = L.resetAll,
						desc = L.resetAllDesc:format(L.messages),
						func = function() plugin.db:ResetProfile() updateProfile() end,
						order = 17,
					},
				},
			},
			emphasized = {
				type = "group",
				name = L.emphasizedMessages,
				order = 2,
				args = {
					heading = {
						type = "description",
						name = L.emphasizedDesc.. "\n\n",
						order = 1,
						width = "full",
						fontSize = "medium",
					},
					emphFontName = {
						type = "select",
						name = L.font,
						order = 2,
						values = LibSharedMedia:List(FONT),
						itemControl = "DDI-Font",
						get = function()
							for i, v in next, LibSharedMedia:List(FONT) do
								if v == plugin.db.profile.emphFontName then return i end
							end
						end,
						set = function(_, value)
							local list = LibSharedMedia:List(FONT)
							plugin.db.profile.emphFontName = list[value]
							updateProfile()
						end,
					},
					emphOutline = {
						type = "select",
						name = L.outline,
						order = 3,
						values = {
							NONE = L.none,
							OUTLINE = L.thin,
							THICKOUTLINE = L.thick,
						},
					},
					emphFontSize = {
						type = "range",
						name = L.fontSize,
						desc = L.fontSizeDesc,
						order = 4,
						softMax = 100, max = 200, min = 20, step = 1,
					},
					emphMonochrome = {
						type = "toggle",
						name = L.monochrome,
						desc = L.monochromeDesc,
						order = 5,
					},
					emphUppercase = {
						type = "toggle",
						name = L.uppercase,
						desc = L.uppercaseDesc,
						order = 6,
						hidden = function() -- Hide this option for CJK languages
							local loc = GetLocale()
							if loc == "zhCN" or loc == "zhTW" or loc == "koKR" then
								return true
							end
						end,
					},
					emphSlugRendering = {
						type = "toggle",
						name = L.slugRendering,
						desc = L.slugRenderingDesc,
						order = 7,
					},
					resetHeader = {
						type = "header",
						name = "",
						order = 8,
					},
					reset = {
						type = "execute",
						name = L.reset,
						desc = L.resetDesc,
						func = function()
							db.emphFontName = plugin.defaultDB.emphFontName
							db.emphOutline = plugin.defaultDB.emphOutline
							db.emphFontSize = plugin.defaultDB.emphFontSize
							db.emphMonochrome = plugin.defaultDB.emphMonochrome
							db.emphUppercase = plugin.defaultDB.emphUppercase
							db.emphSlugRendering = plugin.defaultDB.emphSlugRendering
							updateProfile()
						end,
						order = 9,
					},
				},
			},
			exactPositioning = {
				type = "group",
				name = L.positionExact,
				order = 3,
				childGroups = "tab",
				args = {
					normalPositioning = {
						type = "group",
						name = L.messages,
						order = 1,
						inline = true,
						args = {
							posx = {
								type = "range",
								name = L.positionX,
								desc = L.positionDesc,
								min = -2048,
								max = 2048,
								step = 1,
								order = 1,
								width = "full",
								get = function()
									return plugin.db.profile.normalPosition[3]
								end,
								set = function(_, value)
									plugin.db.profile.normalPosition[3] = value
									normalMessageAnchor:RefixPosition()
								end,
							},
							posy = {
								type = "range",
								name = L.positionY,
								desc = L.positionDesc,
								min = -2048,
								max = 2048,
								step = 1,
								order = 2,
								width = "full",
								get = function()
									return plugin.db.profile.normalPosition[4]
								end,
								set = function(_, value)
									plugin.db.profile.normalPosition[4] = value
									normalMessageAnchor:RefixPosition()
								end,
							},
						},
					},
					emphPositioning = {
						type = "group",
						name = L.emphasizedMessages,
						order = 2,
						inline = true,
						args = {
							posx = {
								type = "range",
								name = L.positionX,
								desc = L.positionDesc,
								min = -2048,
								max = 2048,
								step = 1,
								order = 1,
								width = "full",
								get = function()
									return plugin.db.profile.emphPosition[3]
								end,
								set = function(_, value)
									plugin.db.profile.emphPosition[3] = value
									emphMessageAnchor:RefixPosition()
								end,
							},
							posy = {
								type = "range",
								name = L.positionY,
								desc = L.positionDesc,
								min = -2048,
								max = 2048,
								step = 1,
								order = 2,
								width = "full",
								get = function()
									return plugin.db.profile.emphPosition[4]
								end,
								set = function(_, value)
									plugin.db.profile.emphPosition[4] = value
									emphMessageAnchor:RefixPosition()
								end,
							},
						},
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
							db.normalPosition = {
								plugin.defaultDB.normalPosition[1],
								plugin.defaultDB.normalPosition[2],
								plugin.defaultDB.normalPosition[3],
								plugin.defaultDB.normalPosition[4],
							}
							db.emphPosition = {
								plugin.defaultDB.emphPosition[1],
								plugin.defaultDB.emphPosition[2],
								plugin.defaultDB.emphPosition[3],
								plugin.defaultDB.emphPosition[4],
							}
							updateProfile()
						end,
						order = 4,
					},
				},
			},
			advanced = {
				type = "group",
				name = L.advanced,
				order = 4,
				childGroups = "tab",
				args = {
					heading = {
						type = "description",
						name = function()
							if not BigWigsLoader.db.profile.bossModMessagesDisabled then
								return L.messagesOptInHeaderOff
							else
								return L.messagesOptInHeaderOn
							end
						end,
						order = 1,
						width = "full",
						fontSize = "medium",
					},
					optintoggle = {
						type = "toggle",
						name = L.messagesOptInTitle,
						order = 2,
						width = "full",
						get = function()
							return BigWigsLoader.db.profile.bossModMessagesDisabled
						end,
						set = function(_, value)
							local profileName = BigWigsLoader.db:GetCurrentProfile()
							if type(profileName) == "string" and type(BigWigs3DB.namespaces) == "table" then
								if value then
									for moduleName, moduleSettings in next, BigWigs3DB.namespaces do
										if type(moduleName) == "string" and type(moduleSettings) == "table" and strfind(moduleName, "BigWigs_Bosses", nil, true) and type(BigWigs3DB.namespaces[moduleName].profiles) == "table" and type(BigWigs3DB.namespaces[moduleName].profiles[profileName]) == "table" then
											for optionKey, optionValue in next, BigWigs3DB.namespaces[moduleName].profiles[profileName] do
												if type(optionValue) == "number" and optionValue > 10 and bit.band(optionValue, BigWigs.C.MESSAGE) == BigWigs.C.MESSAGE then
													BigWigs3DB.namespaces[moduleName].profiles[profileName][optionKey] = optionValue - BigWigs.C.MESSAGE
												end
											end
										end
									end
									BigWigsLoader.db.profile.bossModMessagesDisabled = true
								else
									for moduleName, moduleSettings in next, BigWigs3DB.namespaces do
										if type(moduleName) == "string" and type(moduleSettings) == "table" and strfind(moduleName, "BigWigs_Bosses", nil, true) and type(BigWigs3DB.namespaces[moduleName].profiles) == "table" and type(BigWigs3DB.namespaces[moduleName].profiles[profileName]) == "table" then
											for optionKey, optionValue in next, BigWigs3DB.namespaces[moduleName].profiles[profileName] do
												if type(optionValue) == "number" and optionValue > 10 and bit.band(optionValue, BigWigs.C.MESSAGE) ~= BigWigs.C.MESSAGE then
													BigWigs3DB.namespaces[moduleName].profiles[profileName][optionKey] = optionValue + BigWigs.C.MESSAGE
												end
											end
										end
									end
									BigWigsLoader.db.profile.bossModMessagesDisabled = false
								end
								C_UI.Reload()
							end
						end,
						confirm = function(_, value)
							if value then
								return L.messagesOptInWarning
							end
						end,
					},
				},
			},
		},
	}
end

-------------------------------------------------------------------------------
-- Initialization
--

function plugin:OnRegister()
	LibSink.RegisterSink(self, "BigWigsEmphasized", L.bwEmphasized, L.emphasizedSinkDescription, "EmphasizedPrint")
	LibSink.RegisterSink(self, "BigWigs", "BigWigs", L.sinkDescription, "Print")
end

function plugin:OnPluginEnable()
	allowBlizzMessages = true
	colorModule = BigWigs:GetPlugin("Colors", true)

	self:RegisterMessage("BigWigs_ProfileUpdate", updateProfile)
	updateProfile()

	self:RegisterMessage("BigWigs_Message")
	if BigWigsLoader.isModern then
		self:RegisterMessage("BigWigs_SecretEmphasizedMessage")
		self:RegisterEvent("ENCOUNTER_WARNING")
		self:RegisterMessage("BigWigs_BlockBlizzMessages")
		self:RegisterMessage("BigWigs_AllowBlizzMessages")
	end
	self:RegisterMessage("BigWigs_StartConfigureMode", showAnchors)
	self:RegisterMessage("BigWigs_StopConfigureMode", hideAnchors)
end

-------------------------------------------------------------------------------
-- Event Handlers
--

do
	local floor = math.floor
	local scaleUpTime, scaleDownTime = 0.2, 0.4
	local function bounceAnimation(anim, elapsed)
		local self = anim:GetParent()
		self.elapsed = self.elapsed + elapsed
		local min = db.fontSize
		local max = min + 10
		if self.elapsed <= scaleUpTime then
			self:SetFontHeight(floor(min + ((max - min) * self.elapsed / scaleUpTime)))
		elseif self.elapsed <= scaleDownTime then
			self:SetFontHeight(floor(max - ((max - min) * (self.elapsed - scaleUpTime) / (scaleDownTime - scaleUpTime))))
		else
			self:SetFontHeight(min)
			anim:SetScript("OnUpdate", nil)
		end
	end

	local function getNextSlotDown()
		for i = 4, 1, -1 do
			labels[i]:ClearAllPoints()
		end
		-- move 4 -> 1
		local old = labels[4]
		labels[4] = labels[3]
		labels[3] = labels[2]
		labels[2] = labels[1]
		labels[1] = old
		-- reposition
		old:SetPoint(labelsPrimaryPoint)
		for i = 2, 4 do
			labels[i]:SetPoint(labelsPrimaryPoint, labels[i - 1], labelsSecondaryPoint)
		end
		-- new message at 1
		return old
	end

	local function getNextSlotUp()
		for i = 1, 4 do
			labels[i]:ClearAllPoints()
		end
		-- move 1 -> 4
		local old = labels[1]
		labels[1] = labels[2]
		labels[2] = labels[3]
		labels[3] = labels[4]
		labels[4] = old
		-- reposition
		old:SetPoint(labelsPrimaryPoint)
		for i = 3, 1, -1 do
			labels[i]:SetPoint(labelsPrimaryPoint, labels[i + 1], labelsSecondaryPoint)
		end
		-- new message at 4
		return old
	end

	function plugin:Print(_, text, r, g, b, _, _, _, _, _, icon, customDisplayTime)
		normalMessageFrame:Show()

		local slot = db.growUpwards and getNextSlotUp() or getNextSlotDown()
		local slotIcon = slot.icon
		slot.animFade:SetStartDelay(customDisplayTime or db.displaytime)
		slotIcon.animFade:SetStartDelay(customDisplayTime or db.displaytime)
		slot:SetText(text)
		slot:SetTextColor(r, g, b, 1)

		if icon then
			slotIcon:SetTexture(icon)
			slotIcon.anim:Stop()
			slotIcon:Show()
			slotIcon.anim:Play()
		else
			slotIcon:Hide()
		end
		slot.anim:Stop()
		slot:SetAlpha(1)
		slotIcon:SetAlpha(1)
		slot.elapsed = 0
		slot.anim:SetScript("OnUpdate", bounceAnimation)
		slot:Show()
		slot.anim:Play()
	end
end

do
	emphMessageFrame = CreateFrame("Frame", nil, UIParent)
	emphMessageFrame:SetFrameStrata("FULLSCREEN_DIALOG")
	emphMessageFrame:SetFixedFrameStrata(true)
	emphMessageFrame:SetFrameLevel(30) -- Behind GUI (level 100)
	emphMessageFrame:SetFixedFrameLevel(true)
	emphMessageFrame:SetPoint("CENTER", emphMessageAnchor, "CENTER")
	emphMessageFrame:SetWidth(2000)
	emphMessageFrame:SetHeight(80)
	emphMessageFrame:Hide()

	emphMessageText = emphMessageFrame:CreateFontString()
	emphMessageText:SetPoint("CENTER", emphMessageFrame, "CENTER")

	local updater = emphMessageFrame:CreateAnimationGroup()
	updater:SetScript("OnFinished", function()
		emphMessageFrame:Hide()
		emphMessageAnchor.header:Show() -- Show the header again, for config mode
	end)

	local anim = updater:CreateAnimation("Alpha")
	anim:SetFromAlpha(1)
	anim:SetToAlpha(0)
	anim:SetDuration(1.2)
	anim:SetStartDelay(1)

	function plugin:EmphasizedPrint(_, text, r, g, b, _, _, _, _, _, _, customDisplayTime)
		emphMessageAnchor.header:Hide() -- Hide the header, for config mode
		emphMessageText:SetText(text)
		emphMessageText:SetTextColor(r, g, b)
		updater:Stop()
		anim:SetStartDelay(customDisplayTime or 1)
		emphMessageFrame:Show()
		updater:Play()
	end
end

do
	local unpack, type = unpack, type
	local format, upper, gsub = string.format, string.upper, string.gsub
	local chatFrames = {_G.ChatFrame1, _G.ChatFrame2, _G.ChatFrame3, _G.ChatFrame4, _G.ChatFrame5, _G.ChatFrame6, _G.ChatFrame7, _G.ChatFrame8, _G.ChatFrame9, _G.ChatFrame10}
	function plugin:BigWigs_Message(_, module, key, text, color, icon, emphasized, customDisplayTime)
		if not text then return end

		local r, g, b = 1, 1, 1 -- Default to white.
		if type(color) == "table" then
			if color.r and color.g and color.b then
				r, g, b = color.r, color.g, color.b
			else
				r, g, b = unpack(color)
			end
		elseif colorModule then
			r, g, b = colorModule:GetColor(color, module, key)
		end

		if not db.useicons then icon = nil end

		if emphasized then
			if db.emphUppercase and not self:IsSecret(text) then -- Cannot do upper or gsub on secrets :(
				text = upper(text)
				text = gsub(text, "(:%d+|)T", "%1t") -- Fix texture paths that need to end in lowercase |t
			end
			self:EmphasizedPrint(nil, text, r, g, b, nil, nil, nil, nil, nil, nil, customDisplayTime)
		else
			self:Print(nil, text, r, g, b, nil, nil, nil, nil, nil, icon, customDisplayTime)
		end
		if db.chat then
			-- http://www.wowpedia.org/UI_escape_sequences
			-- |TTexturePath:size1:size2:xoffset:yoffset:dimx:dimy:coordx1:coordx2:coordy1:coordy2:red:green:blue|t
			if icon then
				text = format("|T%s:15:15:0:0:64:64:4:60:4:60|t%s", icon, text)
			end
			chatFrames[db.chatOutput]:AddMessage(text, r, g, b)
		end
	end

	if BigWigsLoader.isModern then
		local secretEmphContainer = CreateFrame("Frame", nil, UIParent)
		secretEmphContainer:SetFrameStrata("FULLSCREEN_DIALOG")
		secretEmphContainer:SetFixedFrameStrata(true)
		secretEmphContainer:SetFrameLevel(35) -- Above normal emphasized messages (level 30), behind GUI (level 100)
		secretEmphContainer:SetFixedFrameLevel(true)
		secretEmphContainer:SetPoint("CENTER", emphMessageAnchor, "CENTER")
		secretEmphContainer:SetWidth(2000)
		secretEmphContainer:SetHeight(80)

		secretEmphText = secretEmphContainer:CreateFontString()
		secretEmphText:SetPoint("CENTER", secretEmphContainer, "CENTER")
		secretEmphText:Hide()

		local secretUpdater = secretEmphText:CreateAnimationGroup()
		secretUpdater:SetScript("OnFinished", function()
			secretEmphText:Hide()
		end)

		local secretAnim = secretUpdater:CreateAnimation("Alpha")
		secretAnim:SetFromAlpha(1)
		secretAnim:SetToAlpha(0)
		secretAnim:SetDuration(1.2)
		secretAnim:SetStartDelay(1)

		function plugin:BigWigs_SecretEmphasizedMessage(_, module, key, text, color, isOnMe, customDisplayTime)
			if not text then return end

			local r, g, b = 1, 1, 1 -- Default to white.
			if type(color) == "table" then
				if color.r and color.g and color.b then
					r, g, b = color.r, color.g, color.b
				else
					r, g, b = unpack(color)
				end
			elseif colorModule then
				r, g, b = colorModule:GetColor(color, module, key)
			end

			if db.emphUppercase and not self:IsSecret(text) then -- Cannot do upper or gsub on secrets :(
				text = upper(text)
				text = gsub(text, "(:%d+|)T", "%1t") -- Fix texture paths that need to end in lowercase |t
			end
			secretEmphContainer:SetAlphaFromBoolean(isOnMe, 1, 0)
			secretEmphText:SetText(text)
			secretEmphText:SetTextColor(r, g, b)
			secretUpdater:Stop()
			secretAnim:SetStartDelay(customDisplayTime or 1)
			secretEmphText:Show()
			secretUpdater:Play()
		end
	end
end

do
	local severityColorMap = {
		[0] = "yellow",
		[1] = "orange",
		[2] = "red",
	}
	function plugin:ENCOUNTER_WARNING(_, eventInfo)
		if not allowBlizzMessages then return end

		-- Not Secret
		-- local duration = eventInfo.duration
		local severity = eventInfo.severity
		--local shouldPlaySound = eventInfo.shouldPlaySound
		-- local shouldShowChatMessage = eventInfo.shouldShowChatMessage
		--local shouldShowWarning = eventInfo.shouldShowWarning

		-- Secret
		local text = eventInfo.text
		-- local casterGUID = eventInfo.casterGUID
		local casterName = eventInfo.casterName
		local targetGUID = eventInfo.targetGUID
		local targetName = eventInfo.targetName
		local iconFileID = eventInfo.iconFileID
		-- local tooltipSpellID = eventInfo.tooltipSpellID

		-- shouldShowWarning gets set to false if encounterWarningsEnabled is false
		-- we obviously can't check if the message is targeting the player, so we lose that functionality
		-- local shouldShowWarningBasedOnSeverity = severity >= tonumber(C_CVar.GetCVar("encounterWarningsLevel"))

		local formattedTargetName = targetName
		if targetGUID and self.db.profile.classcolor then
			local _, className = GetPlayerInfoByGUID(targetGUID)
			if className then
				local classColor = C_ClassColor.GetClassColor(className)
				if classColor then
					formattedTargetName = classColor:WrapTextInColorCode(targetName)
				end
			end
		end
		local formattedText = string.format(text, casterName, formattedTargetName)

		self:BigWigs_Message(nil, nil, nil, formattedText, severityColorMap[severity] or "yellow", iconFileID, false)
	end
end

function plugin:BigWigs_AllowBlizzMessages()
	allowBlizzMessages = true
end

function plugin:BigWigs_BlockBlizzMessages()
	allowBlizzMessages = false
end

-- Always last to prevent a potential error breaking the plugin
RaidWarningFrame:SetHeight(40) -- Modded to remove the empty gap between raid warnings and boss emotes
