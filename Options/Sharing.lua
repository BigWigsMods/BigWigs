local sharingModule = {}

-------------------------------------------------------------------------------
-- Locals
--

local L = BigWigsAPI:GetLocale("BigWigs")
local BigWigs = BigWigs
local importingInstances = false
local sharingVersion = "BW2"
local bossSharingVersion = "BWB1"

-- Position Args
local barPositionsToExport = {
	"normalPosition",
	"expPosition",
}

local messagePositionsToExport = {
	"normalPosition",
	"emphPosition",
}

local countdownPositionsToExport = {
	"position",
}

-- Settings Args
local barSettingsToExport = {
	"fontName",
	"fontSize",
	"fontSizeEmph",
	"texture",
	"monochrome",
	"slugRendering",
	"outline",
	"growup",
	"text",
	"time",
	"alignText",
	"alignTime",
	"textOffsetX",
	"textOffsetY",
	"timeOffsetX",
	"timeOffsetY",
	"timeDecimals",
	"icon",
	"iconTooltip",
	"iconPosition",
	"detachedIcon",
	"iconOffset",
	"iconWidthOffset",
	"iconZoom",
	"iconKeepAspectRatio",
	"fill",
	"barStyle",
	"borderName",
	"borderColor",
	"borderOffset",
	"borderSize",
	"backgroundName",
	"backgroundColor",
	"emphasize",
	"emphasizeMove",
	"emphasizeGrowup",
	"emphasizeRestart",
	"emphasizeTime",
	"spacing",
	"visibleBarLimit",
	"visibleBarLimitEmph",
	"normalWidth",
	"normalHeight",
	"normalBarHeightOffset",
	"expWidth",
	"expHeight",
	"expBarHeightOffset",
	"spellIndicators",
	"spellIndicatorsSize",
	"spellIndicatorsPosition",
	"spellIndicatorsOffset",
	"normalCopyCustomAnchorWidth",
	"expCopyCustomAnchorWidth",
}

local messageSettingsToExport = {
	"fontName",
	"emphFontName",
	"monochrome",
	"emphMonochrome",
	"slugRendering",
	"emphSlugRendering",
	"outline",
	"emphOutline",
	"align",
	"fontSize",
	"emphFontSize",
	"chat",
	"useicons",
	"classcolor",
	"growUpwards",
	"displaytime",
	"fadetime",
	"emphUppercase",
}

local countdownSettingsToExport = {
	"textEnabled",
	"fontName",
	"outline",
	"fontSize",
	"monochrome",
	"slugRendering",
	"voice",
	"countdownTime",
	-- "bossCountdowns", -- Not exporting boss specific settings
}

-- Color Args
local barColorsToExport = {
	"barBackground",
	"barText",
	"barTextShadow",
	"barColor",
	"barEmphasized",
}

local messageColorsToExport = {
	"red",
	"blue",
	"orange",
	"yellow",
	"green",
	"cyan",
	"purple",
}

local countdownColorsToExport = {
	"fontColor",
}

-- Nameplates
local nameplateSettingsToExport = {
	-- Icons
	"iconGrowDirection",
	"iconGrowDirectionStart",
	"iconGrowDirectionTarget",
	"iconGrowDirectionStartTarget",
	"iconSpacing",
	"iconSpacingTarget",
	"iconOffsetX",
	"iconOffsetY",
	"iconOffsetXTarget",
	"iconOffsetYTarget",
	"iconWidthTarget",
	"iconHeightTarget",
	"iconWidthOthers",
	"iconHeightOthers",
	"iconCooldownNumbers",
	"iconFontName",
	"iconFontSize",
	"iconFontColor",
	"iconFontOutline",
	"iconFontMonochrome",
	"iconFontSlugRendering",
	"iconCooldownEdge",
	"iconCooldownSwipe",
	"iconCooldownInverse",
	"iconExpireGlow",
	"iconExpireGlowType",
	"iconZoom",
	"iconAspectRatio",
	"iconDesaturate",
	"iconColor",
	"iconGlowColor",
	"iconGlowFrequency",
	"iconGlowPixelLines",
	"iconGlowPixelLength",
	"iconGlowPixelThickness",
	"iconGlowAutoCastParticles",
	"iconGlowAutoCastScale",
	"iconGlowProcStartAnim",
	"iconGlowProcAnimDuration",
	"iconGlowTimeLeft",
	"iconGlowOffsetX",
	"iconGlowOffsetY",
	"iconBorder",
	"iconBorderName",
	"iconBorderOffset",
	"iconBorderSize",
	"iconBorderColor",
	"iconFrameStrata",
	"iconEmphasizeTime",
	"iconEmphasizeFontColor",
	"iconEmphasizeFontSize",

	-- Text
	"textGrowDirection",
	"textGrowDirectionStart",
	"textSpacing",
	"textOffsetX",
	"textOffsetY",
	"textFontName",
	"textFontSize",
	"textFontColor",
	"textOutline",
	"textMonochrome",
	"textSlugRendering",
	"textUppercase",
}

-- MythicPlus
local mythicPlusSettingsToExport = {
	-- General
	"countVoice",
	"countBegin",
	"countStartSound",
	"countEndSound",
	-- Who has a key?
	"instanceKeysPosition",
	"instanceKeysFontName",
	"instanceKeysFontSize",
	"instanceKeysMonochrome",
	"instanceKeysSlugRendering",
	"instanceKeysGrowUpwards",
	"instanceKeysOutline",
	"instanceKeysAlign",
	"instanceKeysColor",
	"instanceKeysOtherDungeonColor",
	"instanceKeysShowAllPlayers",
	"instanceKeysShowDungeonEnd",
	"instanceKeysHideTitle",
	-- Progress %
	--"progressTooltip", -- Not exporting tooltip on/off status
	"progressTooltipFormat",
	"progressNameplate",
	"progressNameplateFormat",
	"progressNameplateTargetOffsetX",
	"progressNameplateTargetOffsetY",
	"progressNameplateOtherOffsetX",
	"progressNameplateOtherOffsetY",
	"progressNameplateFontName",
	"progressNameplateFontSize",
	"progressNameplateFontColorTarget",
	"progressNameplateFontColorOther",
	"progressNameplateOutline",
	"progressNameplateMonochrome",
	"progressNameplateSlugRendering",
	"progressNameplateTargetAlign",
	"progressNameplateOtherAlign",
}

-- BattleRes
local battleResSettingsToExport = {
	"disabled",
	"mode",
	"lock",
	"size",
	"position",
	"textXPositionDuration",
	"textYPositionDuration",
	"textXPositionCharges",
	"textYPositionCharges",
	"fontName",
	"durationFontSize",
	"durationEmphasizeFontSize",
	"chargesNoneFontSize",
	"chargesAvailableFontSize",
	"durationAlign",
	"chargesAlign",
	"monochrome",
	"slugRendering",
	"outline",
	"borderName",
	"borderColor",
	"borderOffset",
	"borderSize",
	"durationColor",
	"durationEmphasizeColor",
	"chargesNoneColor",
	"chargesAvailableColor",
	"newResAvailableSound",
	"durationEmphasizeTime",
	"iconColor",
	"iconTextureFromSpellID",
	"iconDesaturate",
	"cooldownEdge",
	"cooldownSwipe",
	"cooldownInverse",
	"durationCustomText",
	"chargesCustomText",
}

-- Auras
local aurasSettingsToExport = {
	"otherPlayerType",
	"onlyWhenYouAreTank",
	-- "otherPlayerName", -- Not exporting character specific settings
	-- "sounds", -- Old location, custom aura sounds are exported from the AuraSounds namespace
}

local aurasPositionSettingsToExport = { -- Applied to both the "player" and "other" tables
	"anchorPoint",
	"anchorRelPoint",
	"anchorXOffset",
	"anchorYOffset",
	"anchorRelativeTo",
}

