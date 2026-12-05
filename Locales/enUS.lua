local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "enUS")

L.tempRenameFeat = "You can now |cFF436EEErename|r any boss ability by opening its advanced settings (>>) and clicking the renames tab."

-- API.lua
L.showAddonBar = "The addon '|cFF436EEE%s|r' created the '%s' bar."
L.requestAddonProfile = "The addon '|cFF436EEE%s|r' just made a copy of your profile export string for the profile called |cFF33FF99'%s'|r."
L.shortMinutesAndSeconds = "%d Min %d Sec" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d Sec" -- 28 Seconds
L.shortSubTenSeconds = "%.1f Sec" -- 3.2 Seconds
L.accept = "Accept"
L.cancel = "Cancel"
L.confirm_profile_swap = "The addon |cFF436EEE\"%s\"|r wants to automatically swap your BigWigs profile to a different profile called:\n\n|cFF33FF99\"%s\"|r\n\nAre you sure you want to do this?"

-- Core.lua
L.berserk = "Berserk"
L.berserk_desc = "Show a bar and timed warnings for when the boss will go berserk."
L.altpower = "Alternate power display"
L.altpower_desc = "Show the alternate power window, which displays the amount of alternate power that your group members have."
L.infobox = "Information Box"
L.infobox_desc = "Display a box with information related to the encounter."
L.stages = "Stages"
L.stages_desc = "Enable functions related to the various stages of the boss encounter such as stage change warnings, stage duration timer bars, etc."
L.warmup = "Warmup"
L.warmup_desc = "Time until combat with the boss starts."
L.proximity = "Proximity display"
L.proximity_desc = "Show the proximity window when appropriate for this encounter, listing players who are standing too close to you."
L.adds = "Adds"
L.adds_desc = "Enable functions related to the various adds that will spawn during the boss encounter."
L.health = "Health"
L.health_desc = "Enable functions for displaying various health information during the boss encounter."
L.energy = "Energy"
L.energy_desc = "Enable functions for displaying information about the various energy levels during the boss encounter."
L.flight = "Flight Timer"
L.flight_desc = "Show how long a flight will take."

L.already_registered = "|cffff0000WARNING:|r |cff00ff00%s|r (|cffffff00%s|r) already exists as a module in BigWigs, but something is trying to register it again. This usually means you have two copies of this module in your addons folder due to some addon updater failure. It is recommended that you delete any BigWigs folders you have and then reinstall it from scratch."

-- Loader / Options.lua
L.okay = "Okay"
L.officialRelease = "You are running an official release of BigWigs %s (%s)."
L.alphaRelease = "You are running an ALPHA RELEASE of BigWigs %s (%s)."
L.sourceCheckout = "You are running a source checkout of BigWigs %s directly from the repository."
L.littlewigsOfficialRelease = "You are running an official release of LittleWigs (%s)."
L.littlewigsAlphaRelease = "You are running an ALPHA RELEASE of LittleWigs (%s)."
L.littlewigsSourceCheckout = "You are running a source checkout of LittleWigs directly from the repository."
L.guildRelease = "You are running version %d of BigWigs made for your guild, based on version %d of the official addon."
L.getNewRelease = "Your BigWigs is old (/bwv) but you can easily update it using the CurseForge Client. Alternatively, you can update manually from curseforge.com or addons.wago.io."
L.warnTwoReleases = "Your BigWigs is 2 releases out of date! Your version may have bugs, missing features, or completely incorrect timers. It is strongly recommended you update."
L.warnSeveralReleases = "|cffff0000Your BigWigs is %d releases out of date!! We HIGHLY recommend you update to prevent syncing issues with other players!|r"
L.warnOldBase = "You are using a guild version of BigWigs (%d), but your base version (%d) is %d releases out of date. This may cause issues."

L.tooltipHint = "|cffeda55fRight-Click|r to access options."
L.activeBossModules = "Active boss modules:"

L.oldVersionsInGroup = "There are people in your group with |cffff0000older versions|r of BigWigs. You can get more details with /bwv."
L.upToDate = "Up to date:"
L.outOfDate = "Out of date:"
L.dbmUsers = "DBM users:"
L.noBossMod = "No boss mod:"
L.offline = "Offline"

L.missingAddOnPopup = "The |cFF436EEE%s|r addon is missing!"
L.missingAddOnRaidWarning = "The |cFF436EEE%s|r addon is missing! No timers will be displayed in this zone!"
L.outOfDateAddOnPopup = "The |cFF436EEE%s|r addon is out of date!"
L.outOfDateAddOnRaidWarning = "The |cFF436EEE%s|r addon is out of date! You have v%d.%d.%d but the latest is v%d.%d.%d!"
L.disabledAddOn = "You have the |cFF436EEE%s|r addon disabled, timers will not be shown."
L.removeAddOn = "Please remove '|cFF436EEE%s|r' as it's been replaced by '|cFF436EEE%s|r'."
L.outOfDateContentPopup = "WARNING!\nYou updated |cFF436EEE%s|r but you also need to update the main |cFF436EEEBigWigs|r addon.\nIgnoring this will result in broken functionality."
L.outOfDateContentRaidWarning = "|cFF436EEE%s|r requires version %d of the main |cFF436EEEBigWigs|r addon to function correctly, but you're on version %d."
L.addOnLoadFailedWithReason = "BigWigs failed to load the addon |cFF436EEE%s|r with reason %q. Tell the BigWigs devs!"
L.addOnLoadFailedUnknownError = "BigWigs encountered an error when loading the addon |cFF436EEE%s|r. Tell the BigWigs devs!"
L.newFeatures = "New BigWigs features:"
L.parentheses = "%s (%s)"

L.expansionNames = {
	"Classic", -- Classic
	"The Burning Crusade", -- The Burning Crusade
	"Wrath of the Lich King", -- Wrath of the Lich King
	"Cataclysm", -- Cataclysm
	"Mists of Pandaria", -- Mists of Pandaria
	"Warlords of Draenor", -- Warlords of Draenor
	"Legion", -- Legion
	"Battle for Azeroth", -- Battle for Azeroth
	"Shadowlands", -- Shadowlands
	"Dragonflight", -- Dragonflight
	"The War Within", -- The War Within
	"Midnight", -- Midnight
}
L.forever = "Forever" -- WoW Forever
L.littleWigsExtras = {
	["LittleWigs_Delves"] = "Delves",
	["LittleWigs_CurrentSeason"] = "Current Season",
}
L.dayNamesShort = {
	"SUN", -- Sunday
	"MON", -- Monday
	"TUE", -- Tuesday
	"WED", -- Wednesday
	"THU", -- Thursday
	"FRI", -- Friday
	"SAT", -- Saturday
}
L.dayNames = {
	"Sunday",
	"Monday",
	"Tuesday",
	"Wednesday",
	"Thursday",
	"Friday",
	"Saturday",
}
L.monthNames = {
	"January",
	"February",
	"March",
	"April",
	"May",
	"June",
	"July",
	"August",
	"September",
	"October",
	"November",
	"December",
}
L.dateFormat = "%s %d %s %d" -- Date format: "Monday 1 January 2025"

-- Media.lua (These are the names of the sounds in the dropdown list in the "sounds" section)
L.Beware = "Beware (Algalon)"
L.FlagTaken = "Flag Taken (PvP)"
L.Destruction = "Destruction (Kil'jaeden)"
L.RunAway = "Run Away Little Girl (Big Bad Wolf)"
L.spell_on_you = "BigWigs: Spell on you"
L.spell_under_you = "BigWigs: Spell under you"
L.simple_no_voice = "Simple (No Voice)"

-- Options.lua
L.options = "Options"
L.optionsKey = "ID: %s" -- The ID that messages/bars/options use
L.raidBosses = "Raid Bosses"
L.dungeonBosses = "Dungeon Bosses"
L.introduction = "Welcome to BigWigs, where the boss encounters roam. Please fasten your seatbelt, eat peanuts and enjoy the ride. It will not eat your children, but it will assist you in preparing that new boss encounter as a 7-course dinner for your raid group."
L.sound = "Sound"
L.minimapIcon = "Minimap icon"
L.minimapToggle = "Toggle show/hide of the minimap icon."
L.compartmentMenu = "No compartment icon"
L.compartmentMenu_desc = "Turning this option off will make BigWigs show up in the addon compartment menu. We recommend leaving this option enabled."
L.configure = "Configure"
L.resetPositions = "Reset positions"
L.selectEncounter = "Select encounter"
L.primary_aura_spellId = "Primary spell ID: %d"
L.secondary_aura_spellIds = "Secondary spell ID(s): %s"
L.auraDispelType = "Dispel type: %s"
L.auraDispel_magic = "Magic"
L.auraDispel_curse = "Curse"
L.auraDispel_disease = "Disease"
L.auraDispel_poison = "Poison"
L.auraDispel_bleed = "Bleed"
L.auraMechanic = "Mechanic: %s"
L.auraMechanic_charmed = "Charmed"
L.auraMechanic_disoriented = "Disoriented"
L.auraMechanic_disarmed = "Disarmed"
L.auraMechanic_distracted = "Distracted"
L.auraMechanic_fleeing = "Fleeing"
L.auraMechanic_knockbacked = "Knockbacked"
L.auraMechanic_rooted = "Rooted"
L.auraMechanic_slowed = "Slowed"
L.auraMechanic_silenced = "Silenced"
L.auraMechanic_asleep = "Asleep"
L.auraMechanic_snared = "Snared"
L.auraMechanic_stunned = "Stunned"
L.auraMechanic_frozen = "Frozen"
L.auraMechanic_incapacitated = "Incapacitated"
L.auraMechanic_bleeding = "Bleeding"
L.auraMechanic_healing = "Healing"
L.auraMechanic_polymorphed = "Polymorphed"
L.auraMechanic_banished = "Banished"
L.auraMechanic_shielded = "Shielded"
L.auraMechanic_shackled = "Shackled"
L.auraMechanic_mounted = "Mounted"
L.auraMechanic_infected = "Infected"
L.auraMechanic_turned = "Turned"
L.auraMechanic_horrified = "Horrified"
L.auraMechanic_invulnerable = "Invulnerable"
L.auraMechanic_interrupted = "Interrupted"
L.auraMechanic_dazed = "Dazed"
L.auraMechanic_discovery = "Discovery"
L.auraMechanic_sapped = "Sapped"
L.auraMechanic_enraged = "Enraged"
L.auraMechanic_wounded = "Wounded"
L.auraMechanic_taunted = "Taunted"
L.onApplied = "On Applied"
L.onDose = "On Dose"
L.onRemoved = "On Removed"
L.listAbilities = "List abilities in group chat"
L.parenthesesID = "%s |cffA5A5A5(ID: %s)|r"

L.dbmFaker = "Pretend I'm using DBM"
L.dbmFakerDesc = "If a DBM user does a version check to see who's using DBM, they will see you on the list. Useful for guilds that force using DBM."
L.zoneMessages = "Show zone messages"
L.zoneMessagesDesc = "Disabling this will stop showing messages when you enter a zone that BigWigs has timers for, but you don't have installed. We recommend you leave this turned on as it's the only notification you will get if we suddenly create timers for a new zone that you find useful."
L.englishSayMessages = "English-only say messages"
L.englishSayMessagesDesc = "All the 'say' and 'yell' messages that you send in chat during a boss encounter will always be in English. Can be useful if you are with a mixed language group of players."

L.slashDescTitle = "|cFFFED000Slash Commands:|r"
L.slashDescPull = "|cFFFED000/pull:|r Sends a pull countdown to your raid."
L.slashDescBreak = "|cFFFED000/break:|r Sends a break timer to your raid."
L.slashDescRaidBar = "|cFFFED000/raidbar:|r Sends a custom bar to your raid."
L.slashDescLocalBar = "|cFFFED000/localbar:|r Creates a custom bar only you can see."
L.slashDescRange = "|cFFFED000/range:|r Opens the range indicator."
L.slashDescVersion = "|cFFFED000/bwv:|r Performs a BigWigs version check."
L.slashDescConfig = "|cFFFED000/bw:|r Opens the BigWigs configuration."

L.gitHubDesc = "|cFF33FF99BigWigs is open source software hosted on GitHub. We are always looking for new people to help us out and everyone is welcome to inspect our code, make contributions and submit bug reports. BigWigs is as great as it is today largely in part to the great WoW community helping us out.|r"

L.BAR = "Bars"
L.MESSAGE = "Messages"
L.ICON = "Icon"
L.SAY = "Say"
L.FLASH = "Flash"
L.EMPHASIZE = "Emphasize"
L.ME_ONLY = "Only when on me"
L.ME_ONLY_desc = "When you enable this option messages for this ability will only be shown when they affect you. For example, 'Bomb: Player' will only be shown if it's on you."
L.PULSE = "Pulse"
L.PULSE_desc = "In addition to flashing the screen, you can also have an icon related to this specific ability momentarily shown in the middle of your screen to try grab your attention."
L.MESSAGE_desc = "Most encounter abilities come with one or more messages that BigWigs will show on your screen. If you disable this option, none of the messages attached to this option, if any, will be displayed."
L.BAR_desc = "Bars are shown for some encounter abilities when appropriate. If this ability is accompanied by a bar that you want to hide, disable this option."
L.FLASH_desc = "Some abilities might be more important than others. If you want your screen to flash when this ability is imminent or used, check this option."
L.ICON_desc = "BigWigs can mark characters affected by abilities with an icon. This makes them easier to spot."
L.SAY_desc = "Chat bubbles are easy to spot. BigWigs will use a say message to announce people nearby about an effect on you."
L.EMPHASIZE_desc = "Enabling this will emphasize any messages associated with this ability, making them larger and more visible. You can set the size and font of emphasized messages in the main options under \"Messages\"."
L.PROXIMITY = "Proximity display"
L.PROXIMITY_desc = "Abilities will sometimes require you to spread out. The proximity display will be set up specifically for this ability so that you will be able to tell at-a-glance whether or not you are safe."
L.ALTPOWER = "Alternate power display"
L.ALTPOWER_desc = "Some encounters will use the alternate power mechanic on players in your group. The alternate power display provides a quick overview of who has the least/most alternate power, which can be useful for specific tactics or assignments."
L.TANK = "Tank Only"
L.TANK_desc = "Some abilities are only important for tanks. If you want to see warnings for this ability regardless of your role, disable this option."
L.HEALER = "Healer Only"
L.HEALER_desc = "Some abilities are only important for healers. If you want to see warnings for this ability regardless of your role, disable this option."
L.TANK_HEALER = "Tank & Healer Only"
L.TANK_HEALER_desc = "Some abilities are only important for tanks and healers. If you want to see warnings for this ability regardless of your role, disable this option."
L.DISPEL = "Dispeller Only"
L.DISPEL_desc = "If you want to see warnings for this ability even when you cannot dispel it, disable this option."
L.VOICE = "Voice"
L.VOICE_desc = "If you have a voice plugin installed, this option will enable it to play a sound file that speaks this warning out loud for you."
L.COUNTDOWN = "Countdown"
L.COUNTDOWN_desc = "If enabled, a vocal and visual countdown will be added for the last 5 seconds. Imagine someone counting down \"5... 4... 3... 2... 1...\" with a big number in the middle of your screen."
L.CASTBAR_COUNTDOWN = "Countdown (cast bars only)"
L.CASTBAR_COUNTDOWN_desc = "If enabled, a vocal and visual countdown will be added for the last 5 seconds of the cast bars."
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "Boss abilities usually play sounds to help you notice them. If you disable this option, none of the sounds attached to it will play."
L.CASTBAR = "Cast Bars"
L.CASTBAR_desc = "Cast bars are sometimes shown on certain bosses, usually to bring attention to a critical ability incoming. If this ability is accompanied by a cast bar that you want to hide, disable this option."
L.SAY_COUNTDOWN = "Say Countdown"
L.SAY_COUNTDOWN_desc = "Chat bubbles are easy to spot. BigWigs will use multiple say messages counting down to alert people nearby that an ability on you is about to expire."
L.ME_ONLY_EMPHASIZE = "Emphasize (me only)"
L.ME_ONLY_EMPHASIZE_desc = "Enabling this will emphasize any messages associated with this ability ONLY if it is casted on you, making them larger and more visible."
L.NAMEPLATE = "Nameplates"
L.NAMEPLATE_desc = "If enabled, features such as icons and text related to this specific ability will show on your nameplates. This makes it easier to see which specific NPC is casting an ability when there are multiple NPCs that cast it."
L.PRIVATE = "Private Aura"
L.PRIVATE_desc = "These settings are for general cast alerts and bars only!\n\nYou can change the sound to play when you are targeted by this ability by selecting \"Private Aura Sounds\" in the \"Select encounter\" dropdown in the top right."

L.advanced_options = "Advanced options"
L.back = "<< Back"

L.tank = "|cFFFF0000Tank alerts only.|r "
L.healer = "|cFFFF0000Healer alerts only.|r "
L.tankhealer = "|cFFFF0000Tank & Healer alerts only.|r "
L.dispeller = "|cFFFF0000Dispeller alerts only.|r "

L.renames = "Renames"
L.noteLabel = "%s (|cFFFFFF99%s|r)"
L.renameLabel = "%s (|cFF3366FF%s|r)"
L.renameHeader = "Set a custom name for the ability. This text will be used instead of the spell name in all messages and bars.\n\n"
L.spellName = "Spell Name"
L.spellNameResetDesc = "This ability has a custom name by default, click this button to use the original name (usually a spell name)."

-- Sharing.lua
L.import = "Import"
L.import_info = "After entering a string you can select what settings you would like to import.\nIf settings are not available in the import string they will not be selectable."
L.import_info_active = "Choose what parts you would like to import and then click the import button."
L.import_info_none = "|cFFFF0000The import string is incompatible or out of date.|r"
L.export = "Export"
L.export_core = "Export Core"
L.export_info = "Select which settings you would like to export and share with others.\n\n|cffff4411You can only share general settings and these have no effect on boss specific settings.|r"
L.export_string = "Export String"
L.export_string_desc = "Copy this BigWigs string if you want to share your settings."
L.import_string = "Import String"
L.import_string_desc = "Paste the BigWigs string you want to import here."
L.position = "Position"
L.settings = "Settings"
L.other_settings = "Other Settings"
L.nameplate_settings_import_desc = "Import all nameplate settings."
L.nameplate_settings_export_desc = "Export all nameplate settings."
L.position_import_bars_desc = "Import the position (anchors) of the bars."
L.position_import_messages_desc = "Import the position (anchors) of the messages."
L.position_import_countdown_desc = "Import the position (anchors) of the countdown."
L.position_import_auras_desc = "Import the position (anchors) of the auras."
L.position_export_bars_desc = "Export the position (anchors) of the bars."
L.position_export_messages_desc = "Export the position (anchors) of the messages."
L.position_export_countdown_desc = "Export the position (anchors) of the countdown."
L.position_export_auras_desc = "Export the position (anchors) of the auras."
L.settings_import_bars_desc = "Import the general bar settings such as size, font, etc."
L.settings_import_messages_desc = "Import the general message settings such as size, font, etc."
L.settings_import_countdown_desc = "Import the general countdown settings such as voice, size, font, etc."
L.settings_import_auras_desc = "Import the general aura settings such as size, font, etc."
L.settings_export_bars_desc = "Export the general bar settings such as size, font, etc."
L.settings_export_messages_desc = "Export the general message settings such as size, font, etc."
L.settings_export_countdown_desc = "Export the general countdown settings such as voice, size, font, etc."
L.settings_export_auras_desc = "Export the general aura settings such as size, font, etc."
L.colors_import_bars_desc = "Import the colors of the bars."
L.colors_import_messages_desc = "Import the colors of the messages."
L.color_import_countdown_desc = "Import the color of the countdown."
L.colors_export_bars_desc = "Export the colors of the bars."
L.colors_export_messages_desc = "Export the colors of the messages."
L.color_export_countdown_desc = "Export the color of the countdown."
L.confirm_import = "The selected settings you are about to import will overwrite the settings in your currently selected profile:\n\n|cFF33FF99\"%s\"|r\n\nAre you sure you want to do this?"
L.confirm_import_addon = "The addon |cFF436EEE\"%s\"|r wants to automatically import new BigWigs settings that will overwrite the settings in your currently selected BigWigs profile:\n\n|cFF33FF99\"%s\"|r\n\nAre you sure you want to do this?"
L.confirm_import_addon_new_profile = "The addon |cFF436EEE\"%s\"|r wants to automatically create a new BigWigs profile called:\n\n|cFF33FF99\"%s\"|r\n\nAccepting this new profile will also swap to it."
L.confirm_import_addon_edit_profile = "The addon |cFF436EEE\"%s\"|r wants to automatically edit one of your BigWigs profiles called:\n\n|cFF33FF99\"%s\"|r\n\nAccepting these changes will also swap to it."
L.no_string_available = "No import string stored to import. First import a string."
L.no_import_message = "No settings were imported."
L.import_success = "Imported: %s" -- Imported: Bar Anchors, Message Colors
L.imported_bar_positions = "Bar Positions"
L.imported_bar_settings = "Bar Settings"
L.imported_bar_colors = "Bar Colors"
L.imported_message_positions = "Message Positions"
L.imported_message_settings = "Message Settings"
L.imported_message_colors = "Message Colors"
L.imported_countdown_position = "Countdown Position"
L.imported_countdown_settings = "Countdown Settings"
L.imported_countdown_color = "Countdown Color"
L.imported_nameplate_settings = "Nameplate Settings"
L.imported_mythicplus_settings = "Mythic+ Settings"
L.mythicplus_settings_import_desc = "Import all Mythic+ settings."
L.mythicplus_settings_export_desc = "Export all Mythic+ settings."
L.imported_battleres_settings = "Battle Res Settings"
L.battleres_settings_import_desc = "Import all Battle Res settings."
L.battleres_settings_export_desc = "Export all Battle Res settings."
L.imported_auras_positions = "Auras Position"
L.imported_auras_settings = "Auras Settings"
L.imported_auras_sounds = "Auras Custom Sounds"
L.auras_custom_sounds = "Custom Sounds"
L.auras_custom_sounds_import_desc = "Import the custom aura sounds. This replaces all of your current custom aura sounds."
L.auras_custom_sounds_export_desc = "Export the custom aura sounds."
L.imported_combattimer_settings = "Combat Timer Settings"
L.combattimer_settings_import_desc = "Import all Combat Timer settings."
L.combattimer_settings_export_desc = "Export all Combat Timer settings."
L.imported_lfgtimer_settings = "LFG Timer Settings"
L.lfgtimer_settings_import_desc = "Import all LFG Timer settings."
L.lfgtimer_settings_export_desc = "Export all LFG Timer settings."
L.confirm_export_disabled_plugin = "You have |cFF33FF99\"%s\"|r disabled.\n\nExporting it will force-disable this feature for anyone importing this string, |cffff8000even if they want to use it|r.\n\nAre you sure you want to do this?"
L.confirm_import_disabled_plugin = "The settings you are about to import for |cFF33FF99\"%s\"|r have it disabled.\n\nImporting them will disable it for you as well.\n\nAre you sure you want to do this?"
L.export_bosses = "Export Bosses"
L.export_bosses_info = "The configuration of all bosses in the zones selected below will be exported."
L.raids_section = "Raids"
L.expansion_dungeons_section = "Expansion Dungeons"
L.seasonal_dungeons_section = "Seasonal Dungeons"
L.confirm_import_addon_boss_settings = "The addon |cFF436EEE\"%s\"|r wants to automatically change your BigWigs boss settings for all the bosses in the following zones:\n\n|cFFFFFF99%s|r\n\nThis will apply to the following profile:\n\n|cFF33FF99\"%s\"|r\n\nAre you sure you want to do this?"