local aurasUnitSettingsToExport = { -- Applied to both the "player" and "other" tables
	"disabled",
	"onlyActiveDuringBosses",
	"onlyActiveInRaids",
	"width",
	"height",
	"keepAspectRatio",
	"zoom",
	"spacing",
	"showCooldown",
	"showTooltip",

	"showDispelType",
	"dispelTypeSize",
	"dispelTypeAnchorPoint",
	"dispelTypeAnchorXOffset",
	"dispelTypeAnchorYOffset",

	"showTankIndicator", -- Only exists in the "other" table
	"tankIndicatorSize",
	"tankIndicatorAnchorPoint",
	"tankIndicatorAnchorXOffset",
	"tankIndicatorAnchorYOffset",

	"borderName",
	"borderColor",
	"borderOffset",
	"borderSize",
	"borderDispelColor",

	"showCooldownText",
	"cooldownTextFontName",
	"cooldownTextFontSize",
	"cooldownTextOutline",
	"cooldownTextMonochrome",
	"cooldownTextSlug",
	"cooldownTextAnchorPoint",
	"cooldownTextAnchorXOffset",
	"cooldownTextAnchorYOffset",
	"cooldownTextColor",
	"cooldownTextDecimals",
	"cooldownEmphasizeTime",
	"cooldownEmphasizeColor",
	"cooldownEmphasizeFontSize",

	"showCountText",
	"countTextFontName",
	"countTextFontSize",
	"countTextOutline",
	"countTextMonochrome",
	"countTextSlug",
	"countTextAnchorPoint",
	"countTextAnchorXOffset",
	"countTextAnchorYOffset",
	"countTextColor",

	"growthDirection",
	"maxIcons",
}

-- CombatTimer
local combatTimerSettingsToExport = {
	-- Any Combat
	"anyCombatDisabled",
	"anyCombatLocked",
	"anyCombatWidth",
	"anyCombatHeight",
	"anyCombatPosition",
	"anyCombatFontName",
	"anyCombatFontSize",
	"anyCombatMonochrome",
	"anyCombatSlugRendering",
	"anyCombatOutline",
	"anyCombatAlign",
	"anyCombatColor",
	"anyCombatColorInactive",
	"anyCombatBackgroundColor",
	"anyCombatBackgroundColorInactive",
	"anyCombatBorderColor",
	"anyCombatBorderColorInactive",
	"anyCombatBorderSize",
	"anyCombatBorderOffset",
	"anyCombatBorderName",
	"anyCombatBackgroundName",
	"anyCombatInactive",
	"anyCombatTextFormat",
	"anyCombatHistoryAmount",
	"anyCombatHistoryResetConditions",
	"anyCombatHistoryTimeFormat",
	"anyCombatHistoryHiddenInCombat",
	"anyCombatCustomText",

	-- Boss Combat
	"bossCombatDisabled",
	"bossCombatLocked",
	"bossCombatWidth",
	"bossCombatHeight",
	"bossCombatPosition",
	"bossCombatFontName",
	"bossCombatFontSize",
	"bossCombatMonochrome",
	"bossCombatSlugRendering",
	"bossCombatOutline",
	"bossCombatAlign",
	"bossCombatColor",
	"bossCombatColorInactive",
	"bossCombatBackgroundColor",
	"bossCombatBackgroundColorInactive",
	"bossCombatBorderColor",
	"bossCombatBorderColorInactive",
	"bossCombatBorderSize",
	"bossCombatBorderOffset",
	"bossCombatBorderName",
	"bossCombatBackgroundName",
	"bossCombatInactive",
	"bossCombatTextFormat",
	"bossCombatHistoryAmount",
	"bossCombatHistoryResetConditions",
	"bossCombatHistoryTimeFormat",
	"bossCombatCustomText",

	-- Boss Stages
	"bossStagesDisabled",
	"bossStagesLocked",
	"bossStagesWidth",
	"bossStagesHeight",
	"bossStagesPosition",
	"bossStagesFontName",
	"bossStagesFontSize",
	"bossStagesMonochrome",
	"bossStagesSlugRendering",
	"bossStagesOutline",
	"bossStagesAlign",
	"bossStagesColor",
	"bossStagesColorInactive",
	"bossStagesBackgroundColor",
	"bossStagesBackgroundColorInactive",
	"bossStagesBorderColor",
	"bossStagesBorderColorInactive",
	"bossStagesBorderSize",
	"bossStagesBorderOffset",
	"bossStagesBorderName",
	"bossStagesBackgroundName",
	"bossStagesInactive",
	"bossStagesTextFormat",
	"bossStagesHistoryTimeFormat",
	"bossStagesCustomText",
}

-- LFGTimer
local lfgTimerSettingsToExport = {
	"soundChannel",
	"sound",

	-- Bar
	"width",
	"height",
	"texture",
	"fill",
	"barColor",
	"borderName",
	"borderColor",
	"borderSize",
	"borderOffset",
	"backgroundName",
	"backgroundColor",
	"backgroundEmptyOnly",

	-- Text
	"time",
	"fontName",
	"fontSize",
	"outline",
	"monochrome",
	"slugRendering",
	"fontColor",
	"textShadowColor",
	"align",
	"textOffsetX",
	"textOffsetY",
	"timeDecimals",

	-- Emphasize
	"emphasize",
	"emphasizeTime",
	"emphasizeBarColor",
	"emphasizeFontColor",
	"emphasizeFontSize",
	"emphasizeSound",

	-- Position
	"position",
}

-- Default Options
local encounterExportOptionsSettings = {}
local sharingExportOptionsSettings = {
	exportBarPositions = true,
	exportMessagePositions = true,
	exportCountdownPositions = true,
	exportBarSettings = true,
	exportMessageSettings = true,
	exportCountdownSettings = true,
	exportBarColors = true,
	exportMessageColors = true,
	exportCountdownColors = true,
	exportNameplateSettings = true,
	exportMythicPlusSettings = true,
	exportAurasPositions = true,
	exportAurasSounds = true,
	exportLFGTimerSettings = true,
	-- BattleRes, Auras settings, CombatTimer are deliberately left out: their default depends on whether
	-- the plugin is currently switched off. See IsExportSectionSelected().
}

local sharingImportOptionsSettings = {}

-- Import String Storage
local importStringOptions = {}
local importedTableData = nil

-------------------------------------------------------------------------------
-- Functions
--

local function getInstanceLabel(id)
	local raidName = GetRealZoneText(id)
	if raidName and raidName ~= "" then
		return raidName
	end
	BigWigs:Error('Missing instance name for ID: '..id..', Please report this to the BigWigs authors.')
    return tostring(id)
end

local function CopyTable(tbl)
	local copy = {}
	for key, value in next, tbl do
		if type(value) == "table" then
			copy[key] = CopyTable(value)
		else
			copy[key] = value
		end
	end
	return copy
end

local function exportProfileColorSettings(argsToExport)
	local export = {}
	local colorSettings = BigWigs:GetPlugin("Colors")
	for i = 1, #argsToExport do
		export[argsToExport[i]] = colorSettings.db.profile[argsToExport[i]]["BigWigs_Plugins_Colors"]["default"]
	end
	return export
end

local function exportProfileSettings(argsToExport, pluginProfile)
	local export = {}
	for i = 1, #argsToExport do
		export[argsToExport[i]] = pluginProfile[argsToExport[i]]
	end
	return export
end

-- A plugin can be switched off in its own settings whilst still being loaded.
local function isBattleResDisabled()
	local plugin = BigWigs:GetPlugin("BattleRes", true)
	return plugin and plugin.db.profile.disabled and true or false
end

-- Only the personal ("player") auras count: the "other" auras are disabled by default.
local function isAurasDisabled()
	local plugin = BigWigs:GetPlugin("Auras", true)
	return plugin and plugin.db.profile.player.disabled and true or false
end

local function hasAuraSoundsConfigured()
	local db = BigWigsLoader.db:GetNamespace("AuraSounds", true)
	return db and type(db.profile.sounds) == "table" and next(db.profile.sounds) and true or false
end

local function isCombatTimerDisabled()
	local db = BigWigsLoader.db:GetNamespace("CombatTimer", true)
	return db and db.profile.anyCombatDisabled and db.profile.bossCombatDisabled and db.profile.bossStagesDisabled and true or false
end

local pluginDisabledChecks = {
	exportBattleResSettings = isBattleResDisabled,
	exportAurasSettings = isAurasDisabled,
	exportCombatTimerSettings = isCombatTimerDisabled,
}

-- Exporting the settings of a switched off plugin also shares its disabled state, so those
-- sections start unticked and have to be ticked on purpose. Everything else starts ticked.
local function IsExportSectionSelected(key)
	local value = sharingExportOptionsSettings[key]
	if value == nil then
		local isDisabled = pluginDisabledChecks[key]
		return not (isDisabled and isDisabled())
	end
	return value
end

do
	local function GetExportString(requestAll)
		local exportOptions = {
			version = sharingVersion, -- :GetVersionString() contains more info than I prefer, using our own version within the plugin.
		}

		local barSettings = BigWigs:GetPlugin("Bars")
		local messageSettings = BigWigs:GetPlugin("Messages")
		local countdownSettings = BigWigs:GetPlugin("Countdown")

		if requestAll or sharingExportOptionsSettings.exportBarPositions then
			exportOptions["barPositions"] = exportProfileSettings(barPositionsToExport, barSettings.db.profile)
		end

		if requestAll or sharingExportOptionsSettings.exportMessagePositions then
			exportOptions["messagePositions"] = exportProfileSettings(messagePositionsToExport, messageSettings.db.profile)
		end

		if requestAll or sharingExportOptionsSettings.exportCountdownPositions then
			exportOptions["countdownPositions"] = exportProfileSettings(countdownPositionsToExport, countdownSettings.db.profile)
		end

		if requestAll or sharingExportOptionsSettings.exportBarSettings then
			exportOptions["barSettings"] = exportProfileSettings(barSettingsToExport, barSettings.db.profile)
		end

		if requestAll or sharingExportOptionsSettings.exportMessageSettings then
			exportOptions["messageSettings"] = exportProfileSettings(messageSettingsToExport, messageSettings.db.profile)
		end

		if requestAll or sharingExportOptionsSettings.exportCountdownSettings then
			exportOptions["countdownSettings"] = exportProfileSettings(countdownSettingsToExport, countdownSettings.db.profile)
		end

		if requestAll or sharingExportOptionsSettings.exportMessageColors then
			exportOptions["messageColors"] = exportProfileColorSettings(messageColorsToExport)
		end

		if requestAll or sharingExportOptionsSettings.exportBarColors then
			exportOptions["barColors"] = exportProfileColorSettings(barColorsToExport)
		end

		if requestAll or sharingExportOptionsSettings.exportCountdownColors then
			exportOptions["countdownColors"] = exportProfileSettings(countdownColorsToExport, countdownSettings.db.profile) -- Not part of color plugin
		end

		if requestAll or sharingExportOptionsSettings.exportNameplateSettings then
			local nameplateSettings = BigWigs:GetPlugin("Nameplates", true)
			if nameplateSettings then
				exportOptions["nameplateSettings"] = exportProfileSettings(nameplateSettingsToExport, nameplateSettings.db.profile)
			end
		end

		if requestAll or sharingExportOptionsSettings.exportMythicPlusSettings then
			local db = BigWigsLoader.db:GetNamespace("MythicPlus", true)
			if db then
				exportOptions["mythicPlusSettings"] = exportProfileSettings(mythicPlusSettingsToExport, db.profile)
			end
		end

		if requestAll or IsExportSectionSelected("exportBattleResSettings") then
			local plugin = BigWigs:GetPlugin("BattleRes", true)
			if plugin then
				exportOptions["battleResSettings"] = exportProfileSettings(battleResSettingsToExport, plugin.db.profile)
			end
		end

		if requestAll or sharingExportOptionsSettings.exportAurasPositions then
			local plugin = BigWigs:GetPlugin("Auras", true)
			if plugin then
				exportOptions["aurasPositions"] = {
					player = exportProfileSettings(aurasPositionSettingsToExport, plugin.db.profile.player),
					other = exportProfileSettings(aurasPositionSettingsToExport, plugin.db.profile.other),
				}
			end
		end

		if requestAll or IsExportSectionSelected("exportAurasSettings") then
			local plugin = BigWigs:GetPlugin("Auras", true)
			if plugin then
				local export = exportProfileSettings(aurasSettingsToExport, plugin.db.profile)
				export.player = exportProfileSettings(aurasUnitSettingsToExport, plugin.db.profile.player)
				export.other = exportProfileSettings(aurasUnitSettingsToExport, plugin.db.profile.other)
				exportOptions["aurasSettings"] = export
			end
		end

		-- Never export an empty list, it would wipe the importer's sounds
		if (requestAll or sharingExportOptionsSettings.exportAurasSounds) and hasAuraSoundsConfigured() then
			local db = BigWigsLoader.db:GetNamespace("AuraSounds", true)
			exportOptions["aurasSounds"] = db.profile.sounds
		end

		if requestAll or IsExportSectionSelected("exportCombatTimerSettings") then
			local db = BigWigsLoader.db:GetNamespace("CombatTimer", true)
			if db then
				exportOptions["combatTimerSettings"] = exportProfileSettings(combatTimerSettingsToExport, db.profile)
			end
		end

		if requestAll or sharingExportOptionsSettings.exportLFGTimerSettings then
			local db = BigWigsLoader.db:GetNamespace("LFGTimer", true)
			if db then
				exportOptions["lfgTimerSettings"] = exportProfileSettings(lfgTimerSettingsToExport, db.profile)
			end
		end

		local serialized = C_EncodingUtil.SerializeCBOR(exportOptions)
		local compressed = C_EncodingUtil.CompressString(serialized, 0) -- Enum.CompressionMethod.Deflate = 0
		local encoded = C_EncodingUtil.EncodeBase64(compressed)
		return sharingVersion..":"..encoded
	end
	local _, addonTable = ...
	addonTable.GetExportString = function(requestAll) return GetExportString(requestAll) end
end