-- InstanceSharing.lua
L.sharing_window_title = "Share Boss Settings"
L.sharing_flags = "General Settings"
L.sharing_flags_desc = "Import settings which control things like 'show bar', 'play sound', 'show message' etc.\nThese cover most checkboxes in an abilities settings."
L.sharing_export_flags_desc = "Export settings which control things like 'show bar', 'play sound', 'show message' etc.\nThese cover most checkboxes in an abilities settings."
L.sharing_renames_desc = "Import the custom renames that are configured."
L.sharing_export_renames_desc = "Export the custom renames that are configured."
L.sharing_sounds_desc = "Import which sounds to play for abilities."
L.sharing_export_sounds_desc = "Export which sounds to play for abilities."
L.sharing_auras_desc = "Import the configured aura sounds."
L.sharing_export_auras_desc = "Export the configured aura sounds."
L.sharing_colors_desc = "Import the color settings for bars and messages."
L.sharing_export_colors_desc = "Export the color settings for bars and messages."
L.confirm_instance_import = "The selected settings you are about to import will overwrite the settings in your currently selected profile:\n\n|cFF33FF99\"%s\"|r\n\nInstance:\n|cFFBB66FF\"%s\"|r\n\nAre you sure you want to do this?"
L.status_text_paste_import = "Paste a valid import string"
L.exporting_instance = "Exporting |cFFBB66FF%s|r" -- Exporting Molten Core
L.importing_instance = "Importing |cFFBB66FF%s|r" -- Importing Molten Core
L.share = "Share"

-- Statistics
L.statistics = "Statistics"
L.defeat = "Defeat"
L.defeat_desc = "The total amount of times you've been defeated by this boss encounter."
L.victory = "Victory"
L.victory_desc = "The total amount of times you were victorious against this boss encounter."
L.fastest = "Fastest"
L.fastest_desc = "The fastest victory and the date it occurred on. (Year/Month/Day)"
L.first = "First"
L.first_desc = "The first time you were victorious against this boss encounter, formatted as:\n[Amount of defeats prior to first victory] - [Combat duration] - [Year/Month/Day of victory]"

-- Difficulty levels for statistics display on bosses
L.unknown = "Unknown"
L.LFR = "LFR"
L.normal = "Normal"
L.heroic = "Heroic"
L.mythic = "Mythic"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|aLFR"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|aNormal"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|aHeroic"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|aMythic"
L.timewalk = "Timewalking"
L.solotier8 = "Solo Tier 8"
L.solotier11 = "Solo Tier 11"
L.story = "Story"
L.mplus = "Mythic+ %d"
L.SOD = "Season of Discovery"
L.hardcore = "Hardcore"
L.level1 = "Level 1"
L.level2 = "Level 2"
L.level3 = "Level 3"
L.N10 = "Normal 10"
L.N20 = "Normal 20"
L.N25 = "Normal 25"
L.H10 = "Heroic 10"
L.H25 = "Heroic 25"
L.titan = "Titan" -- Chinese-only "Titan Reforged" servers
L.mythic_flex = "Mythic (Flex)" -- Mythic (Flexible 15-25 player raids)
L.world = "World" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "Tools"
L.toolsDesc = "BigWigs provides various tools or \"quality of life\" features to speed up and simplify the process of fighting bosses."

L.reloadUIWarning = "Changing this feature will reload your UI, showing the loading screen for a moment. Are you sure?"
L.qualityOfLife = "Quality of Life"
L.notYetImplemented = "Not Yet Implemented" -- When a feature hasn't been implemented yet

-----------------------------------------------------------------------
-- AutoInvite.lua
--

L.autoInviteTitle = "Auto Invite"
L.autoInviteDesc = "Automatically invite players to your group when they whisper you a specific keyword from the list below."
L.yes = "Yes"
L.no = "No"
L.addWords = "Add Words"
L.removeWords = "Remove Words (Click To Delete)"
L.invalidWordWarning = "Word must be lowercase and not already in the list."
L.groupIsFullConvertToRaid = "Group is full. Convert to raid?"
L.whisperToPlayerMyGroupIsFull = "[BigWigs] My group is now full."
L.keywordDetectedInvitingPlayer = "Keyword detected, inviting %s."

-----------------------------------------------------------------------
-- AutoRole.lua
--

L.autoRoleTitle = "Auto Role"
L.autoRoleExplainer = "Whenever you join a group, or you change your talent specialization whilst being in a group, BigWigs will automatically adjust your group role (Tank, Healer, Damager) accordingly.\n\n"

-----------------------------------------------------------------------
-- BattleRes.lua
--

L.battleResTitle = "Battle Res"
L.battleResDesc = "An icon that shows how many battle resurrection charges are available and the time until another charge is gained."
L.battleResDesc2 = "\nYour |cFF33FF99Battle Resurrection History|r can be viewed in the tooltip when you mouse over the icon.\nNote: The tooltip will only show when you are out of combat.\n\n"
L.battleResHistory = "Battle Res History:"
L.battleResDurationText = "Duration Text"
L.battleResChargesText = "Charges Text"
L.battleResNoCharges = "0 charges available"
L.battleResHasCharges = "1 or more charges available"
L.battleResPlaySound = "Play a sound when a new charge is gained"
L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t Icon Texture (Spell ID)"
L.iconTextureSpellIDError = "You must type a valid spell ID to use as the icon texture."
L.battleResModeIcon = "Mode: Icon"
L.battleResModeText = "Mode: Text Only"
L.battleResModeTextTooltip = "Showing a temporary background to help you move the Battle Res feature and to see where the mouseover area is."

-----------------------------------------------------------------------
-- CombatTimer.lua
--

L.combatTimerTitle = "Combat Timer"
L.anyCombatTimer = "Any Combat Timer"
L.anyCombatTimerDesc = "A timer that displays how long you've been in combat for, with a tooltip to see combat history."
L.anyCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tCombat History"
L.bossCombatTimer = "Boss Combat Timer"
L.bossCombatTimerDesc = "A timer that displays how long you've been in combat with a boss encounter for, with a tooltip to see boss encounter history."
L.bossCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBoss Combat History"
L.bossStagesTimer = "Boss Stages Timer"
L.bossStagesTimerDesc = "A timer that resets every time a boss encounter changes stage, with a tooltip to see boss stage history. Only active on bosses with multiple stages."
L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBoss Stages History"
L.stage = "Stage %s"

L.backgroundColor = "Background Color"
L.inactive = "Inactive"
L.whenInactive = "When Inactive"
L.doNothing = "Do Nothing"
L.hide = "Hide"
L.colorFade = "Color/Fade"
L.inProgress = "In Progress"
L.textFormat = "Text Format"
L.tooltipHistoryMaxLines = "History: Max Lines"
L.tooltipHistoryMaxLinesDesc = "Choose how many lines of history the tooltip should display."
L.tooltipHistoryResetConditions = "History: Reset Conditions"
L.tooltipHistoryResetConditionsDesc = "Choose any conditions for when the tooltip history should reset."
L.enteringRaid = "Entering a raid"
L.enteringDungeon = "Entering a dungeon"
L.startingMythicKeystone = "Starting a Mythic+"
L.historyTimeFormat = "History: Time Format"
L.twelveHour = "12 Hour"
L.twentyFourHour = "24 Hour"
L.hideTooltipInCombat = "Hide Tooltip in Combat"
L.customText = "Custom Text (Must Contain %s)"

-----------------------------------------------------------------------
-- EventLog.lua
--