do
	local function GetSelectedEncounterExportsFromOptions()
		local exportSelections = {}
		for key, value in pairs(encounterExportOptionsSettings) do
			if value == true then
				exportSelections[key] = true
			end
		end
		return exportSelections
	end

	local function GetSelectedEncounterExports(includeRaids, includeSeasonalDungeons, includeExpansionDungeons)
		local exportSelections = {}

		if includeRaids then
			for key, value in pairs(BigWigsLoader.zoneTbl) do
				if key > 0 and value == BigWigsLoader.currentExpansion.name then
					exportSelections[key] = true
				end
			end
		end

		if includeSeasonalDungeons then
			for key in pairs(BigWigsLoader.currentExpansion.currentSeason) do
				exportSelections[key] = true
			end
		end

		if includeExpansionDungeons then
			for key, value in pairs(BigWigsLoader.zoneTbl) do
				if value == BigWigsLoader.currentExpansion.littleWigsName then
					exportSelections[key] = true
				end
			end
		end

		return exportSelections
	end

	local function GetEncounterExportString(selectedEncounters)
		local exportOptions = {
			version = bossSharingVersion,
			bossExport = true,
			exportTable = {}
		}

		local colorModule = BigWigs:GetPlugin("Colors")
		local soundModule = BigWigs:GetPlugin("Sounds")

		for k in pairs(selectedEncounters) do
			BigWigsLoader:LoadZone(k)
			local modules = BigWigs:GetBossModulesForInstanceID(k)
			if modules then
				exportOptions.exportTable[k] = {}
				local instanceSettings = exportOptions.exportTable[k]
				for _, module in ipairs(modules) do
					-- Flags
					if module.db and module.db.profile and module.db.profile.toggles then
						instanceSettings[module.name] = CopyTable(instanceSettings[module.name] or {})
						instanceSettings[module.name].flags = module.db.profile.toggles
					else
						error(("Module %s does not have a db.profile table."):format(module.name))
					end

					-- Renames
					if module.db and module.db.profile and module.db.profile.renames then
						instanceSettings[module.name] = CopyTable(instanceSettings[module.name] or {})
						instanceSettings[module.name].renames = module.db.profile.renames
					end

					-- Colors
					for colorSettingName, savedModules in pairs(colorModule.db.profile) do
						for colorSettingsModuleName, settings in pairs(savedModules) do
							if colorSettingsModuleName == module.name then
								instanceSettings[module.name].colors = CopyTable(instanceSettings[module.name].colors or {})
								instanceSettings[module.name].colors[colorSettingName] = settings
								break
							end
						end
					end

					-- Aura Settings
					if module.db and module.db.profile and module.db.profile.auras then
						instanceSettings[module.name] = CopyTable(instanceSettings[module.name] or {})
						instanceSettings[module.name].auras = module.db.profile.auras
					end

					-- Sounds
					for soundSettingName, savedSoundModules in pairs(soundModule.db.profile) do
						for soundSettingsModuleName, settings in pairs(savedSoundModules) do
							if soundSettingsModuleName == module.name then
								instanceSettings[module.name].sounds = CopyTable(instanceSettings[module.name].sounds or {})
								instanceSettings[module.name].sounds[soundSettingName] = settings
								break
							end
						end
					end
				end
			end
		end

		local serialized = C_EncodingUtil.SerializeCBOR(exportOptions)
		local compressed = C_EncodingUtil.CompressString(serialized, 0) -- Enum.CompressionMethod.Deflate = 0
		local encoded = C_EncodingUtil.EncodeBase64(compressed)
		return bossSharingVersion..":"..encoded
	end
	local _, addonTable = ...
	addonTable.GetSelectedEncounterExportString = function()
		return GetEncounterExportString(GetSelectedEncounterExportsFromOptions())
	end
	addonTable.RequestEncounterExportString = function(includeRaids, includeSeasonalDungeons, includeExpansionDungeons, callback)
		local selectedEncounters = GetSelectedEncounterExports(includeRaids, includeSeasonalDungeons, includeExpansionDungeons)
		local exportInstanceQueue = {}
		for instanceID in pairs(selectedEncounters) do
			table.insert(exportInstanceQueue, instanceID)
		end

		local timer
		local function finalizeRequest()
			if timer then
				timer:Cancel()
			end
			callback(GetEncounterExportString(selectedEncounters))
		end

		local function LoadExportInstanceLoop()
			local nextInstanceID = table.remove(exportInstanceQueue)
			if not nextInstanceID then
				return finalizeRequest()
			end
			BigWigsLoader:LoadZone(nextInstanceID)
		end

		timer = BigWigsLoader.CTimerNewTicker(0, LoadExportInstanceLoop)
	end
	addonTable.GetEncounterExportString = function(includeRaids, includeSeasonalDungeons, includeExpansionDungeons)
		return GetEncounterExportString(GetSelectedEncounterExports(includeRaids, includeSeasonalDungeons, includeExpansionDungeons))
	end
end

local function isImportStringAvailable()
	return not not importedTableData
end

local function IsOptionInString(key)
	if importStringOptions[key] then
		return true
	end
	return false
end

local function IsBossImport()
	return importStringOptions.bossExport
end

local function IsOptionGroupAvailable(group)
	if group == "bars" then
		if IsOptionInString("barPositions") or IsOptionInString("barSettings") or IsOptionInString("barColors") then
			return true
		end
	end
	if group == "messages" then
		if IsOptionInString("messagePositions") or IsOptionInString("messageSettings") or IsOptionInString("messageColors") then
			return true
		end
	end
	if group == "countdown" then
		if IsOptionInString("countdownPositions") or IsOptionInString("countdownSettings") or IsOptionInString("countdownColors") then
			return true
		end
	end
	if group == "other" then
		if IsOptionInString("nameplateSettings") or IsOptionInString("mythicPlusSettings")
		or IsOptionInString("battleResSettings") or IsOptionInString("combatTimerSettings")
		or IsOptionInString("lfgTimerSettings") then
			return true
		end
	end
	if group == "auras" then
		if IsOptionInString("aurasPositions") or IsOptionInString("aurasSettings") or IsOptionInString("aurasSounds") then
			return true
		end
	end
	if group == "any" then
		if IsOptionGroupAvailable("bars") or IsOptionGroupAvailable("messages") or IsOptionGroupAvailable("countdown") or IsOptionGroupAvailable("auras") or IsOptionGroupAvailable("other") then
			return true
		end
	end
	return false
end

do
	local _, addonTable = ...

	local function setupBossOptions(exportOptions)
		local instances = {}
		for instanceID, modules in pairs(exportOptions.exportTable) do
			instances[instanceID] = getInstanceLabel(instanceID)
		end

		local options = {}
		for k, v in pairs(BigWigsLoader.zoneTbl) do
			if v == BigWigsLoader.currentExpansion.name and instances[k] then
				options.raids = options.raids or {
					type = "multiselect",
					name = L.raids_section,
					values = {},
					order = 10,
				}
				options.raids.values[k] = instances[k]
			end
		end

		for k, v in pairs(BigWigsLoader.currentExpansion.currentSeason) do
			if instances[k] then
				options.seasonaldungeons = options.seasonaldungeons or {
					type = "multiselect",
					name = L.seasonal_dungeons_section,
					values = {},
					order = 20,
				}
				options.seasonaldungeons.values[k] = instances[k]
			end
		end

		for k, v in pairs(BigWigsLoader.zoneTbl) do
			if v == BigWigsLoader.currentExpansion.littleWigsName and instances[k] then
				options.expansiondungeons = options.expansiondungeons or {
					type = "multiselect",
					name = L.expansion_dungeons_section,
					values = {},
					order = 30,
				}
				options.expansiondungeons.values[k] = instances[k]
			end
		end

		addonTable.sharingOptions.importSection.args.bossSettings.args = options
	end

	local function PreProcess(data)
		importedTableData = data
		for k in next, data do
			importStringOptions[k] = true
		end
		-- An empty list of custom aura sounds would wipe the importer's sounds, treat it as not being in the string
		if type(data.aurasSounds) ~= "table" or not next(data.aurasSounds) then
			importStringOptions.aurasSounds = nil
		end
		if data.bossExport then
			setupBossOptions(data)
		end
		return true
	end

	--- Decodes and stores an import string
	-- When an import string is passed to this function, it will decode the string
	-- and store the data in the importStringOptions table.
	-- Afterwards you can call :SaveData to save the data to the BigWigs profile.
	-- @param string The import string to decode.
	-- @return True if the import string was successfully decoded
	function sharingModule:DecodeImportString(string)
		if type(string) ~= "string" then return end
		importStringOptions = {}
		importedTableData = nil
		sharingImportOptionsSettings = {}

		local versionPlain, importData = string:match("^(%w+):(.+)$")
		if (versionPlain ~= sharingVersion and versionPlain ~= bossSharingVersion) then return end
		local decodedForPrint = C_EncodingUtil.DecodeBase64(importData)
		if not decodedForPrint then return end
		local decompressed = C_EncodingUtil.DecompressString(decodedForPrint, 0) -- Enum.CompressionMethod.Deflate = 0
		if not decompressed then return end
		local data = C_EncodingUtil.DeserializeCBOR(decompressed)
		if not data then return end
		local expectedVersion = data.bossExport and bossSharingVersion or sharingVersion
		if versionPlain ~= expectedVersion then return end -- version prefix does not match expected version
		if data.version ~= expectedVersion then return end -- encoded version does not match expected version
		local importSucceeded = PreProcess(data)
		return importSucceeded
	end
end


do
	local comma = (GetLocale() == "zhTW" or GetLocale() == "zhCN") and "，" or ", "
	local function SaveImportedGeneralSettings(tableData, successCallback)
		local data = tableData
		local chatMessages = {}
		local barPlugin = BigWigs:GetPlugin("Bars")
		local messageplugin = BigWigs:GetPlugin("Messages")
		local countdownPlugin = BigWigs:GetPlugin("Countdown")
		local colorplugin = BigWigs:GetPlugin("Colors")

		-- Colors are stored for each plugin/module (e.g. BigWigs_Plugins_Colors for the defaults, BigWigs_Bosses_* for bosses)
		-- We only want to modify the defaults with these imports right now.
		local function importColorSettings(sharingOptionKey, dataKey, settingsToExport, plugin, chatMessageToPrint)
			if sharingImportOptionsSettings[sharingOptionKey] and data[dataKey] then
				for i = 1, #settingsToExport do
					plugin.db.profile[settingsToExport[i]]["BigWigs_Plugins_Colors"]["default"] = nil -- Reset defaults only
				end
				for k, v in pairs(data[dataKey]) do
					plugin.db.profile[k]["BigWigs_Plugins_Colors"]["default"] = v
				end
				table.insert(chatMessages, chatMessageToPrint)
			end
		end

		local function importSettings(sharingOptionKey, dataKey, settingsToImport, plugin, chatMessageToPrint)
			if sharingImportOptionsSettings[sharingOptionKey] and data[dataKey] then
				for i = 1, #settingsToImport do -- Only import settings that match entries in our table
					local nameOfSetting = settingsToImport[i]
					local value = data[dataKey][nameOfSetting]
					if type(value) ~= "nil" then -- We need to store values set to false
						plugin.db.profile[nameOfSetting] = value
					end
				end
				table.insert(chatMessages, chatMessageToPrint)
			end
		end

		-- The Auras plugin nests most of its settings in a "player" and "other" table.
		-- We import every setting individually to leave the tables the plugin validates in place.
		local function importAurasPositions(sharingOptionKey, dataKey, plugin, chatMessageToPrint)
			if sharingImportOptionsSettings[sharingOptionKey] and type(data[dataKey]) == "table" then
				local profile = plugin.db.profile
				for _, unitType in next, {"player", "other"} do
					local unitSettings = data[dataKey][unitType]
					if type(unitSettings) == "table" then
						for i = 1, #aurasPositionSettingsToExport do
							local nameOfSetting = aurasPositionSettingsToExport[i]
							local value = unitSettings[nameOfSetting]
							if type(value) ~= "nil" then
								profile[unitType][nameOfSetting] = value
							end
						end
					end
				end
				table.insert(chatMessages, chatMessageToPrint)
			end
		end

		local function importAurasSettings(sharingOptionKey, dataKey, plugin, chatMessageToPrint)
			if sharingImportOptionsSettings[sharingOptionKey] and type(data[dataKey]) == "table" then
				local profile = plugin.db.profile
				for i = 1, #aurasSettingsToExport do
					local nameOfSetting = aurasSettingsToExport[i]
					local value = data[dataKey][nameOfSetting]
					if type(value) ~= "nil" then -- We need to store values set to false
						profile[nameOfSetting] = value
					end
				end
				for _, unitType in next, {"player", "other"} do
					local unitSettings = data[dataKey][unitType]
					if type(unitSettings) == "table" then
						for i = 1, #aurasUnitSettingsToExport do
							local nameOfSetting = aurasUnitSettingsToExport[i]
							local value = unitSettings[nameOfSetting]
							if type(value) ~= "nil" then
								profile[unitType][nameOfSetting] = value
							end
						end
					end
				end
				table.insert(chatMessages, chatMessageToPrint)
			end
		end

		importSettings("importBarPositions", "barPositions", barPositionsToExport, barPlugin, L.imported_bar_positions)
		importSettings("importBarSettings", "barSettings", barSettingsToExport, barPlugin, L.imported_bar_settings)
		importColorSettings("importBarColors", "barColors", barColorsToExport, colorplugin, L.imported_bar_colors)
		importSettings("importMessagePositions", "messagePositions", messagePositionsToExport, messageplugin, L.imported_message_positions)
		importSettings("importMessageSettings", "messageSettings", messageSettingsToExport, messageplugin, L.imported_message_settings)
		importColorSettings("importMessageColors", "messageColors", messageColorsToExport, colorplugin, L.imported_message_colors)
		importSettings("importCountdownPositions", "countdownPositions", countdownPositionsToExport, countdownPlugin, L.imported_countdown_position)
		importSettings("importCountdownSettings", "countdownSettings", countdownSettingsToExport, countdownPlugin, L.imported_countdown_settings)
		importSettings("importCountdownColors", "countdownColors", countdownColorsToExport, countdownPlugin, L.imported_countdown_color) -- Not part of color plugin
		do
			local nameplatePlugin = BigWigs:GetPlugin("Nameplates", true)
			if nameplatePlugin then
				importSettings("importNameplateSettings", "nameplateSettings", nameplateSettingsToExport, nameplatePlugin, L.imported_nameplate_settings)
			end
		end
		do
			local db = BigWigsLoader.db:GetNamespace("MythicPlus", true)
			if db then
				importSettings("importMythicPlusSettings", "mythicPlusSettings", mythicPlusSettingsToExport, {db = db}, L.imported_mythicplus_settings)
			end
		end
		do
			local plugin = BigWigs:GetPlugin("BattleRes", true)
			if plugin then
				importSettings("importBattleResSettings", "battleResSettings", battleResSettingsToExport, plugin, L.imported_battleres_settings)
			end
		end
		do
			local plugin = BigWigs:GetPlugin("Auras", true)
			if plugin then
				importAurasPositions("importAurasPositions", "aurasPositions", plugin, L.imported_auras_positions)
				importAurasSettings("importAurasSettings", "aurasSettings", plugin, L.imported_auras_settings)
			end
		end
		do
			-- Replaces the full list, the AuraSounds module validates every entry on BigWigs_ProfileUpdate
			local db = BigWigsLoader.db:GetNamespace("AuraSounds", true)
			if db and sharingImportOptionsSettings.importAurasSounds and type(data.aurasSounds) == "table" and next(data.aurasSounds) then
				db.profile.sounds = CopyTable(data.aurasSounds)
				table.insert(chatMessages, L.imported_auras_sounds)
			end
		end
		do
			local db = BigWigsLoader.db:GetNamespace("CombatTimer", true)
			if db then
				importSettings("importCombatTimerSettings", "combatTimerSettings", combatTimerSettingsToExport, {db = db}, L.imported_combattimer_settings)
			end
		end
		do
			local db = BigWigsLoader.db:GetNamespace("LFGTimer", true)
			if db then
				importSettings("importLFGTimerSettings", "lfgTimerSettings", lfgTimerSettingsToExport, {db = db}, L.imported_lfgtimer_settings)
			end
		end

		if #chatMessages == 0 then
			BigWigs:Print(L.no_import_message)
			if successCallback then
				successCallback(true)
			end
			return
		end

		BigWigs:SendMessage("BigWigs_ProfileUpdate")
		local importMessage = L.import_success:format(table.concat(chatMessages, comma))
		BigWigs:Print(importMessage)
		if successCallback then
			successCallback(true)
		end
	end

	local function SaveImportedBossSettings(tableData, successCallback)
		local data = tableData
		local chatMessages = {}
		local soundModule = BigWigs:GetPlugin("Sounds", true)
		local colorModule = BigWigs:GetPlugin("Colors", true)

		local function ImportAuras(auraSoundSettings, module)
			if module then
				if module.db and module.db.profile and module.db.profile.auras then
					for key, value in pairs(module.db.profile.auras) do
						if auraSoundSettings and auraSoundSettings[key] then
							module.db.profile.auras[key] = auraSoundSettings[key]
						else -- wipe to set default
							module.db.profile.auras[key] = nil
						end
					end
				end
			end
		end

		local function ImportFlags(flagSettings, module)
			if module then
				if module.db and module.db.profile and module.db.profile.toggles then
					for key, value in pairs(module.db.profile.toggles) do
						if flagSettings and flagSettings[key] then
							module.db.profile.toggles[key] = flagSettings[key]
						else -- wipe to set default
							module.db.profile.toggles[key] = nil
						end
					end
				end
			end
		end

		local function ImportRenames(renameSettings, module)
			if module then
				if module.db and module.db.profile and module.db.profile.renames then
					for renamesKey, renamesTable in next, renameSettings do
						if module:IsRenameAvailable(renamesKey) and type(renamesTable) == "table" and #renamesTable == module:GetRenameCount(renamesKey) then
							for renameCount = 1, module:GetRenameCount(renamesKey) do
								local renameType = type(renamesTable[renameCount])
								if renameType == "string" or renameType == "number" then
									module.db.profile.renames[renamesKey][renameCount] = renamesTable[renameCount]
								end
							end
						end
					end
				end
			end
		end

		local function ImportColors(colorSettings, moduleName)
			if not colorModule then return end
			local cDB = colorModule.db.profile
			for colorSettingName in next, cDB do
				for k in next, cDB[colorSettingName][moduleName] do
					if colorSettings and colorSettings[colorSettingName] and colorSettings[colorSettingName][k] then
						cDB[colorSettingName][moduleName][k] = CopyTable(colorSettings[colorSettingName][k])
					else -- wipe to set default
						cDB[colorSettingName][moduleName][k] = nil
					end
				end
			end
		end

		local function ImportSounds(soundSettings, moduleName)
			if not soundModule then return end

			local sDB = soundModule.db.profile
			for soundSettingName in next, sDB do
				if soundSettings and soundSettings[soundSettingName] then
					sDB[soundSettingName][moduleName] = CopyTable(soundSettings[soundSettingName])
				else -- wipe to set default
					sDB[soundSettingName][moduleName] = nil
				end
			end
		end

		local importInstanceQueue = {}
		for instanceID, modules in pairs(data.exportTable) do
			if sharingImportOptionsSettings[instanceID] then
				table.insert(importInstanceQueue, instanceID)
			end
		end

		local timer
		local finalizeImport = function()
			if timer then
				timer:Cancel()
			end
			importingInstances = false
			if #chatMessages == 0 then
				BigWigs:Print(L.no_import_message)
				if successCallback then
					successCallback(true)
				end
				return
			end

			BigWigs:SendMessage("BigWigs_ProfileUpdate")
			local importMessage = L.import_success:format(table.concat(chatMessages, comma))
			BigWigs:Print(importMessage)
			if successCallback then
				successCallback(true)
			end
		end

		local function ImportInstanceLoop()
			local nextInstanceID = table.remove(importInstanceQueue)
			if not nextInstanceID then
				return finalizeImport()
			end
			BigWigsLoader:LoadZone(nextInstanceID)
			local modules = data.exportTable[nextInstanceID]
			for moduleName, settings in pairs(modules) do
				local module = BigWigs:GetBossModule(moduleName:sub(16))
				if module and module:IsZoneID(nextInstanceID) then
					ImportFlags(settings.flags, module)
					ImportRenames(settings.renames, module)
					ImportAuras(settings.auras, module)

					ImportColors(settings.colors, moduleName)
					ImportSounds(settings.sounds, moduleName)

					BigWigs:SendMessage("BigWigs_RefreshAuraSounds", module)
				end
			end
			table.insert(chatMessages, getInstanceLabel(nextInstanceID))
		end
		importingInstances = true
		timer = BigWigsLoader.CTimerNewTicker(0, ImportInstanceLoop)
	end

	--- Saves the currently loaded import string to the BigWigs profile.
	-- After importing a string with :DecodeImportString, this function
	-- will save the data to the BigWigs profile.
	function sharingModule:SaveData(successCallback)
		if not importedTableData then
			BigWigs:Print(L.no_string_available)
			if successCallback then
				successCallback(true)
			end
			return
		end

		if IsBossImport() then
			SaveImportedBossSettings(importedTableData, successCallback)
		else
			SaveImportedGeneralSettings(importedTableData, successCallback)
		end
	end

	local function ImportStringFromAddOn(string, successCallback)
		sharingModule:DecodeImportString(string)
		sharingImportOptionsSettings.importString = string
		if IsOptionInString("barPositions") then
			sharingImportOptionsSettings.importBarPositions = true
		end
		if IsOptionInString("barSettings") then
			sharingImportOptionsSettings.importBarSettings = true
		end
		if IsOptionInString("barColors") then
			sharingImportOptionsSettings.importBarColors = true
		end
		if IsOptionInString("messagePositions") then
			sharingImportOptionsSettings.importMessagePositions = true
		end
		if IsOptionInString("messageSettings") then
			sharingImportOptionsSettings.importMessageSettings = true
		end
		if IsOptionInString("messageColors") then
			sharingImportOptionsSettings.importMessageColors = true
		end
		if IsOptionInString("countdownPositions") then
			sharingImportOptionsSettings.importCountdownPositions = true
		end
		if IsOptionInString("countdownSettings") then
			sharingImportOptionsSettings.importCountdownSettings = true
		end
		if IsOptionInString("countdownColors") then
			sharingImportOptionsSettings.importCountdownColors = true
		end
		if IsOptionInString("nameplateSettings") then
			sharingImportOptionsSettings.importNameplateSettings = true
		end
		if IsOptionInString("mythicPlusSettings") then
			sharingImportOptionsSettings.importMythicPlusSettings = true
		end
		if IsOptionInString("battleResSettings") then
			sharingImportOptionsSettings.importBattleResSettings = true
		end
		if IsOptionInString("aurasPositions") then
			sharingImportOptionsSettings.importAurasPositions = true
		end
		if IsOptionInString("aurasSettings") then
			sharingImportOptionsSettings.importAurasSettings = true
		end
		if IsOptionInString("aurasSounds") then
			sharingImportOptionsSettings.importAurasSounds = true
		end
		if IsOptionInString("combatTimerSettings") then
			sharingImportOptionsSettings.importCombatTimerSettings = true
		end
		if IsOptionInString("lfgTimerSettings") then
			sharingImportOptionsSettings.importLFGTimerSettings = true
		end
		if IsBossImport() then
			for instanceID in next, importedTableData.exportTable do
				sharingImportOptionsSettings[instanceID] = true
			end
		end
		sharingModule:SaveData(successCallback)
	end
	local _, addonTable = ...
	addonTable.SaveImportStringDataFromAddOn = ImportStringFromAddOn