L.eventLogTitle = "BigWigs Event Log"
L.eventLogCheckUnmapped = "Check /bwlog for unmapped skills and let the developers know." -- Printed in chat after an encounter with unmapped timeline events, /bwlog is a slash command and should not be translated
L.eventLogEmpty = "Pull a boss with BigWigs enabled and the log will show up here."
L.eventLogNoLogs = "No logs recorded"
L.eventLogNoPulls = "No pulls"
L.eventLogPulls = "%d |4pull:pulls;" -- |4singular:plural; picks the right word for the number
L.eventLogDeleteEncounter = "Delete every %s pull" -- %s is the boss name
L.eventLogDeleteAll = "Delete every boss and pull"
L.eventLogDeletePull = "Delete this pull"
L.eventLogClick = "Click:"
L.eventLogCtrlShiftClick = "Ctrl-Shift-click:"
L.eventLogCannotUndo = "This cannot be undone."
L.eventLogSettings = "Log settings"
L.eventLogSettingsDesc = "Choose which pulls are kept."
L.eventLogKeepNewPulls = "Keep new pulls (existing logs stay)"
L.eventLogKillsOnly = "Kills only"
L.eventLogUnmatchedPullsOnly = "Only with unmatched events"
L.eventLogLogsPerEncounter = "Logs per encounter"
L.eventLogFilter = "Filter"
L.eventLogFilterOn = "on" -- Shown as "Filter (on)" while rows are hidden
L.eventLogEventType = "Event type"
L.eventLogTimelineEvents = "Timeline events"
L.eventLogEncounterWarnings = "Encounter warnings"
L.eventLogUnmatchedOnly = "Unmatched only"
L.eventLogShowEverything = "Show everything"
L.eventLogTabTable = "Table"
L.eventLogTabString = "String"
L.eventLogCopyHint = "The text is selected, press Ctrl-C (Cmd-C on Mac) to copy. Spell names and ids are secret and cannot be copied, use the Table tab and a screenshot for those."
L.eventLogEvents = "%d events"
L.eventLogUnmatched = "%d unmatched"
L.eventLogTruncated = "truncated"
L.eventLogRestored = "restored from a previous session"
L.eventLogColumnTime = "time" -- Column headers, keep them short
L.eventLogColumnStage = "stage"
L.eventLogColumnId = "id"
L.eventLogColumnDuration = "dur"
L.eventLogColumnState = "state"
L.eventLogColumnMatch = "mapped to"
L.eventLogColumnSecrets = "secrets"
L.eventLogResultKill = "kill" -- How a pull ended
L.eventLogResultWipe = "wipe"
L.eventLogResultInterrupted = "interrupted"
L.eventLogResultEnded = "ended"
L.eventLogResultRecording = "recording"
L.eventLogStateActive = "active" -- The state of a timeline event
L.eventLogStatePaused = "paused"
L.eventLogStateFinished = "finished"
L.eventLogStateCanceled = "canceled"
L.eventLogStateRemoved = "removed"
L.eventLogSeverity = "severity %s" -- The severity of a Blizzard encounter warning
L.eventLogMatchMatched = "matched" -- What a boss module made of a timeline event
L.eventLogMatchUnmatched = "unmatched"
L.eventLogMatchIgnored = "ignored"
L.eventLogMatchNotReported = "not reported"
L.eventLogWarningReplaced = "replaced" -- What a boss module made of a Blizzard encounter warning
L.eventLogWarningCaptured = "captured"
L.eventLogWarningBlocked = "blocked"
L.eventLogWarningDefault = "default"

-----------------------------------------------------------------------
-- Keystones.lua
--

L.keys = "Keys"

L.keystoneTitle = "BigWigs Keystones"
L.keystoneHeaderParty = "Party"
L.keystoneRefreshParty = "Refresh Party"
L.keystoneHeaderGuild = "Guild"
L.keystoneRefreshGuild = "Refresh Guild"
L.keystoneLevelTooltip = "Keystone level: |cFFFFFFFF%s|r"
L.keystoneMapTooltip = "Dungeon: |cFFFFFFFF%s|r"
L.keystoneRatingTooltip = "Mythic+ rating: |cFFFFFFFF%d|r"
L.keystoneHiddenTooltip = "The player has chosen to hide this information."
L.keystoneTabOnline = "Online"
L.keystoneTabAlts = "Alts"
L.keystoneTabTeleports = "Teleports"
L.keystoneHeaderMyCharacters = "My Characters"
L.keystoneTeleportNotLearned = "The teleport spell '|cFFFFFFFF%s|r' is |cFFFF4411not learned|r yet."
L.keystoneTeleportOnCooldown = "The teleport spell '|cFFFFFFFF%s|r' is currently |cFFFF4411on cooldown|r for %d |4hour:hours; and %d |4minute:minutes;."
L.keystoneTeleportReady = "The teleport spell '|cFFFFFFFF%s|r' is |cFF33FF99ready|r, click to cast it."
L.keystoneTeleportInCombat = "You cannot teleport here whilst you are in combat."
L.keystoneTabHistory = "History"
L.keystoneHeaderThisWeek = "This Week"
L.keystoneHeaderOlder = "Older"
L.keystoneScoreGainedTooltip = "Score Gained: |cFFFFFFFF+%d|r\nDungeon Score: |cFFFFFFFF%d|r"
L.keystoneCompletedTooltip = "Completed in time: |cFFFFFFFF%d min %d sec|r\nTime Limit: |cFFFFFFFF%d min %d sec|r"
L.keystoneFailedTooltip = "Failed to complete in time: |cFFFFFFFF%d min %d sec|r\nTime Limit: |cFFFFFFFF%d min %d sec|r"
L.keystoneExplainer = "A collection of various tools to improve the Mythic+ experience."
L.keystoneAutoSlot = "Auto insert keystone"
L.keystoneAutoSlotDesc = "Automatically insert your keystone into the slot when opening the keystone holder."
L.keystoneAutoSlotMessage = "Automatically inserted %s into the keystone slot."
L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t Keystone Auto Inserted"
L.keystoneModuleName = "Mythic+"
L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
L.keystoneStartMessage = "%s +%d begins now!" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
L.keystoneCountdownExplainer = "When you start a Mythic+ dungeon a countdown will play. Choose what voice you'd like to hear and when you want the countdown to start.\n\n"
L.keystoneCountdownBeginsDesc = "Choose how much time should be remaining on the Mythic+ start timer when the countdown will begin to play."
L.keystoneCountdownBeginsSound = "Play a sound when the Mythic+ countdown starts"
L.keystoneCountdownEndsSound = "Play a sound when the Mythic+ countdown ends"
L.keystoneViewerTitle = "Keystone Viewer"
L.keystoneHideGuildTitle = "Hide my keystone from my guild members"
L.keystoneHideGuildDesc = "|cffff4411Not recommended.|r This feature will prevent your guild members seeing what keystone you have. Anyone in your group will still be able to see it."
L.keystoneHideGuildWarning = "Disabling the ability for your guild members to see your keystone is |cffff4411not recommended|r.\n\nAre you sure you want to do this?"
L.keystoneAutoShowEndOfRun = "Show when the Mythic+ is over"
L.keystoneAutoShowEndOfRunDesc = "Automatically show the keystone viewer when when the Mythic+ dungeon is over.\n\n|cFF33FF99This can help you see what new keystones your party has received.|r"
L.keystoneViewerExplainer = "You can open the keystone viewer using the |cFF33FF99/key|r command or by clicking the button below.\n\n"
L.keystoneViewerOpen = "Open the keystone viewer"
L.keystoneViewerKeybindingExplainer = "\n\nYou can also set a keybinding to open the keystone viewer:\n\n"
L.keystoneViewerKeybindingDesc = "Choose a keybinding to open the keystone viewer."
L.keystoneClickToWhisper = "Click to open a whisper dialog"
L.keystoneClickToTeleportNow = "\nClick to teleport here"
L.keystoneClickToTeleportCooldown = "\nCannot teleport, spell on cooldown"
L.keystoneClickToTeleportNotLearned = "\nCannot teleport, spell not learned"
L.keystoneHistoryRuns = "%d Total"
L.keystoneHistoryRunsThisWeekTooltip = "Total amount of dungeons this week: |cFFFFFFFF%d|r"
L.keystoneHistoryRunsOlderTooltip = "Total amount of dungeons before this week: |cFFFFFFFF%d|r"
L.keystoneHistoryScore = "+%d Score"
L.keystoneHistoryScoreThisWeekTooltip = "Total score gained this week: |cFFFFFFFF+%d|r"
L.keystoneHistoryScoreOlderTooltip = "Total score gained before this week: |cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
L.keystoneTeleportTip = "Click the dungeon name below to |cFF33FF99TELEPORT|r directly to the dungeon entrance."
L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|aThis is a timerunning character." -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
L.keystoneSlashKeys = "Also register the |cFF33FF99/keys|r slash command"
L.keystoneSlashKeystone = "Also register the |cFF33FF99/keystone|r slash command"
L.unavailableWhilstInCombat = "Unavailable whilst in combat"

-- It doesn't really matter what you call it as long as it's recognizable and limited to ~6 characters
L.keystoneShortName_TheRookery = "ROOK"
L.keystoneShortName_DarkflameCleft = "DFC"
L.keystoneShortName_PrioryOfTheSacredFlame = "PRIORY"
L.keystoneShortName_CinderbrewMeadery = "BREW"
L.keystoneShortName_OperationFloodgate = "FLOOD"
L.keystoneShortName_TheaterOfPain = "TOP"
L.keystoneShortName_TheMotherlode = "ML"
L.keystoneShortName_OperationMechagonWorkshop = "WORK"
L.keystoneShortName_EcoDomeAldani = "ECODOME"
L.keystoneShortName_HallsOfAtonement = "HOA"
L.keystoneShortName_AraKaraCityOfEchoes = "ARAK"
L.keystoneShortName_TazaveshSoleahsGambit = "GAMBIT"
L.keystoneShortName_TazaveshStreetsOfWonder = "STREET"
L.keystoneShortName_TheDawnbreaker = "DAWN"
L.keystoneShortName_BlackRookHold = "BRH"
L.keystoneShortName_CourtOfStars = "COS"
L.keystoneShortName_DarkheartThicket = "DHT"
L.keystoneShortName_EyeOfAzshara = "EOA"
L.keystoneShortName_HallsOfValor = "HOV"
L.keystoneShortName_MawOfSouls = "MOS"
L.keystoneShortName_NeltharionsLair = "NL"
L.keystoneShortName_TheArcway = "ARCWAY"
L.keystoneShortName_VaultOfTheWardens = "VOTW"
L.keystoneShortName_ReturnToKarazhanLower = "LKARA"
L.keystoneShortName_ReturnToKarazhanUpper = "UKARA"
L.keystoneShortName_CathedralOfEternalNight = "COEN"
L.keystoneShortName_SeatOfTheTriumvirate = "SEAT"
L.keystoneShortName_WindrunnerSpire = "SPIRE"
L.keystoneShortName_MagistersTerrace = "MT"
L.keystoneShortName_MaisaraCaverns = "CAVERN"
L.keystoneShortName_NexusPointXenas = "XENAS"
L.keystoneShortName_AlgetharAcademy = "AA"
L.keystoneShortName_Skyreach = "SKY"
L.keystoneShortName_PitOfSaron = "PIT"
L.keystoneShortName_KingsRest = "KINGS"
L.keystoneShortName_TempleOfSethraliss = "TEMPLE"
L.keystoneShortName_RubyLifePools = "POOLS"
L.keystoneShortName_TheBlindingVale = "VALE"
L.keystoneShortName_VoidscarArena = "ARENA"
L.keystoneShortName_DenOfNalorakk = "DEN"
L.keystoneShortName_MurderRow = "MURDER"
L.keystoneShortName_AltarOfFangs = "ALTAR"

-- These short names are for the bar that shows during the Mythic+ countdown
-- Use the real dungeon names but make them shorter to fit on the bar better
L.keystoneShortName_TheRookery_Bar = "Rookery"
L.keystoneShortName_DarkflameCleft_Bar = "Darkflame"
L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "Priory"
L.keystoneShortName_CinderbrewMeadery_Bar = "Cinderbrew"
L.keystoneShortName_OperationFloodgate_Bar = "Floodgate"
L.keystoneShortName_TheaterOfPain_Bar = "Theater"
L.keystoneShortName_TheMotherlode_Bar = "Motherlode"
L.keystoneShortName_OperationMechagonWorkshop_Bar = "Workshop"
L.keystoneShortName_EcoDomeAldani_Bar = "Eco-Dome"
L.keystoneShortName_HallsOfAtonement_Bar = "Halls"
L.keystoneShortName_AraKaraCityOfEchoes_Bar = "Ara-Kara"
L.keystoneShortName_TazaveshSoleahsGambit_Bar = "Gambit"
L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "Streets"
L.keystoneShortName_TheDawnbreaker_Bar = "Dawnbreaker"
L.keystoneShortName_BlackRookHold_Bar = "Black Rook"
L.keystoneShortName_CourtOfStars_Bar = "Court"
L.keystoneShortName_DarkheartThicket_Bar = "Darkheart"
L.keystoneShortName_EyeOfAzshara_Bar = "Eye"
L.keystoneShortName_HallsOfValor_Bar = "Halls"
L.keystoneShortName_MawOfSouls_Bar = "Maw"
L.keystoneShortName_NeltharionsLair_Bar = "Lair"
L.keystoneShortName_TheArcway_Bar = "Arcway"
L.keystoneShortName_VaultOfTheWardens_Bar = "Vault"
L.keystoneShortName_ReturnToKarazhanLower_Bar = "Lower Kara"
L.keystoneShortName_ReturnToKarazhanUpper_Bar = "Upper Kara"
L.keystoneShortName_CathedralOfEternalNight_Bar = "Cathedral"
L.keystoneShortName_SeatOfTheTriumvirate_Bar = "Seat"
L.keystoneShortName_WindrunnerSpire_Bar = "Spire"
L.keystoneShortName_MagistersTerrace_Bar = "Terrace"
L.keystoneShortName_MaisaraCaverns_Bar = "Caverns"
L.keystoneShortName_NexusPointXenas_Bar = "Xenas"
L.keystoneShortName_AlgetharAcademy_Bar = "Academy"
L.keystoneShortName_Skyreach_Bar = "Skyreach"
L.keystoneShortName_PitOfSaron_Bar = "Pit"
L.keystoneShortName_KingsRest_Bar = "Kings"
L.keystoneShortName_TempleOfSethraliss_Bar = "Temple"
L.keystoneShortName_RubyLifePools_Bar = "Pools"
L.keystoneShortName_TheBlindingVale_Bar = "Vale"
L.keystoneShortName_VoidscarArena_Bar = "Arena"
L.keystoneShortName_DenOfNalorakk_Bar = "Den"
L.keystoneShortName_MurderRow_Bar = "Murder"
L.keystoneShortName_AltarOfFangs_Bar = "Altar"

-- Instance Keys "Who has a key?"
L.instanceKeysTitle = "Who has a key?"
L.instanceKeysDesc = "When you enter a Mythic dungeon, the players that have a keystone for that dungeon will be displayed as a list.\n\n"
L.instanceKeysTest8 = "|cFF00FF98Monk:|r +8"
L.instanceKeysTest10 = "|cFFFF7C0ADruid:|r +10"
L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d (%s)" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
L.instanceKeysShowAll = "Always show all players"
L.instanceKeysShowAllDesc = "Enabling this option will show all players in the list, even if their keystone doesn't belong to the dungeon you are in."
L.instanceKeysOtherDungeonColor = "Other dungeon color"
L.instanceKeysOtherDungeonColorDesc = "Choose the font color for players that have keystones that don't belong to the dungeon you are in."
L.instanceKeysEndOfRunDesc = "By default the list will only show when you enter a mythic dungeon. Enabling this option will also show the list when the Mythic+ is over."
L.instanceKeysHideTitle = "Hide title"
L.instanceKeysHideTitleDesc = "Hide the \"Who has a key?\" title."

-- Challenges UI Decoration
L.partyRatingHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tParty Rating"
L.dungeonScoreString = "|c%s%03d|r |cFFFFFFFF+%02d|r |cFF%s%02d:%02d|r |c%s(%s)|r"
L.dungeonScoreNoDataString = "|cFFFFFFFFNo data|r |c%s(%s)|r"
L.dungeonTeleportHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tTeleport"

-- Progress %
L.progressPercent = "Progress %"
L.progressPercentDesc = "Tools to help you calculate how much Mythic+ progress you will gain from each NPC you kill."
L.progressPercentTooltip = "Show progress % in tooltips when mousing over enemy NPCs"
L.progressPercentTooltipText = {
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgress: %s%%",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgress: %s%% (%d)",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgress: %s%% (%d/%d)",
}
L.progressPercentNameplate = "Show progress % on nameplates of enemy NPCs"
L.progressCurrentPull = "Current Pull"
L.progressCurrentPullDesc = "Show total progress you will gain from the current group of NPCs you are in combat with.\n\nNOT YET FUNCTIONAL!"
L.settingsForCurrentTarget = "Settings for your current target"
L.settingsForOtherTargets = "Settings for all other targets"

-----------------------------------------------------------------------
-- LFGTimer.lua
--

L.lfgTimerTitle = "LFG Timer"
L.lfgTimerExplainer = "Whenever the LFG queue popup appears, BigWigs will create a timer bar telling you how long you have to accept the queue.\n\n"
L.soundChannel = "Sound Channel"
L.masterVolume = "Master Volume"
L.dialog = "Dialog"

-----------------------------------------------------------------------
-- PLUGINS
-----------------------------------------------------------------------

L.general = "General"
L.advanced = "Advanced"
L.comma = ", "
L.reset = "Reset"
L.resetDesc = "Reset the above settings to their default values."
L.resetAll = "Reset all"
L.resetAllDesc = "Reset all the settings related to '%s' including any anchor positioning."
L.startTest = "Start Test"
L.stopTest = "Stop Test"
L.always = "Always"
L.never = "Never"

L.positionX = "X Position"
L.positionY = "Y Position"
L.positionExact = "Exact Positioning"
L.positionDesc = "Type in the box or move the slider if you need exact positioning from the anchor."
L.copyCustomAnchorWidth = "Copy Custom Anchor Width"
L.copyCustomAnchorWidthDesc = "Overwrite your width setting with the width of the custom anchor."
L.width = "Width"
L.height = "Height"
L.size = "Size"
L.sizeDesc = "Normally you set the size by dragging the anchor. If you need an exact size you can use this slider or type the value into the box."
L.fontSizeDesc = "Adjust the font size using the slider or type the value into the box which has a much higher maximum of 200."
L.disabled = "Disabled"
L.disableDesc = "You are about to disable the feature '%s' which is |cffff4411not recommended|r.\n\nAre you sure you want to do this?"
L.keybinding = "Keybinding"
L.dragToResize = "Drag to resize"
L.cannotMoveInCombat = "You cannot move this whilst you're in combat."

-- Anchor Points / Grow Directions
L.UP = "Up"
L.DOWN = "Down"
L.TOP = "Top"
L.RIGHT = "Right"
L.BOTTOM = "Bottom"
L.LEFT = "Left"
L.TOPRIGHT = "Top Right"
L.TOPLEFT = "Top Left"
L.BOTTOMRIGHT = "Bottom Right"
L.BOTTOMLEFT = "Bottom Left"
L.CENTER = "Center"
L.CENTER_HORIZONTAL = "Center-Horizontal"
L.CENTER_VERTICAL = "Center-Vertical"
L.customAnchorPoint = "Advanced: Custom anchor point"
L.sourcePoint = "Source Point"
L.destinationPoint = "Destination Point"
L.drawStrata = "Strata"
L.medium = "Medium"
L.low = "Low"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "AltPower"
L.altPowerDesc = "The AltPower display will only appear for bosses that apply AltPower to players, which is extremely rare. The display measures the amount of 'Alternative Power' you and your group has, displaying it in a list. To move the display around, please use the test button below."
L.toggleDisplayPrint = "The display will show next time. To disable it completely for this encounter, you need to toggle it off in the encounter options."
L.disabledDisplayDesc = "Disable the display for all modules that use it."
L.test = "Test"
L.altPowerTestDesc = "Show the 'Alternative Power' display, allowing you to move it, and simulating the power changes you would see on a boss encounter."
L.yourPowerBar = "Your Power Bar"
L.barColor = "Bar color"
L.barTextColor = "Bar text color"
L.additionalWidth = "Additional Width"
L.additionalHeight = "Additional Height"
L.additionalSizeDesc = "Add to the size of the standard display by adjusting this slider, or type the value into the box which has a much higher maximum of 100."
L.yourPowerTest = "Your Power: %d" -- Your Power: 42
L.yourAltPower = "Your %s: %d" -- e.g. Your Corruption: 42
L.player = "Player %d" -- Player 7
L.disableAltPowerDesc = "Globally disable the AltPower display, it will never show for any boss encounter."

-----------------------------------------------------------------------
-- Auras.lua
--

L.auras = "Auras" -- Buffs/Debuffs
L.aurasDesc = "BigWigs can help you keep track of when boss debuffs are applied to you by displaying them as icons.\n|cFF33FF99This can help you by displaying critical debuffs separately from your normal debuffs.|r\n\n"
L.onlyActiveDuringBosses = "Only active during bosses"
L.onlyActiveDuringBossesDesc = "Enabling this option means you will only ever see debuffs during a boss encounter, and not during trash fights."
L.onlyActiveInRaids = "Only active in raids"
L.onlyActiveInRaidsDesc = "Enabling this option means you will only ever see debuffs in raids, and not in dungeons or other zones."