end

--------------------------------------------------------------------------------
-- Options
--

local addonTable
do
	local _
	_, addonTable = ...
end

local function colourDisabled(name, isDisabled)
	if isDisabled then
		return "|cFFFF0000" .. name .. "|r"
	end
	return name
end

local function confirmDisabled(warning, name, isDisabled, value)
	if value and isDisabled then
		return warning:format(name)
	end
end

local function willImportDisableBattleRes()
	local data = importedTableData and importedTableData.battleResSettings
	return data and data.disabled and true or false
end

local function willImportDisableAuras()
	local data = importedTableData and importedTableData.aurasSettings
	return type(data) == "table" and type(data.player) == "table" and data.player.disabled and true or false
end

local function willImportDisableCombatTimer()
	local data = importedTableData and importedTableData.combatTimerSettings
	return data and data.anyCombatDisabled and data.bossCombatDisabled and data.bossStagesDisabled and true or false
end

local sharingOptions = {
	importSection = {
		type="group",
		name = L.import,
		order = 5,
		get = function(i) return sharingImportOptionsSettings[i[#i]] end,
		set = function(i, value) sharingImportOptionsSettings[i[#i]] = value end,
		args = {
			importStringInfo = {
				type = "description",
				name = L.import_info,
				order = 1,
				width = "full",
			},
			importString = {
				type = "input",
				multiline = 5,
				name = L.import_string,
				desc = L.import_string_desc,
				order = 2,
				width = "full",
				set = function(i, value)
					sharingModule:DecodeImportString(value)
					sharingImportOptionsSettings[i[#i]] = value
				end,
				get = function(i) return sharingImportOptionsSettings[i[#i]] end,
				setOnChange = true,
			},
			importInfo = {
				type = "description",
				name = function() return (IsOptionGroupAvailable("any") or IsBossImport()) and L.import_info_active or L.import_info_none end,
				order = 4.5,
				hidden = function() return not isImportStringAvailable() and not sharingImportOptionsSettings["importString"] end,
				width = "full",
			},
			bars = {
				type = "group",
				name = L.BAR,
				inline = true,
				order = 5,
				hidden = function() return (not isImportStringAvailable() or not IsOptionGroupAvailable("bars")) end,
				args = {
					importBarPositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_import_bars_desc,
						order = 1,
						width = 1,
						disabled = function() return not IsOptionInString("barPositions") end,
					},
					importBarSettings = {
						type = "toggle",
						name = L.settings,
						desc = L.settings_import_bars_desc,
						order = 5,
						width = 1,
						disabled = function() return not IsOptionInString("barSettings") end,
					},
					importBarColors = {
						type = "toggle",
						name = L.colors,
						desc = L.colors_import_bars_desc,
						order = 10,
						width = 1,
						disabled = function() return not IsOptionInString("barColors") end,
					},
				},
			},
			messages = {
				type = "group",
				name = L.MESSAGE,
				inline = true,
				order = 10,
				hidden = function() return (not isImportStringAvailable() or not IsOptionGroupAvailable("messages")) end,
				args = {
					importMessagePositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_import_messages_desc,
						order = 1,
						width = 1,
						disabled = function() return not IsOptionInString("messagePositions") end,
					},
					importMessageSettings = {
						type = "toggle",
						name =	L.settings,
						desc = L.settings_import_messages_desc,
						order = 5,
						width = 1,
						disabled = function() return not IsOptionInString("messageSettings") end,
					},
					importMessageColors = {
						type = "toggle",
						name = L.colors,
						desc = L.colors_import_messages_desc,
						order = 10,
						width = 1,
						disabled = function() return not IsOptionInString("messageColors") end,
					},
				},
			},
			countdown = {
				type = "group",
				name = L.COUNTDOWN,
				inline = true,
				order = 15,
				hidden = function() return (not isImportStringAvailable() or not IsOptionGroupAvailable("countdown")) end,
				args = {
					importCountdownPositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_import_countdown_desc,
						order = 1,
						width = 1,
						disabled = function() return not IsOptionInString("countdownPositions") end,
					},
					importCountdownSettings = {
						type = "toggle",
						name =	L.settings,
						desc = L.settings_import_countdown_desc,
						order = 5,
						width = 1,
						disabled = function() return not IsOptionInString("countdownSettings") end,
					},
					importCountdownColors = {
						type = "toggle",
						name = L.colors,
						desc = L.color_import_countdown_desc,
						order = 10,
						width = 1,
						disabled = function() return not IsOptionInString("countdownColors") end,
					},
				},
			},
			otherSettings = {
				type = "group",
				name = L.tools,
				inline = true,
				order = 20,
				hidden = function() return (not isImportStringAvailable() or not IsOptionGroupAvailable("other")) end,
				args = {
					importNameplateSettings = {
						type = "toggle",
						name = L.NAMEPLATE,
						desc = L.nameplate_settings_import_desc,
						order = 1,
						width = 1,
						disabled = function() return not IsOptionInString("nameplateSettings") or not BigWigs:GetPlugin("Nameplates", true) end,
						hidden = function() return not BigWigs:GetPlugin("Nameplates", true) end,
					},
					importMythicPlusSettings = {
						type = "toggle",
						name = L.keystoneModuleName,
						desc = L.mythicplus_settings_import_desc,
						order = 2,
						width = 1,
						disabled = function() return not IsOptionInString("mythicPlusSettings") or not BigWigsLoader.db:GetNamespace("MythicPlus", true) end,
					},
					importBattleResSettings = {
						type = "toggle",
						name = function() return colourDisabled(L.battleResTitle, willImportDisableBattleRes()) end,
						desc = L.battleres_settings_import_desc,
						order = 3,
						width = 1,
						disabled = function() return not IsOptionInString("battleResSettings") or not BigWigs:GetPlugin("BattleRes", true) end,
						confirm = function(_, value) return confirmDisabled(L.confirm_import_disabled_plugin, L.battleResTitle, willImportDisableBattleRes(), value) end,
					},
					importCombatTimerSettings = {
						type = "toggle",
						name = function() return colourDisabled(L.combatTimerTitle, willImportDisableCombatTimer()) end,
						desc = L.combattimer_settings_import_desc,
						order = 5,
						width = 1,
						disabled = function() return not IsOptionInString("combatTimerSettings") or not BigWigsLoader.db:GetNamespace("CombatTimer", true) end,
						confirm = function(_, value) return confirmDisabled(L.confirm_import_disabled_plugin, L.combatTimerTitle, willImportDisableCombatTimer(), value) end,
					},
					importLFGTimerSettings = {
						type = "toggle",
						name = L.lfgTimerTitle,
						desc = L.lfgtimer_settings_import_desc,
						order = 6,
						width = 1,
						disabled = function() return not IsOptionInString("lfgTimerSettings") or not BigWigsLoader.db:GetNamespace("LFGTimer", true) end,
					},
				},
			},
			auras = {
				type = "group",
				name = L.auras,
				inline = true,
				order = 17,
				hidden = function() return (not isImportStringAvailable() or not IsOptionGroupAvailable("auras")) end,
				args = {
					importAurasPositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_import_auras_desc,
						order = 1,
						width = 1,
						disabled = function() return not IsOptionInString("aurasPositions") or not BigWigs:GetPlugin("Auras", true) end,
					},
					importAurasSettings = {
						type = "toggle",
						name = function() return colourDisabled(L.settings, willImportDisableAuras()) end,
						desc = L.settings_import_auras_desc,
						order = 5,
						width = 1,
						disabled = function() return not IsOptionInString("aurasSettings") or not BigWigs:GetPlugin("Auras", true) end,
						confirm = function(_, value) return confirmDisabled(L.confirm_import_disabled_plugin, L.auras, willImportDisableAuras(), value) end,
					},
					importAurasSounds = {
						type = "toggle",
						name = L.auras_custom_sounds,
						desc = L.auras_custom_sounds_import_desc,
						order = 10,
						width = 1,
						disabled = function() return not IsOptionInString("aurasSounds") or not BigWigsLoader.db:GetNamespace("AuraSounds", true) end,
					},
				},
			},
			bossSettings = {
				type = "group",
				name = L.encounter_settings,
				inline = true,
				order = 25,
				hidden = function() return (not isImportStringAvailable() or not IsBossImport()) end,

				get = function(i, key) return sharingImportOptionsSettings[key] end,
				set = function(i, key, value) sharingImportOptionsSettings[key] = value end,
				args = {
					-- Filled up with boss settings by the import field
				},
			},
			acceptImportButton = {
				type = "execute",
				name = L.import,
				order = 100,
				width = "full",
				func = function()
					sharingModule:SaveData()
				end,
				hidden = function()
					return (not isImportStringAvailable() and not IsOptionGroupAvailable("any"))
				end,
				disabled = function()
					if importingInstances then return true end
					local isSomethingSelected = false
					for k, v in pairs(sharingImportOptionsSettings) do
						if k ~= "importString" and v then
							isSomethingSelected = true
							break
						end
					end
					return not isSomethingSelected
				end,
				confirm = function()
					local profileName = BigWigsLoader.db:GetCurrentProfile()
					return L.confirm_import:format(profileName)
				end,
			},
		},
	},
	exportCoreSection = {
		type="group",
		name = L.export_core,
		order = 10,
		get = function(i) return sharingExportOptionsSettings[i[#i]] end,
		set = function(i, value) sharingExportOptionsSettings[i[#i]] = value end,
		args = {
			exportInfo = {
				type = "description",
				name = L.export_info,
				order = 1,
				width = "full",
			},
			bars = {
				type = "group",
				name = L.BAR,
				inline = true,
				order = 2,
				args = {
					exportBarPositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_export_bars_desc,
						order = 1,
						width = 1,
					},
					exportBarSettings = {
						type = "toggle",
						name = L.settings,
						desc = L.settings_export_bars_desc,
						order = 5,
						width = 1,
					},
					exportBarColors = {
						type = "toggle",
						name = L.colors,
						desc = L.colors_export_bars_desc,
						order = 10,
						width = 1,
					},
				},
			},
			messages = {
				type = "group",
				name = L.MESSAGE,
				inline = true,
				order = 10,
				args = {
					exportMessagePositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_export_messages_desc,
						order = 1,
						width = 1,
					},
					exportMessageSettings = {
						type = "toggle",
						name = L.settings,
						desc = L.settings_export_messages_desc,
						order = 5,
						width = 1,
					},
					exportMessageColors = {
						type = "toggle",
						name = L.colors,
						desc = L.colors_export_messages_desc,
						order = 10,
						width = 1,
					},
				},
			},
			countdown = {
				type = "group",
				name = L.COUNTDOWN,
				inline = true,
				order = 15,
				args = {
					exportCountdownPositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_export_countdown_desc,
						order = 1,
						width = 1,
					},
					exportCountdownSettings = {
						type = "toggle",
						name = L.settings,
						desc = L.settings_export_countdown_desc,
						order = 5,
						width = 1,
					},
					exportCountdownColors = {
						type = "toggle",
						name = L.colors,
						desc = L.color_export_countdown_desc,
						order = 10,
						width = 1,
					},
				},
			},
			auras = {
				type = "group",
				name = L.auras,
				inline = true,
				order = 17,
				hidden = function() return not BigWigs:GetPlugin("Auras", true) end,
				args = {
					exportAurasPositions = {
						type = "toggle",
						name = L.position,
						desc = L.position_export_auras_desc,
						order = 1,
						width = 1,
					},
					exportAurasSettings = {
						type = "toggle",
						name = function() return colourDisabled(L.settings, isAurasDisabled()) end,
						desc = L.settings_export_auras_desc,
						order = 5,
						width = 1,
						get = function(i) return IsExportSectionSelected(i[#i]) end,
						confirm = function(_, value) return confirmDisabled(L.confirm_export_disabled_plugin, L.auras, isAurasDisabled(), value) end,
					},
					exportAurasSounds = {
						type = "toggle",
						name = L.auras_custom_sounds,
						desc = L.auras_custom_sounds_export_desc,
						order = 10,
						width = 1,
						get = function(i) return hasAuraSoundsConfigured() and sharingExportOptionsSettings[i[#i]] end,
						disabled = function() return not hasAuraSoundsConfigured() end,
						hidden = function() return not BigWigsLoader.db:GetNamespace("AuraSounds", true) end,
					},
				},
			},
			otherSettings = {
				type = "group",
				name = L.tools,
				inline = true,
				order = 20,
				args = {
					exportNameplateSettings = {
						type = "toggle",
						name = L.NAMEPLATE,
						desc = L.nameplate_settings_export_desc,
						order = 1,
						width = 1,
						hidden = function() return not BigWigs:GetPlugin("Nameplates", true) end,
					},
					exportMythicPlusSettings = {
						type = "toggle",
						name = L.keystoneModuleName,
						desc = L.mythicplus_settings_export_desc,
						order = 2,
						width = 1,
						hidden = function() return not BigWigsLoader.db:GetNamespace("MythicPlus", true) end,
					},
					exportBattleResSettings = {
						type = "toggle",
						name = function() return colourDisabled(L.battleResTitle, isBattleResDisabled()) end,
						desc = L.battleres_settings_export_desc,
						order = 3,
						width = 1,
						get = function(i) return IsExportSectionSelected(i[#i]) end,
						hidden = function() return not BigWigs:GetPlugin("BattleRes", true) end,
						confirm = function(_, value) return confirmDisabled(L.confirm_export_disabled_plugin, L.battleResTitle, isBattleResDisabled(), value) end,
					},
					exportCombatTimerSettings = {
						type = "toggle",
						name = function() return colourDisabled(L.combatTimerTitle, isCombatTimerDisabled()) end,
						desc = L.combattimer_settings_export_desc,
						order = 5,
						width = 1,
						get = function(i) return IsExportSectionSelected(i[#i]) end,
						hidden = function() return not BigWigsLoader.db:GetNamespace("CombatTimer", true) end,
						confirm = function(_, value) return confirmDisabled(L.confirm_export_disabled_plugin, L.combatTimerTitle, isCombatTimerDisabled(), value) end,
					},
					exportLFGTimerSettings = {
						type = "toggle",
						name = L.lfgTimerTitle,
						desc = L.lfgtimer_settings_export_desc,
						order = 6,
						width = 1,
						hidden = function() return not BigWigsLoader.db:GetNamespace("LFGTimer", true) end,
					},
				},
			},
			exportString = {
				type = "input",
				multiline = 5,
				name = L.export_string,
				desc = L.export_string_desc,
				order = 100,
				width = "full",
				get = function()
					return addonTable.GetExportString()
				end,
				set = false,
			},
		},
	},
	exportBossSection = {
		type="group",
		name = L.export_bosses,
		order = 20,
		get = function(i, key) return encounterExportOptionsSettings[key] end,
		set = function(i, key, value) encounterExportOptionsSettings[key] = value end,
		args = {
			exportInfo = {
				type = "description",
				name = L.export_bosses_info,
				order = 1,
				width = "full",
			},
			raidExport = {
				type = "multiselect",
				name = L.raids_section,
				values = function ()
					local options = {}
					for k, v in pairs(BigWigsLoader.zoneTbl) do
						if k > 0 then -- skip world zones
							if v == BigWigsLoader.currentExpansion.name then
								options[k] = getInstanceLabel(k)
							end
						end
					end
					return options
				end,
				order = 10,
			},
			seasonalDungeonsExport = {
				type = "multiselect",
				name = L.seasonal_dungeons_section,
				values = function ()
					local options = {}
					for k, v in pairs(BigWigsLoader.currentExpansion.currentSeason) do
						options[k] = getInstanceLabel(k)
					end
					return options
				end,
				order = 20,
			},
			expansionDungeonsExport = {
				type = "multiselect",
				name = L.expansion_dungeons_section,
				values = function ()
					local options = {}
					for k, v in pairs(BigWigsLoader.zoneTbl) do
						if v == BigWigsLoader.currentExpansion.littleWigsName then
							options[k] = getInstanceLabel(k)
						end
					end
					return options
				end,
				order = 30,
			},
			exportString = {
				type = "input",
				multiline = 5,
				name = L.export_string,
				desc = L.export_string_desc,
				order = 100,
				width = "full",
				get = function()
					return addonTable.GetSelectedEncounterExportString()
				end,
				set = false,
			},
		},
	}
}

addonTable.sharingOptions = sharingOptions
addonTable.sharingVersion = sharingVersion
addonTable.bossSharingVersion = bossSharingVersion