L.createTestAura = "Create Test Aura"
L.showDispelType = "Show Dispel Type Indicator"
L.showDispelTypeDesc = "Show an icon on the aura if it has a dispel type."
L.dispelType = "Dispel Type Indicator"
L.iconSize = "Icon Size"
L.iconSpacing = "Icon Spacing"
L.showCooldown = "Show Cooldown Spiral"
L.showCooldownText = "Show Cooldown Text"
L.cooldownDecimalsThreshold = "Decimals Threshold"
L.cooldownDecimalsThresholdDesc = "At which threshold in seconds should decimal points be shown."
L.cooldownTextScale = "Cooldown Text Scale"
L.growthDirection = "Icon Growth Direction"
L.aurasOnYou = "Auras On You"
L.aurasOnYouDesc = "Customize the icons for auras that apply to you.\n\n"
L.aurasOnAnother = "Auras On Another"
L.aurasOnAnotherDesc = "Choose a specific player and then customize the icons for auras that apply to them.\n\n"
L.chooseAPlayer = "Choose a player"
L.theOtherTank = "Automatically find a tank"
L.theOtherTankDesc = "Show boss debuffs on the first tank in your group that isn't you. (Current: %s)"
L.onlyWhenYouAreTank = "Only show when you are also a tank"
L.playerInYourGroup = "A player in your group"
L.tankIndicator = "Tank Indicator"
L.maxIcons = "Max Icons"
L.maxIconsDesc = "The maximum amount of icons to be displayed."
L.aurasHelpTip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBigWigs: You can now see your boss debuffs as icons, or even the boss debuffs of another player (e.g. a tank)."

L.aurasTestAnchorText = "Player\nAuras"
L.aurasTestTankAnchorText = "Tank\nAuras"

L.auraSounds = "Aura Sounds"
L.addAuraSpell = "Add Spell"
L.addAuraSpellDesc = "You can add spells you currently know by name, but it is always best to use the spell ID from logs."
L.invalidSpell = "Invalid spell"
L.bossDebuffsOnYou = "Boss Debuffs On You"
L.bossDebuffsOnTank = "Boss Debuffs On Tank"
L.showCountText = "Show Stacks"
L.cooldownText = "Cooldown Duration"
L.countText = "Applications"
L.target = "Target"
L.myself = "Myself"
L.trigger = "Trigger"
L.remove = "Remove"
L.throttle = "Throttle"
L.throttleDesc = "How regularly this sound is allowed to play (in seconds) between each time the aura is triggered. If set to 0, the sound will play every time the aura triggers."
L.auraSoundTankDesc = "Detects auras on the first player in your group with the \"tank\" role that isn't you. (Current: %s)"
L.onlyPlayWhenYouAreTank = "Only play when you are also a tank"
L.onlyPlayWhenYouAreTankDesc = "Enabling this option means the sound will only play if both you and the target have the \"tank\" role."
L.boss = "Boss"
L.auraSoundBossDesc = "Detects auras on any unit shown on your boss frames during an encounter."
L.enemy = "Enemy"
L.auraSoundEnemyDesc = "Detects auras on visible nameplates (enemy nameplates must be enabled). Cannot distinguish between friendly and hostile nameplates."
L.confirmRemoveAuraSound = "Are you sure you want to remove the aura sound for |cfffed000%s|r (%d)?"

-----------------------------------------------------------------------
-- AutoReply.lua
--

L.autoReply = "Auto Reply"
L.autoReplyDesc = "Automatically reply to whispers when engaged in a boss encounter."
L.responseType = "Response Type"
L.autoReplyFinalReply = "Also whisper when leaving combat"
L.guildAndFriends = "Guild & Friends"
L.everyoneElse = "Everyone else"

L.autoReplyBasic = "I'm busy in combat with a boss encounter."
L.autoReplyNormal = "I'm busy in combat with '%s'."
L.autoReplyAdvanced = "I'm busy in combat with '%s' (%s) and %d/%d people are alive."
L.autoReplyExtreme = "I'm busy in combat with '%s' (%s) and %d/%d people are alive: %s"

L.autoReplyLeftCombatBasic = "I am no longer in combat with a boss encounter."
L.autoReplyLeftCombatNormalWin = "I won against '%s'."
L.autoReplyLeftCombatNormalWipe = "I lost against '%s'."
L.autoReplyLeftCombatAdvancedWin = "I won against '%s' with %d/%d people alive."
L.autoReplyLeftCombatAdvancedWipe = "I lost against '%s' at: %s"

-----------------------------------------------------------------------
-- Bars.lua
--

L.bars = "Bars"
L.style = "Style"
L.bigWigsBarStyleName_Default = "Default"
L.bigWigsBarStyleName_Blizzard = "Blizzard"
L.testBarsBtn = "Create Test Bar"
L.testBarsBtn_desc = "Creates a bar for you to test your current display settings with."

L.toggleAnchorsBtnShow = "Show Moving Anchors"
L.toggleAnchorsBtnHide = "Hide Moving Anchors"
L.toggleAnchorsBtnHide_desc = "Hide all the moving anchors, locking everything in place."
L.toggleBarsAnchorsBtnShow_desc = "Show all the moving anchors, allowing you to move the bars."

L.emphasizeAt = "Emphasize at... (seconds)"
L.growingUpwards = "Grow upwards"
L.growingUpwardsDesc = "Toggle growing upwards or downwards from the anchor."
L.texture = "Texture"
L.emphasize = L.EMPHASIZE

L.enable = "Enable"
L.move = "Move"
L.moveDesc = "Moves bars that are close to expiring to the expiring bars anchor. If this option is off, expiring bars will simply change size and color."
L.moveAt = "Move at... (seconds)"
L.normalBars = "Normal Bars"
L.expiringBars = "Expiring Bars"
L.expiringBarsDesc = "When a normal bar is close to expiring, it automatically becomes an expiring bar. Expiring bars can move to a separate anchor and change size and color to draw your attention."
L.align = "Align"
L.alignText = "Align Text"
L.alignTime = "Align Time"
L.time = "Time"
L.timeDesc = "Whether to show or hide the time left on the bars."
L.textDesc = "Whether to show or hide the text displayed on the bars."
L.icon = "Icon"
L.iconDesc = "Shows or hides the bar icons."
L.iconPosition = "Icon Position"
L.iconPositionDesc = "Choose where on the bar the icon should be positioned."
L.iconTooltip = "Icon Tooltip"
L.iconTooltipDesc = "Show a tooltip when you mouse over the icon with information about the boss ability."
L.detachedIcon = "Detached Icon"
L.iconOffset = "Icon Offset"
L.iconWidthOffset = "Icon Width Offset"
L.barHeightOffset = "Bar Height Offset"
L.font = "Font"
L.restart = "Restart"
L.restartDesc = "Restarts expiring bars so they start from a full bar again."
L.fill = "Fill"
L.fillDesc = "Fills the bars up instead of draining them."
L.spacing = "Spacing"
L.spacingDesc = "Change the space between each bar."
L.visibleBarLimit = "Visible bar limit"
L.visibleBarLimitDesc = "Set the maximum amount of bars that are visible at the same time."
L.backgroundEmptyOnly = "Empty Area Only"
L.backgroundEmptyOnlyDesc = "Only show the background in the empty part of the bar, preventing it from showing through a transparent bar color."

L.localTimer = "Local"
L.timerFinished = "%s: Timer [%s] finished."
L.customBarStarted = "Custom bar '%s' started by %s user %s."
L.sendCustomBar = "Sending custom bar '%s' to BigWigs and DBM users."

L.requiresLeadOrAssist = "This function requires raid leader or raid assist."
L.encounterRestricted = "This function can't be used during an encounter."
L.wrongCustomBarFormat = "Incorrect format. A correct example is: /raidbar 20 text"
L.wrongTime = "Invalid time specified. <time> can be either a number in seconds, a M:S pair, or Mm. For example 5, 1:20 or 2m."

L.wrongBreakFormat = "Must be between 1 and 60 minutes. A correct example is: /break 5"
L.sendBreak = "Sending a break timer to BigWigs and DBM users."
L.breakStarted = "Break timer started by %s user %s."
L.breakStopped = "Break timer cancelled by %s."
L.breakBar = "Break time"
L.breakMinutes = "Break ends in %d |4minute:minutes;!"
L.breakSeconds = "Break ends in %d |4second:seconds;!"
L.breakFinished = "Break time is now over!"

L.indicatorTitle = "Spell Indicators"
L.indicatorType_Deadly = "Deadly"
L.indicatorType_Bleed = "Bleed"
L.indicatorType_Magic = "Magic"
L.indicatorType_Dispels = "Dispels"
L.indicatorType_Tank = "Tank"
L.indicatorType_Healer = "Healer"
L.indicatorType_Damager = "Damager"

L.spellIndicatorsPosition = "Spell Indicators Position"
L.spellIndicatorsPositionDesc = "Choose where on the bar the spell indicators should be positioned."
L.spellIndicatorsOffset = "Spell Indicators Offset"
L.spellIndicatorSize = "Spell Indicator Size"
L.spellIndicatorSizeDropdown_Large1 = "Large (1 indicator)"
L.spellIndicatorSizeDropdown_Large2 = "Large (2 indicators)"
L.spellIndicatorSizeDropdown_Large3 = "Large (3 indicators)"
L.spellIndicatorSizeDropdown_Small4 = "Small (4 indicators)"
L.spellIndicatorSizeDropdown_Small2 = "Small (2 indicators)"

-----------------------------------------------------------------------
-- BossBlock.lua
--

L.bossBlock = "Boss Block"
L.bossBlockDesc = "Configure the various things you can block during a boss encounter.\n\n"
L.bossBlockAudioDesc = "Configure what audio to mute during a boss encounter.\n\nAny option here that is |cff808080greyed out|r has been disabled in WoW's sound options.\n\n"
L.movieBlocked = "You've seen this movie before, skipping it."
L.blockEmotes = "Block middle-screen emotes"
L.blockEmotesDesc = "Some bosses show emotes for certain abilities, these messages are both way too long and descriptive. We try to produce smaller, more fitting messages that do not interfere with the gameplay, and don't tell you specifically what to do.\n\nPlease note: Boss emotes will still be visible in chat if you wish to read them."
L.blockMovies = "Block repeated movies"
L.blockMoviesDesc = "Boss encounter movies will only be allowed to play once (so you can watch each one) and will then be blocked."
L.blockFollowerMission = "Block follower mission popups"
L.blockFollowerMissionDesc = "Follower mission popups show for a few things, but mainly when a follower mission is completed.\n\nThese popups can cover up critical parts of your UI during a boss fight, so we recommend blocking them."
L.blockGuildChallenge = "Block guild challenge popups"
L.blockGuildChallengeDesc = "Guild challenge popups show for a few things, mainly when a group in your guild completes a heroic dungeon or a challenge mode dungeon.\n\nThese popups can cover up critical parts of your UI during a boss fight, so we recommend blocking them."
L.blockSpellErrors = "Block spell failed messages"
L.blockSpellErrorsDesc = "Messages such as \"Spell is not ready yet\" that usually show at the top of the screen will be blocked."
L.blockZoneChanges = "Block zone changed messages"
L.blockZoneChangesDesc = "The messages that show in the middle-top of the screen when you move into a new zone such as '|cFF33FF99Stormwind|r' or '|cFF33FF99Orgrimmar|r' will be blocked."
L.audio = "Audio"
L.music = "Music"
L.ambience = "Ambient Sounds"
L.sfx = "Sound Effects"
L.errorSpeech = "Error Speech"
L.disableMusic = "Mute music (recommended)"
L.disableAmbience = "Mute ambient sounds (recommended)"
L.disableSfx = "Mute sound effects (not recommended)"
L.disableErrorSpeech = "Mute error speech (recommended)"
L.disableAudioDesc = "The '%s' option in WoW's sound options will be turned off, then turned back on when the boss encounter is over. This can help you focus on warning sounds from BigWigs."
L.blockTooltipQuests = "Block tooltip quest objectives"
L.blockTooltipQuestsDesc = "When you need to kill a boss for a quest, it will usually show as '0/1 complete' in the tooltip when you place your mouse over the boss. This will be hidden whilst in combat with that boss to prevent the tooltip growing very large."
L.blockObjectiveTracker = "Hide quest tracker"
L.blockObjectiveTrackerDesc = "The quest objective tracker will be hidden during a boss encounter to clear up screen space.\n\nThis will NOT happen if you are in a mythic+ or are tracking an achievement."

L.blockTalkingHead = "Hide 'Talking Head' NPC dialog popup"
L.blockTalkingHeadDesc = "The 'Talking Head' is a popup dialog box that has an NPC head and NPC chat text at the middle-bottom of your screen that |cffff4411sometimes|r shows when an NPC is talking.\n\nYou can choose the different types of instances where this should be blocked from showing.\n\n|cFF33FF99Please Note:|r\n 1) This feature will allow the NPC voice to continue playing so you can still hear it.\n 2) For safety, only specific talking heads will be blocked. Anything special or unique, such as a one-time quest, will not be blocked."
L.blockTalkingHeadDungeons = "Normal & Heroic Dungeons"
L.blockTalkingHeadMythics = "Mythic & Mythic+ Dungeons"
L.blockTalkingHeadRaids = "Raids"
L.blockTalkingHeadTimewalking = "Timewalking (Dungeons & Raids)"
L.blockTalkingHeadScenarios = "Scenarios"
L.blockTalkingHeadDelves = "Delves"

L.redirectPopups = "Redirect popup banners to BigWigs messages"
L.redirectPopupsDesc = "Popup banners in the middle of your screen such as the '|cFF33FF99vault slot unlocked|r' banner will instead be displayed as BigWigs messages. These banners can be quite large, last a long time, and block your ability to click through them."
L.redirectPopupsColor = "Color of the redirected message"
L.blockDungeonPopups = "Block dungeon popup banners"
L.blockDungeonPopupsDesc = "The popup banners that show when entering a dungeon can sometimes contain text which is very long. Enabling this feature will completely block them."
L.itemLevel = "Item Level %d"
L.newRespawnPoint = "New Respawn Point"
L.playerLevel = "Level %d"

L.userNotifySfx = "Sound Effects were disabled by BossBlock, forcing it back on."
L.userNotifyMusic = "Music was disabled by BossBlock, forcing it back on."
L.userNotifyAmbience = "Ambience was disabled by BossBlock, forcing it back on."
L.userNotifyErrorSpeech = "Error speech was disabled by BossBlock, forcing it back on."

L.subzone_grand_bazaar = "Grand Bazaar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "Port of Zandalar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "Eastern Transept" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "Colors"

L.text = "Text"
L.textShadow = "Text Shadow"
L.expiring_normal = "Normal"
L.expiring = "Expiring"
L.emphasized = "Emphasized"

L.resetColorsDesc = "Resets the above colors to their defaults."
L.resetAllColorsDesc = "If you've customized colors for any boss encounter settings, this button will reset ALL of them so the colors defined here will be used instead."

L.red = "Red"
L.redDesc = "General encounter warnings."
L.blue = "Blue"
L.blueDesc = "Warnings for things that affect you directly such as a debuff being applied to you."
L.orange = "Orange"
L.yellow = "Yellow"
L.green = "Green"
L.greenDesc = "Warnings for good things that happen such as a debuff being removed from you."
L.cyan = "Cyan"
L.cyanDesc = "Warnings for encounter status changes such as advancing to the next stage."
L.purple = "Purple"
L.purpleDesc = "Warnings for tank specific abilities such as stacks of a tank debuff."

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "Text countdown"
L.textCountdownDesc = "Show a visual counter during a count down."
L.countdownColor = "Countdown color"
L.countdownVoice = "Countdown voice"
L.countdownTest = "Test countdown"
L.countdownAt = "Countdown at... (seconds)"
L.countdownAt_desc = "Choose how much time should be remaining on a boss ability (in seconds) when the countdown begins."
L.countdown = "Countdown"
L.countdownDesc = "The countdown feature involves a spoken audio countdown and a visual text countdown. It is rarely enabled by default, but you can enable it for any boss ability when looking at the specific boss encounter settings."
L.countdownAudioHeader = "Spoken Audio Countdown"
L.countdownTextHeader = "Visual Text Countdown"
L.resetCountdownDesc = "Resets all the above countdown settings to their defaults."
L.resetAllCountdownDesc = "If you've selected custom countdown voices for any boss encounter settings, this button will reset ALL of them as well as resetting all the above countdown settings to their defaults."

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "InfoBox"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "Route output from this addon through the BigWigs message display. This display supports icons, colors and can show up to 4 messages on the screen at a time. Newly inserted messages will grow in size and shrink again quickly to notify the user."
L.emphasizedSinkDescription = "Route output from this addon through the BigWigs Emphasized message display. This display supports text and colors, and can only show one message at a time."
L.toggleMessagesAnchorsBtnShow_desc = "Show all the moving anchors, allowing you to move the messages."

L.testMessagesBtn = "Create Test Message"
L.testMessagesBtn_desc = "Creates a message for you to test your current display settings with."

L.bwEmphasized = "BigWigs Emphasized"
L.messages = "Messages"
L.emphasizedMessages = "Emphasized messages"
L.emphasizedDesc = "The point of an emphasized message is to get your attention by being a large message in the middle of your screen. It is rarely enabled by default, but you can enable it for any boss ability when looking at the specific boss encounter settings."
L.uppercase = "UPPERCASE"
L.uppercaseDesc = "All emphasized messages will be converted to UPPERCASE."

L.useIcons = "Use icons"
L.useIconsDesc = "Show icons next to messages."
L.classColors = "Class colors"
L.classColorsDesc = "Messages will sometimes contain player names. Enabling this option will color those names using class colors."
L.chatFrameMessages = "Chat frame messages"
L.chatFrameMessagesDesc = "Outputs all BigWigs messages to the default chat frame in addition to the display setting."
L.chatFrameChoice = "Choose Chat Frame"
L.chatFrame = "Chat Frame %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "Font size"
L.none = "None"
L.thin = "Thin"
L.thick = "Thick"
L.outline = "Outline"
L.monochrome = "Monochrome"
L.monochromeDesc = "Toggles the monochrome flag, removing any smoothing of the font edges."
L.fontColor = "Font color"
L.slugRendering = "Slug Rendering"
L.slugRenderingDesc = "Fonts are rendered using the slug library. This can sometimes make fonts look sharper at large sizes, but can change the size of the outline. |cFF33FF99See sluglibrary.com for more info.|r"

L.displayTime = "Display time"
L.displayTimeDesc = "How long to display a message, in seconds"
L.fadeTime = "Fade time"
L.fadeTimeDesc = "How long to fade out a message, in seconds"

L.messagesOptInHeaderOff = "Boss mod messages 'opt-in' mode: Enabling this option will turn off messages across ALL of your boss modules.\n\nYou will need to go through each one and manually turn on the messages you want.\n\n"
L.messagesOptInHeaderOn = "Boss mod messages 'opt-in' mode is |cFF33FF99ACTIVE|r. To see boss mod messages, go into the settings of a specific boss ability and turn on the '|cFF33FF99Messages|r' option.\n\n"
L.messagesOptInTitle = "Boss mod messages 'opt-in' mode"
L.messagesOptInWarning = "|cffff4411WARNING!|r\n\nEnabling 'opt-in' mode will turn off messages across ALL of your boss modules. You will need to go through each one and manually turn on the messages you want.\n\nYour UI will now reload, are you sure?"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "Nameplates"
L.testNameplateIconBtn = "Show Test Icon"
L.testNameplateIconBtn_desc = "Creates a test icon for you to test your current display settings with on your targeted nameplate."
L.testNameplateTextBtn = "Show Text Test"
L.testNameplateTextBtn_desc = "Creates a test text for you to test your current text settings with on your targeted nameplate."
L.stopTestNameplateBtn = "Stop Tests"
L.stopTestNameplateBtn_desc = "Stops the icon and text tests on your nameplates."
L.noNameplateTestTarget = "You need to have a hostile target which is attackable selected to test nameplate functionality."
L.anchoring = "Anchoring"
L.growStartPosition = "Grow Start Position"
L.growStartPositionDesc = "The starting position for the first icon."
L.growDirection = "Grow Direction"
L.growDirectionDesc = "The direction the icons will grow from the starting position."
L.iconSpacingDesc = "Change the space between each icon."
L.nameplateIconSettings = "Icon Settings"
L.keepAspectRatio = "Keep Aspect Ratio"
L.keepAspectRatioDesc = "Keep the aspect ratio of the icon 1:1 instead of stretching it to fit the size of the frame."
L.iconColor = "Icon Color"
L.iconColorDesc = "Change the color of the icon texture."
L.desaturate = "Desaturate"
L.desaturateDesc = "Desaturate the icon texture."
L.zoom = "Zoom"
L.zoomDesc = "Zoom the icon texture."
L.showBorder = "Show Border"
L.showBorderDesc = "Show a border around the icon."
L.border = "Border"
L.borderColor = "Border Color"
L.borderSize = "Border Size"
L.borderOffset = "Border Offset"
L.borderName = "Border Name"
L.borderDispelColor = "Color border by dispel type"
L.showNumbers = "Show Numbers"
L.showNumbersDesc = "Show numbers on the icon."
L.cooldown = "Cooldown"
L.cooldownEmphasizeHeader = "By default, Emphasize is disabled (0 seconds). Setting it to 1 second or higher will enable Emphasize. This will allow you to set a different font color and font size for those numbers."
L.showCooldownSwipe = "Show Swipe"
L.showCooldownSwipeDesc = "Show a swipe on the icon when the cooldown is active."
L.showCooldownEdge = "Show Edge"
L.showCooldownEdgeDesc = "Show an edge on the cooldown when the cooldown is active."
L.inverse = "Inverse"
L.inverseSwipeDesc = "Invert the cooldown animations."
L.glow = "Glow"
L.enableExpireGlow = "Enable Expire Glow"
L.enableExpireGlowDesc = "Show a glow around the icon when the cooldown has expired."
L.glowColor = "Glow Color"
L.glowType = "Glow Type"
L.glowTypeDesc = "Change the type of glow that is shown around the icon."
L.nameplateTextSettings = "Text Settings"
L.fixate_test = "Fixate Test" -- Text that displays to test on the frame
L.glowAt = "Begin Glow (seconds)"
L.glowAt_desc = "Choose how many seconds on the cooldown should be remaining when the glow begins."
L.offsetX = "Offset X"
L.offsetY = "Offset Y"
L.headerIconSizeTarget = "Icon size of your current target"
L.headerIconSizeOthers = "Icon size of all other targets"
L.headerIconPositionTarget = "Icon position of your current target"
L.headerIconPositionOthers = "Icon position of all other targets"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "Pixel Glow"
L.autocastGlow = "Autocast Glow"
L.buttonGlow = "Button Glow"
L.procGlow = "Proc Glow"
L.speed = "Speed"
L.animation_speed_desc = "The speed at which the glow animation plays."
L.lines = "Lines"
L.lines_glow_desc = "The number of lines in the glow animation."
L.intensity = "Intensity"
L.intensity_glow_desc = "The intensity of the glow effect, higher means more sparks."
L.length = "Length"
L.length_glow_desc = "The length of the lines in the glow animation."
L.thickness = "Thickness"
L.thickness_glow_desc = "The thickness of the lines in the glow animation."
L.scale = "Scale"
L.scale_glow_desc = "The scale of the sparks in the animation."
L.startAnimation = "Start Animation"
L.startAnimation_glow_desc = "This glow has a starting animation, this will enable/disable that animation."

L.nameplateOptInHeaderOff = "\n\n\n\nBoss mod nameplates 'opt-in' mode: Enabling this option will turn off nameplates across ALL of your boss modules.\n\nYou will need to go through each one and manually turn on the nameplates you want.\n\n"
L.nameplateOptInHeaderOn = "\n\n\n\nBoss mod nameplates 'opt-in' mode is |cFF33FF99ACTIVE|r. To see boss mod nameplates, go into the settings of a specific boss ability and turn on the '|cFF33FF99Nameplates|r' option.\n\n"
L.nameplateOptInTitle = "Boss mod nameplates 'opt-in' mode"
L.nameplateOptInWarning = "|cffff4411WARNING!|r\n\nEnabling 'opt-in' mode will turn off nameplates across ALL of your boss modules. You will need to go through each one and manually turn on the nameplates you want.\n\nYour UI will now reload, are you sure?"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "Custom range indicator"
L.proximityTitle = "%d yd / %d |4player:players;" -- yd = yards (short)
L.proximity_name = "Proximity"
L.soundDelay = "Sound delay"
L.soundDelayDesc = "Specify how long BigWigs should wait between repeating the specified sound when someone is too close to you."

L.close = "Close"
L.closeProximityDesc = "Closes the proximity display.\n\nTo disable it completely for any encounter, you have to go into the options for the relevant boss module and toggle the 'Proximity' option off."
L.lock = "Lock"
L.lockDesc = "Locks the display in place, preventing moving and resizing."
L.title = "Title"
L.titleDesc = "Shows or hides the title."
L.background = "Background"
L.backgroundDesc = "Shows or hides the background."
L.toggleSound = "Toggle sound"
L.toggleSoundDesc = "Toggle whether or not the proximity window should beep when you're too close to another player."
L.soundButton = "Sound button"
L.soundButtonDesc = "Shows or hides the sound button."
L.closeButton = "Close button"
L.closeButtonDesc = "Shows or hides the close button."
L.showHide = "Show/hide"
L.abilityName = "Ability name"
L.abilityNameDesc = "Shows or hides the ability name above the window."
L.tooltip = "Tooltip"
L.tooltipDesc = "Shows or hides a spell tooltip if the Proximity display is currently tied directly to a boss encounter ability."

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "Countdown Type"
L.combatLog = "Automatic Combat Logging"
L.combatLogDesc = "Automatically start logging combat when a pull timer is started and end it when the encounter ends."

L.pull = "Pull"
L.engageSoundTitle = "Play a sound when a boss encounter has started"
L.pullStartedSoundTitle = "Play a sound when the pull timer is started"
L.pullStartedMessageTitle = "Show a message when the pull timer is started"
L.pullFinishedSoundTitle = "Play a sound when the pull timer is finished"
L.pullStartedBy = "Pull timer started by %s."
L.pullStopped = "Pull timer cancelled by %s."
L.pullStoppedCombat = "Pull timer cancelled because you entered combat."
L.pullIn = "Pull in %d sec"
L.sendPull = "Sending a pull timer to your group."
L.wrongPullFormat = "Invalid pull timer. A correct example is: /pull 5"
L.countdownBegins = "Begin Countdown"
L.countdownBegins_desc = "Choose how much time should be remaining on the pull timer (in seconds) when the countdown begins."
L.pullExplainer = "\n|cFF33FF99/pull|r will start a normal pull timer.\n|cFF33FF99/pull 7|r will start a 7 second pull timer, you can use any number.\nAlternatively, you can also set a keybinding below.\n\n"
L.pullKeybindingDesc = "Choose a keybinding for starting a pull timer."

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "Icons"
L.raidIconsDescription = "Some encounters might include elements such as bomb-type abilities targetted on a specific player, a player being chased, or a specific player might be of interest in other ways. Here you can customize which raid icons should be used to mark these players.\n\nIf an encounter only has one ability that is worth marking for, only the first icon will be used. One icon will never be used for two different abilities on the same encounter, and any given ability will always use the same icon next time.\n\n|cffff4411Note that if a player has already been marked manually, BigWigs will never change their icon.|r"
L.primary = "Primary"
L.primaryDesc = "The first raid target icon that an encounter script should use."
L.secondary = "Secondary"
L.secondaryDesc = "The second raid target icon that a encounter script should use."

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "Sounds"
L.soundsDesc = "BigWigs uses the 'Master' sound channel to play all of its sounds. If you find that sounds are too quiet or too loud, open WoW's sound settings and adjust the 'Master Volume' slider to a level you like.\n\nBelow you can globally configure the different sounds that play for specific actions, or set them to 'None' to disable them. If you only want to change a sound for a specific boss ability, that can be done at the boss encounter settings.\n\n"
L.oldSounds = "Old Sounds"

L.Alarm = "Alarm"
L.Info = "Info"
L.Alert = "Alert"
L.Long = "Long"
L.Warning = "Warning"
L.onyou = "A spell, buff, or debuff is on you"
L.underyou = "You need to move out of a spell under you"
L.privateaura = "Whenever a 'Private Aura' is on you"

L.customSoundDesc = "Play the selected custom sound instead of the one supplied by the module."
L.resetSoundDesc = "Resets the above sounds to their defaults."
L.resetAllCustomSound = "If you've customized sounds for any boss encounter settings, this button will reset ALL of them so the sounds defined here will be used instead."
L.soundResetPrint = "The module '|cFF436EEE%s|r' uses a custom sound called '|cFF436EEE%s|r' that no longer exists. Resetting to default."

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "Boss Statistics"
L.bossStatsDescription = "Recording of various boss-related statistics such as the amount of times you were victorious, the amount of times you were defeated, date of first victory, and the fastest victory. These statistics can be viewed on each boss's configuration screen, but will be hidden for bosses that have no recorded statistics."
L.createTimeBar = "Show 'Best Time' bar"
L.bestTimeBar = "Best Time"
L.healthPrint = "Health: %s."
L.healthFormat = "%s (%.1f%%)"
L.chatMessages = "Chat Messages"
L.newFastestVictoryOption = "New fastest victory"
L.victoryOption = "You were victorious"
L.defeatOption = "You were defeated"
L.bossHealthOption = "Boss health"
L.bossVictoryPrint = "You were victorious against '%s' after %s." -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "You were defeated by '%s' after %s." -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "New fastest victory: (-%s)" -- New fastest victory: (-COMBAT_DURATION)

-----------------------------------------------------------------------
-- Timeline.lua
--

L.timeline = "Timeline"
L.blizzTimelineSettings = "Blizzard Timeline Settings"
L.blizzTimelineSettingsNote = "|cffff4411These options just control the Blizzard settings and are here as a convenience.|r"
L.enableBlizzTimeline = "Enable Blizz timeline"
L.enableBlizzTimelineDesc = "This will show all boss encounter timers on the Blizzard timeline."
L.show_bars = "Show Bars From"
L.bigwigsEnhancedTimers = "BigWigs enhanced timers displayed as BigWigs bars |cFF33FF99(recommended)|r"
L.blizzBasicAsBars = "Blizzard basic timers displayed as BigWigs bars"
L.blizzBasicAsBlizzTimeline = "Blizzard basic timers displayed on the Blizzard timeline"
L.developerMode = "Developer Mode"
L.enhancedModeWarning = "WARNING!\n\nDisabling enhanced mode will disable many BigWigs features, including:\n\nBar colors, spell renames, counters, custom sound/voice, countdowns, bars on/off, extra messages, etc."
L.blizzTimelineEnhancedWarning = "WARNING!\n\nThe Blizzard timeline doesn't support BigWigs enhanced features. You will NOT get renamed spells and you will see inaccurate timers.\n\nAre you sure you want to enable it?"

-----------------------------------------------------------------------
-- Victory.lua
--

L.Victory = "Victory"
L.victoryHeader = "Configure the actions that should be taken after you defeat a boss encounter."
L.victorySound = "Play a victory sound"
L.victoryMessages = "Show boss defeat messages"
L.victoryMessageBigWigs = "Show the BigWigs message"
L.victoryMessageBigWigsDesc = "The BigWigs message is a simple \"boss has been defeated\" message."
L.victoryMessageBlizzard = "Show the Blizzard message"
L.victoryMessageBlizzardDesc = "The Blizzard message is a very large \"boss has been defeated\" animation in the middle of your screen."
L.defeated = "%s has been defeated"

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "Wipe"
L.wipeSoundTitle = "Play a sound when you wipe"
L.respawn = "Respawn"
L.showRespawnBar = "Show respawn bar"
L.showRespawnBarDesc = "Show a bar after you wipe on a boss displaying the time until the boss respawns."
