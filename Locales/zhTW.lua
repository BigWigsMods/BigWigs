local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "zhTW")
if not L then return end

L.tempRenameFeat = "現在，首領技能的進階設定 (>>) 可以為技能|cFF436EEE重新命名|r。"

-- API.lua
L.showAddonBar = "插件「|cFF436EEE%s|r」創建了「%s」計時器。"
L.requestAddonProfile = "插件「|cFF436EEE%s|r」剛才匯出了「|cFF33FF99%s|r」設定檔的字串。"
L.shortMinutesAndSeconds = "%d 分 %d 秒" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d 秒" -- 28 Seconds
L.shortSubTenSeconds = "%.1f 秒" -- 3.2 Seconds
L.accept = "接受"
L.cancel = "取消"
L.confirm_profile_swap = "插件 |cFF436EEE「%s」|r 想要將你的 BigWigs 設定檔自動切換為以下設定檔：\n\n|cFF33FF99「%s」|r\n\n你確定要切换嗎？"

-- Core.lua
L.berserk = "狂暴"
L.berserk_desc = "為首領狂暴顯示計時條及警報。"
L.altpower = "顯示替代能量"
L.altpower_desc = "顯示替代能量視窗，顯示團隊成員的替代能量值。"
L.infobox = "訊息盒"
L.infobox_desc = "顯示當前戰鬥相關的訊息。"
L.stages = "階段"
L.stages_desc = "啟用首領戰鬥中與階段相關的各種功能，例如階段轉換的訊息提示、階段持續時間的計時器等。"
L.warmup = "預備"
L.warmup_desc = "首領戰鬥開始之前的預備時間。"
L.proximity = "距離監視"
L.proximity_desc = "顯示距離監視器，列出離你過近的玩家。"
L.adds = "增援"
L.adds_desc = "啟用與首領戰鬥中出現的增援相關的各種功能。"
L.health = "生命值"
L.health_desc = "顯示與首領戰鬥中相關的生命值資訊。"
L.energy = "能量"
L.energy_desc = "啟用後，在首領戰鬥中顯示各種能量等級的資訊。"

L.already_registered = "|cffff0000警告：|r |cff00ff00%s|r（|cffffff00%s|r）在 BigWigs 中已經存在，但該模組仍試圖重新註冊；可能是因為更新失敗，導致你的插件資料夾中同時存在兩份相同模組的拷貝。建議刪除所有 BigWigs 資料夾並重新安裝。"

-- Loader / Options.lua
L.okay = "確定"
L.officialRelease = "你所使用的 BigWigs %s 為官方正式版（%s）。"
L.alphaRelease = "你所使用的 BigWigs %s 為「α測試版（%s）」。"
L.sourceCheckout = "你所使用的 BigWigs（%s）是直接從原始碼倉庫下載的版本。"
L.littlewigsOfficialRelease = "你所使用的 LittleWigs 為官方正式版（%s）。"
L.littlewigsAlphaRelease = "你所使用的 LittleWigs 為「α測試版（%s）」。"
L.littlewigsSourceCheckout = "你所使用的 LittleWigs 是直接從原始碼倉庫下載的版本。"
L.guildRelease = "你正在使用公會製作的 BigWigs，版本 %d，其基於官方版 %d。"
L.getNewRelease = "你的 BigWigs 已過期（輸入 /bwv 查看版本）。建議使用 CurseForge 客戶端進行快速更新，或前往 curseforge.com 或 addons.wago.io 手動下載最新版本。"
L.warnTwoReleases = "你的 BigWigs 已過期 2 個發行版！你的版本可能有錯誤、功能缺失或不正確的計時器。所以強烈建議你升級。"
L.warnSeveralReleases = "|cffff0000你的 BigWigs 已落後 %d 個版本！！強烈建議「立即更新」，以避免與其他隊友發生同步異常！|r"
L.warnOldBase = "你正在使用公會版 BigWigs（%d），但它所基於的官方版（%d）已經落後了 %d 個版本，可能會導致插件運作異常。"

L.tooltipHint = "|cffeda55f右擊|r打開選項。"
L.activeBossModules = "啟動首領模組："

L.oldVersionsInGroup = "你隊伍中的其他成員使用了舊版本的 BigWigs 或沒有使用 BigWigs。輸入 /bwv 可以獲得詳細資訊。" -- XXX needs updated
L.upToDate = "已更新："
L.outOfDate = "過期："
L.dbmUsers = "使用 DBM："
L.noBossMod = "沒有首領模組："
L.offline = "離線"

L.missingAddOnPopup = "缺少 |cFF436EEE%s|r 模組！"
L.missingAddOnRaidWarning = "缺少 |cFF436EEE%s|r 模組！無法為此區域提供計時條！"
L.outOfDateAddOnPopup = "|cFF436EEE%s|r 模組已過期！"
L.outOfDateAddOnRaidWarning = "|cFF436EEE%s|r 模組已過期！你使用的版本是 v%d.%d.%d，但最新版是 v%d.%d.%d。"
L.disabledAddOn = "|cFF436EEE%s|r 模組已被禁用，無法顯示計時器。"
L.removeAddOn = "請移除「|cFF436EEE%s|r」，其已被「|cFF436EEE%s|r」所取代。"
L.outOfDateContentPopup = "警告！\n更新 |cFF436EEE%s|r 模組後必需同步更新 |cFF436EEEBigWigs|r 核心，\n如果不更新，將會導致插件功能異常或無法運作。。"
L.outOfDateContentRaidWarning = "需要安裝版本 %2$d 的|cFF436EEEBigWigs|r 核心，才能使用 |cFF436EEE%1$s|r，但你目前使用的版本是 %3$d。"
L.addOnLoadFailedWithReason = "BigWigs 無法載入模組 |cFF436EEE%s|r，原因是 %q；請將此問題回報給 BigWigs 開發團隊！"
L.addOnLoadFailedUnknownError = "BigWigs 在載入模組 |cFF436EEE%s|r 的過程中發生錯誤。請將此問題回報給 BigWigs 開發團隊！"
L.newFeatures = "BigWigs 新功能："
L.parentheses = "%s（%s）"

L.expansionNames = {
	"艾澤拉斯", -- Classic
	"燃燒的遠征", -- The Burning Crusade
	"巫妖王之怒", -- Wrath of the Lich King
	"浩劫與重生", -- Cataclysm
	"潘達利亞之謎", -- Mists of Pandaria
	"德拉諾之霸", -- Warlords of Draenor
	"軍臨天下", -- Legion
	"決戰艾澤拉斯", -- Battle for Azeroth
	"暗影之境", -- Shadowlands
	"巨龍崛起", -- Dragonflight
	"地心之戰", -- The War Within
	"至暗之夜", -- Midnight
}
--L.forever = "Forever" -- WoW Forever
L.littleWigsExtras = {
	["LittleWigs_Delves"] = "探究",
	["LittleWigs_CurrentSeason"] = "當前賽季",
}
L.dayNamesShort = {
	"星期日", -- Sunday
	"星期一", -- Monday
	"星期二", -- Tuesday
	"星期三", -- Wednesday
	"星期四", -- Thursday
	"星期五", -- Friday
	"星期六", -- Saturday
}
L.dayNames = {
	"星期日",
	"星期一",
	"星期二",
	"星期三",
	"星期四",
	"星期五",
	"星期六",
}
L.monthNames = {
	"1月",
	"2月",
	"3月",
	"4月",
	"5月",
	"6月",
	"7月",
	"8月",
	"9月",
	"10月",
	"11月",
	"12月",
}
L.dateFormat = "%1$s，%4$d年%3$d%2$s日" -- Date format: "Monday 1 January 2025" 中文格式1：2025年1月1日，周一 /格式2:周一，2025年1月1日

-- Media.lua (These are the names of the sounds in the dropdown list in the "sounds" section)
L.Beware = "當心（艾爾加隆）"
L.FlagTaken = "奪旗（PvP）"
L.Destruction = "毀滅（基爾加丹）"
L.RunAway = "快逃啊小女孩，快逃……（大野狼）"
L.spell_on_you = "BigWigs: 法術在你身上"
L.spell_under_you = "BigWigs: 法術在你腳下"
L.simple_no_voice = "簡單（無語音）"

-- Options.lua
L.options = "選項"
L.optionsKey = "ID: %s" -- The ID that messages/bars/options use
L.raidBosses = "團隊首領"
L.dungeonBosses = "地城首領"
L.introduction = "歡迎使用 BigWigs 戲弄各個首領。請繫好安全帶，吃吃花生並享受這次旅行。它不會吃了你的孩子，但會協助你的團隊與新的首領進行戰鬥，如同享受饕餮大餐一樣。"
L.sound = "音效"
L.minimapIcon = "小地圖圖示"
L.minimapToggle = "打開或關閉小地圖圖示。"
L.compartmentMenu = "隱藏暴雪插件收納按鈕"
L.compartmentMenu_desc = "關閉此選項將會啟用暴雪的小地圖插件收納功能。我們推薦你啟用這個選項，隱藏暴雪插件收納按鈕。"
L.configure = "配置"
L.resetPositions = "重置位置"
L.selectEncounter = "選擇戰鬥"
L.primary_aura_spellId = "主要法術 ID: %d"
L.secondary_aura_spellIds = "次要法術 ID(s): %s"
L.auraDispelType = "驅散：%s"
L.auraDispel_magic = "魔法"
L.auraDispel_curse = "詛咒"
L.auraDispel_disease = "疾病"
L.auraDispel_poison = "中毒"
L.auraDispel_bleed = "流血"
L.auraMechanic = "控場: %s"
L.auraMechanic_charmed = "魅惑"
L.auraMechanic_disoriented = "困惑"
L.auraMechanic_disarmed = "繳械"
L.auraMechanic_distracted = "轉移"
L.auraMechanic_fleeing = "逃跑"
L.auraMechanic_knockbacked = "已擊退"
L.auraMechanic_rooted = "定身"
L.auraMechanic_slowed = "緩速"
L.auraMechanic_silenced = "沉默"
L.auraMechanic_asleep = "沉睡"
L.auraMechanic_snared = "緩速"
L.auraMechanic_stunned = "昏迷"
L.auraMechanic_frozen = "冰凍"
L.auraMechanic_incapacitated = "癱瘓"
L.auraMechanic_bleeding = "流血"
L.auraMechanic_healing = "治療"
L.auraMechanic_polymorphed = "變形"
L.auraMechanic_banished = "放逐"
L.auraMechanic_shielded = "防護"
L.auraMechanic_shackled = "禁錮"
L.auraMechanic_mounted = "騎乘"
L.auraMechanic_infected = "傳染"
L.auraMechanic_turned = "轉向"
L.auraMechanic_horrified = "恐懼"
L.auraMechanic_invulnerable = "免傷"
L.auraMechanic_interrupted = "中斷"
L.auraMechanic_dazed = "暈眩"
L.auraMechanic_discovery = "發覺"
L.auraMechanic_sapped = "悶棍"
L.auraMechanic_enraged = "激怒"
L.auraMechanic_wounded = "受傷"
L.auraMechanic_taunted = "嘲諷"
L.onApplied = "獲得時" -- 光環的獲得/生效和施放不是完全一樣的
L.onDose = "疊加時"
L.onRemoved = "移除時"
L.listAbilities = "將技能列表發送到團隊聊天頻道"
L.parenthesesID = "%s|cffA5A5A5（ID: %s）|r"

L.dbmFaker = "假裝我是 DBM 用戶"
L.dbmFakerDesc = "當一個 DBM 使用者執行版本檢查以確認哪些人用了 DBM 的時候，他們會看到你在名單之上。這可以在你的公會強制要求使用 DBM 時派上用場。"
L.zoneMessages = "顯示區域訊息"
L.zoneMessagesDesc = "當你進入 BigWigs 支援但你尚未安裝對應模組的區域時，提示可安裝的 BigWigs 模組。我們強烈建議保持開啟，因為當 BigWigs 新增了對你有幫助的新模組時，這是唯一能提醒你進行安裝的通知管道。"
L.englishSayMessages = "英文喊話"
L.englishSayMessagesDesc = "首領戰中所有以「說」與「大喊」發送的提示訊息都會以英文發送。這對多語言團隊非常有用。"

L.slashDescTitle = "|cFFFED000指令：|r"
L.slashDescPull = "|cFFFED000/pull:|r 向團隊發送開怪倒數。"
L.slashDescBreak = "|cFFFED000/break:|r 向團隊發送休息時間計時器。"
L.slashDescRaidBar = "|cFFFED000/raidbar:|r 向團隊發送自訂計時器。"
L.slashDescLocalBar = "|cFFFED000/localbar:|r 創建一個只有自身可見的自訂計時條。"
L.slashDescRange = "|cFFFED000/range:|r 開啟距離監視器。"
L.slashDescVersion = "|cFFFED000/bwv:|r 進行 BigWigs 版本檢查。"
L.slashDescConfig = "|cFFFED000/bw:|r 開啟 BigWigs 設定選項。"

L.gitHubDesc = "|cFF33FF99BigWigs 是在 GitHub 上的開源軟體。我們隨時歡迎新成員加入，任何人都可以檢視原始碼、貢獻程式碼或提交錯誤報告。BigWigs 能有今天的成就，很大程度上歸功於魔獸社群與廣大玩家的熱心支持。|r"

L.BAR = "計時條"
L.MESSAGE = "訊息"
L.ICON = "標記"
L.SAY = "說"
L.FLASH = "閃爍"
L.EMPHASIZE = "強調"
L.ME_ONLY = "只對自身"
L.ME_ONLY_desc = "當啟用此選項時只有對你有影響的技能訊息才會被顯示。比如，「炸彈：玩家」將只會在你是炸彈時顯示。"
L.PULSE = "脈衝"
L.PULSE_desc = "除了螢幕閃爍之外，也可以使特定技能的圖示隨之顯示在你的螢幕上，以提高注意力。"
L.MESSAGE_desc = "大多數首領技能會有一條或多條訊息被 BigWigs 顯示在螢幕上。如停用此選項，即便此技能有訊息也不會顯示。"
L.BAR_desc = "在適當時會為首領技能顯示計時條。如果你想隱藏此技能的計時條，停用此選項。"
L.FLASH_desc = "某些技能可能比其他技能更重要。如果你希望此類技能施放時閃爍螢幕，啟用此選項。"
L.ICON_desc = "BigWigs 可以根據技能用圖示標記人物。這將使他們更容易被辨認。"
L.SAY_desc = "對話泡泡容易被看見。BigWigs 將以說話訊息通知附近的人你中了什麼技能。"
L.EMPHASIZE_desc = "啟用後會強調所有與此技能相關的訊息，使它們更大和更容易看到。你可以在「訊息」選項中調整強調訊息的字型及大小。"
L.PROXIMITY = "距離監視器"
L.PROXIMITY_desc = "有時候，某些技能會要求團隊散開。啟用此選項會在特定首領戰中顯示距離監視視窗，列出所有離你過近的玩家。"
L.ALTPOWER = "顯示替代能量"
L.ALTPOWER_desc = "某些首領戰鬥會使用替代能量機制。替代能量視窗讓玩家快速查看團隊中誰有最少或最多替代能量，對特定戰術或分配會有幫助。"
L.TANK = "只對坦克"
L.TANK_desc = "有些技能只對坦克重要。如果想無視角色類型看到這些技能警報，停用此選項。"
L.HEALER = "只對治療"
L.HEALER_desc = "有些技能只對治療重要。如果想無視角色類型看到此技能警報，停用此選項。"
L.TANK_HEALER = "只對坦克和治療"
L.TANK_HEALER_desc = "有些技能只對坦克和治療重要。如果無視角色類型看到這些技能警報，停用此選項。"
L.DISPEL = "只對驅散"
L.DISPEL_desc = "如果你希望在你不能驅散的情況下仍然警報此技能，停用此選項。"
L.VOICE = "語音"
L.VOICE_desc = "如果安裝了語音插件，此選項可以開啟並播放警報音效文件。"
L.COUNTDOWN = "倒數"
L.COUNTDOWN_desc = "啟用後，倒數最後五秒會顯示聲音及文字。想像有人在你的畫面中央以巨大的數字倒數「5... 4... 3... 2... 1...」。"
L.CASTBAR_COUNTDOWN = "施法倒數計時"
L.CASTBAR_COUNTDOWN_desc = "啟用後，為施法條的最後五秒顯示巨大的文字與語音倒數。"
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "首領技能通常會播放音效來提醒你，如果不想附加音效，請停用此選項。"
L.CASTBAR = "施法條"
L.CASTBAR_desc = "施法條會在某些首領戰場合出現，通常用來提醒即將到來的重要技能。如果想隱藏施法條，請停用此選項。"
L.SAY_COUNTDOWN = "倒數報數"
L.SAY_COUNTDOWN_desc = "聊天泡泡十分醒目，利用此特性，BigWigs 以倒數計時的說話訊息來提醒附近的人技能即將到期。"
L.ME_ONLY_EMPHASIZE = "強調（只有我）"
L.ME_ONLY_EMPHASIZE_desc = "啟用後會強調所有只施放在你的技能相關的訊息，使它們更大和更容易看到。"
L.NAMEPLATE = "名條"
L.NAMEPLATE_desc = "啟用後，會在名條上顯示特定技能的圖示和文字。當場上存在多個目標時，這個功能可以使你更快地辨識出是哪個 NPC 在施放技能。"
L.PRIVATE = "私有光環"
L.PRIVATE_desc = "私有光環無法用一般方式追蹤，但可以在音效分頁指定「只對自身」的音效。"

L.advanced_options = "進階選項"
L.back = "<< 返回"

L.tank = "|cFFFF0000只警報坦克。|r"
L.healer = "|cFFFF0000只警報治療。|r"
L.tankhealer = "|cFFFF0000只警報坦克和治療。|r"
L.dispeller = "|cFFFF0000只警報驅散。|r"

L.renames = "重新命名"
L.noteLabel = "%s（|cFFFFFF99%s|r）"
L.renameLabel = "%s（|cFF3366FF%s|r）"
L.renameHeader = "為技能設定別名，取代原本的技能名稱，並套用至所有的訊息與計時條。\n\n"
L.spellName = "技能別名"
L.spellNameResetDesc = "此技能已預設了一個別名，點擊此按鈕可還原為原本的技能名稱。"

-- Sharing.lua
L.import = "匯入"
L.import_info = "輸入字串後，可以勾選要分別匯入哪些設定。\n如果字串中不包含某些設定，該選項將無法勾選。"
L.import_info_active = "勾選要匯入的部份，再點擊匯入按鈕。"
L.import_info_none = "|cFFFF0000匯入的字串格式不符，或者版本過舊已失效。|r"
L.export = "匯出"
L.export_core = "匯出核心設定"
L.export_info = "選擇你要匯出分享的設定。\n\n|cffff4411你只能分享一般設定，不能分享針對特定首領技能調整的單獨設定。|r"
L.export_string = "匯出字串"
L.export_string_desc = "如果要分享你的 BigWigs 設定，請複製這段字串。"
L.import_string = "匯入字串"
L.import_string_desc = "在這裡貼上你要匯入的 BigWigs 字串。"
L.position = "位置"
L.settings = "選項設定"
L.other_settings = "其他設定"
L.nameplate_settings_import_desc = "匯入名條的所有設定。"
L.nameplate_settings_export_desc = "匯出名條的所有設定。"
L.position_import_bars_desc = "匯入計時條的錨點與位置。"
L.position_import_messages_desc = "匯入訊息的錨點與位置。"
L.position_import_countdown_desc = "匯入倒數的錨點與位置。"
--L.position_import_auras_desc = "Import the position (anchors) of the auras."
L.position_export_bars_desc = "匯出計時條的錨點與位置。"
L.position_export_messages_desc = "匯出訊息的錨點與位置。"
L.position_export_countdown_desc = "匯出倒數的錨點與位置。"
--L.position_export_auras_desc = "Export the position (anchors) of the auras."
L.settings_import_bars_desc = "匯入計時條的選項設定，例如字型和大小等等。"
L.settings_import_messages_desc = "匯入訊息的選項設定，例如字型和大小等等。"
L.settings_import_countdown_desc = "匯入倒數的選項設定，例如字型和大小等等。"
--L.settings_import_auras_desc = "Import the general aura settings such as size, font, etc."
L.settings_export_bars_desc = "匯出計時條的選項設定，例如文字和大小等等。"
L.settings_export_messages_desc = "匯出訊息的選項設定，例如字型和大小等等。"
L.settings_export_countdown_desc = "匯出倒數的選項設定，例如字型和大小等等。"
--L.settings_export_auras_desc = "Export the general aura settings such as size, font, etc."
L.colors_import_bars_desc = "匯入計時條的顏色設定。"
L.colors_import_messages_desc = "匯入訊息的顏色設定。"
L.color_import_countdown_desc = "匯入倒數文字的顏色設定。"
L.colors_export_bars_desc = "匯出計時條的顏色設定。"
L.colors_export_messages_desc = "匯出訊息的顏色設定。"
L.color_export_countdown_desc = "匯出倒數文字的顏色設定。"
L.confirm_import = "即將把你勾選的設定匯入設定檔：\n\n|cFF33FF99\"%s\"|r\n\n匯入後，會取代設定檔中原本的設定。確定要匯入嗎？"
L.confirm_import_addon = "插件|cFF436EEE\"%s\"|r想要自動匯入新的 BigWigs 設定檔，取代你目前使用的設定檔：\n\n|cFF33FF99\"%s\"|r\n\n確定要匯入嗎？"
L.confirm_import_addon_new_profile = "插件|cFF436EEE\"%s\"|r想要自動建立一個新的 BigWigs 設定檔：\n\n|cFF33FF99\"%s\"|r\n\n確定要建立嗎？建立新的設定檔後，會自動切換到該設定檔。"
L.confirm_import_addon_edit_profile = "插件|cFF436EEE\"%s\"|r想要自動修改你的 BigWigs 設定檔：\n\n|cFF33FF99\"%s\"|r\n\n確定要修改嗎？修改設定檔後，會自動切換到該設定檔。"
L.no_string_available = "沒有字串可以匯入。請先匯入一個字串。"
L.no_import_message = "未導入任何設定。"
L.import_success = "匯入：%s" -- Imported: Bar Anchors, Message Colors
L.imported_bar_positions = "計時條位置"
L.imported_bar_settings = "計時條選項設定"
L.imported_bar_colors = "計時條顏色"
L.imported_message_positions = "訊息位置"
L.imported_message_settings = "訊息選項設定"
L.imported_message_colors = "訊息顏色"
L.imported_countdown_position = "倒數位置"
L.imported_countdown_settings = "倒數選項設定"
L.imported_countdown_color = "倒數文字顏色"
L.imported_nameplate_settings = "名條選項設定"
L.imported_mythicplus_settings = "傳奇+ 設定"
L.mythicplus_settings_import_desc = "匯入傳奇+ 設定。"
L.mythicplus_settings_export_desc = "匯出傳奇+ 設定。"
L.imported_battleres_settings = "戰復設定"
L.battleres_settings_import_desc = "匯入戰復設定。"
L.battleres_settings_export_desc = "匯出戰復設定。"
--L.imported_auras_positions = "Auras Position"
--L.imported_auras_settings = "Auras Settings"
--L.imported_auras_sounds = "Auras Custom Sounds"
--L.auras_custom_sounds = "Custom Sounds"
--L.auras_custom_sounds_import_desc = "Import the custom aura sounds. This replaces all of your current custom aura sounds."
--L.auras_custom_sounds_export_desc = "Export the custom aura sounds."
L.imported_combattimer_settings = "戰鬥計時設定"
L.combattimer_settings_import_desc = "匯入戰鬥計時設定。"
L.combattimer_settings_export_desc = "匯出戰鬥計時設定。"
--L.confirm_export_disabled_plugin = "You have |cFF33FF99\"%s\"|r disabled.\n\nExporting it will force-disable this feature for anyone importing this string, |cffff8000even if they want to use it|r.\n\nAre you sure you want to do this?"
--L.confirm_import_disabled_plugin = "The settings you are about to import for |cFF33FF99\"%s\"|r have it disabled.\n\nImporting them will disable it for you as well.\n\nAre you sure you want to do this?"
L.export_bosses = "匯出首領設定"
L.export_bosses_info = "匯出下方所選區域中所有首領的設定。"
L.raids_section = "團隊副本"
L.expansion_dungeons_section = "版本地城"
L.seasonal_dungeons_section = "賽季地城"
L.confirm_import_addon_boss_settings = "插件 |cFF436EEE「%s」|r想要更改下列區域中的首領設定\n\n|cFFFFFF99%s|r\n\n這些改動會套用到 BigWigs 的\n\n|cFF33FF99「%s」|r\n\n設定檔，是否允許更改？"

-- InstanceSharing.lua
L.sharing_window_title = "分享首領設定"
L.sharing_flags = "通用設定"
L.sharing_flags_desc = "匯入控制各項功能的設定，例如「顯示計時條」、「播放音效」、「顯示訊息」等。\n這涵蓋了技能設置中大部分勾選選項。"
L.sharing_export_flags_desc = "匯出控制各項功能的設定，例如「顯示計時條」、「播放音效」、「顯示訊息」等。\n這涵蓋了技能設置中大部分勾選選項。"
L.sharing_renames_desc = "匯出技能的別名設定。"
L.sharing_export_renames_desc = "匯出技能的別名設定。"
L.sharing_sounds_desc = "匯入技能對應的音效設定。"
L.sharing_export_sounds_desc = "匯出技能對應的音效設定。"
L.sharing_auras_desc = "匯入光環的音效設定。"
--L.sharing_export_auras_desc = "Export the configured aura sounds."
L.sharing_colors_desc = "匯入計時條與訊息文字的顏色設定。"
L.sharing_export_colors_desc = "匯出計時條與訊息文字的顏色設定。"
L.confirm_instance_import = "你即將匯入的設定將會覆蓋目前所選設定檔中的內容：\n\n|cFF33FF99「%s」|r\n\n副本：\n|cFFBB66FF「%s」|r\n\n你確定要執行此操作嗎？"
L.status_text_paste_import = "貼上有效的匯入字串"
L.exporting_instance = "匯出 |cFFBB66FF%s|r" -- Exporting Molten Core
L.importing_instance = "匯入 |cFFBB66FF%s|r" -- Importing Molten Core
L.share = "分享"

-- Statistics
L.statistics = "統計"
L.defeat = "戰敗"
L.defeat_desc = "你被該首領擊敗的總次數。"
L.victory = "獲勝"
L.victory_desc = "你戰勝該首領的總次數。"
L.fastest = "最佳"
L.fastest_desc = "你與該首領的最快獲勝紀錄，和創下紀錄的日期 (年/月/日)"
L.first = "首勝"
L.first_desc = "你與該首領的首次獲勝紀錄，格式是：:\n[首勝前的戰敗次數] - [戰鬥時長] - [獲勝的年/月/日]"

-- Difficulty levels for statistics display on bosses
L.unknown = "未知"
L.LFR = "隨機團隊"
L.normal = "普通模式"
L.heroic = "英雄模式"
L.mythic = "傳奇模式"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|a隨機團隊"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|a普通模式"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|a英雄模式"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|a傳奇模式"
L.timewalk = "時光漫遊"
L.solotier8 = "單人 8 層"
L.solotier11 = "單人 11 層"
L.story = "故事"
L.mplus = "傳奇難度+ %d"
L.SOD = "探索賽季"
L.hardcore = "專家模式"
L.level1 = "等級 1"
L.level2 = "等級 2"
L.level3 = "等級 3"
L.N10 = "10人普通"
L.N20 = "20人普通"
L.N25 = "25人普通"
L.H10 = "10人英雄"
L.H25 = "25人英雄"
L.titan = "25人泰坦" -- Chinese-only "Titan Reforged" servers
L.mythic_flex = "彈性傳奇" -- Mythic (Flexible 15-25 player raids)
L.world = "世界" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "工具"
L.toolsDesc = "BigWigs 提供了多種實用工具或便捷功能，讓你可以輕鬆寫意地擊敗首領。"

L.reloadUIWarning = "變更此功能需要重載介面，系統將會出現短暫的載入畫面。你確定要繼續嗎？"
L.qualityOfLife = "便捷功能"
L.notYetImplemented = "尚未實裝"

-----------------------------------------------------------------------
-- AutoInvite.lua
--

L.autoInviteTitle = "自動邀請"
L.autoInviteDesc = "當玩家向你密語下方列表中的特定關鍵字時，自動邀請他們加入隊伍。"
L.yes = "是"
L.no = "否"
L.addWords = "添加關鍵字"
L.removeWords = "移除關鍵字（點擊即可刪除）"
L.invalidWordWarning = "關鍵字必須為小寫，且尚未存在於列表中。"
L.groupIsFullConvertToRaid = "隊伍已滿。是否要轉換為團隊？"
L.whisperToPlayerMyGroupIsFull = "[BigWigs] 隊伍已滿。"
L.keywordDetectedInvitingPlayer = "偵測到關鍵字，正在邀請 %s。" -- 可能可以更短

-----------------------------------------------------------------------
-- AutoRole.lua
--

L.autoRoleTitle = "自動設定角色類型"
L.autoRoleExplainer = "當你加入隊伍或是在隊伍中更換專精時，BigWigs 會自動根據你的專精調整你在隊伍中的角色類型（坦克、治療者、傷害輸出）。\n\n"

-----------------------------------------------------------------------
-- BattleRes.lua
--

L.battleResTitle = "戰鬥復活"
L.battleResDesc = "以一個圖示顯示戰復可用次數與與冷卻時間。"
L.battleResDesc2 = "\n將滑鼠提示指向圖示，可以查看|cFF33FF99戰鬥復活紀錄|r。\n注意：滑鼠提示僅在非戰鬥狀態下顯示。\n\n"
L.battleResHistory = "戰復紀錄："
L.battleResDurationText = "計時文字"
L.battleResChargesText = "次數文字"
L.battleResNoCharges = "無可用次數"
L.battleResHasCharges = "有可用次數"
L.battleResPlaySound = "獲得新的可用次數時，播放音效"
L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t 圖示 (Spell ID)"
L.iconTextureSpellIDError = "要設定顯示的圖示，你必需輸入一個有效的法術 ID"
L.battleResModeIcon = "圖示模式"
L.battleResModeText = "純文字模式"
L.battleResModeTextTooltip = "顯示一個臨時背景，以便你調整戰鬥復活功能的位置，並查看滑鼠指向的區域範圍。"

-----------------------------------------------------------------------
-- CombatTimer.lua
--

L.combatTimerTitle = "戰鬥計時"
L.anyCombatTimer = "常規戰鬥計時"
L.anyCombatTimerDesc = "顯示你處於戰鬥狀態多久的計時器，並在滑鼠指向時以浮動提示列出交戰紀錄。"
L.anyCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t交戰紀錄"
L.bossCombatTimer = "首領戰鬥計時"
L.bossCombatTimerDesc = "顯示你與首領戰鬥的持續時長，並在滑鼠指向時以浮動提示列出首領戰鬥紀錄。"
L.bossCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t首領戰紀錄"
L.bossStagesTimer = "首領階段計時"
L.bossStagesTimerDesc = "在具有多個階段的首領戰鬥中啟用，階段轉換時會自動重置，並在滑鼠指向時以浮動提示列出各個階段的時長。"
L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t首領階段時長"
L.stage = "階段%s"

L.backgroundColor = "背景顏色"
L.inactive = "閒置" -- 戰鬥計時
L.whenInactive = "閒置時（例如脫離戰鬥後)"
L.doNothing = "無動作"
L.hide = "隱藏"
L.colorFade = "變色或淡出"
L.inProgress = "進行中"
L.textFormat = "文字格式"
L.tooltipHistoryMaxLines = "紀錄：最大行數"
L.tooltipHistoryMaxLinesDesc = "設定浮動提示要顯示的紀錄行數上限。"
L.tooltipHistoryResetConditions = "紀錄：重置條件"
L.tooltipHistoryResetConditionsDesc = "選擇在哪些情況下要自動重置浮動提示的歷史紀錄。"
L.enteringRaid = "進入團隊副本"
L.enteringDungeon = "進入地城"
L.startingMythicKeystone = "啟動傳奇鑰石 (M+)"
L.historyTimeFormat = "紀錄：時間格式"
L.twelveHour = "12 小時制"
L.twentyFourHour = "24 小時制"
L.hideTooltipInCombat = "戰鬥中隱藏浮動提示"
L.customText = "自訂文字（必須包含 %s）"

-----------------------------------------------------------------------
-- EventLog.lua
--

--L.eventLogTitle = "BigWigs Event Log"
--L.eventLogCheckUnmapped = "Check /bwlog for unmapped skills and let the developers know." -- Printed in chat after an encounter with unmapped timeline events, /bwlog is a slash command and should not be translated
--L.eventLogEmpty = "Pull a boss with BigWigs enabled and the log will show up here."
--L.eventLogNoLogs = "No logs recorded"
--L.eventLogNoPulls = "No pulls"
--L.eventLogPulls = "%d |4pull:pulls;" -- |4singular:plural; picks the right word for the number
--L.eventLogDeleteEncounter = "Delete every %s pull" -- %s is the boss name
--L.eventLogDeleteAll = "Delete every boss and pull"
--L.eventLogDeletePull = "Delete this pull"
--L.eventLogClick = "Click:"
--L.eventLogCtrlShiftClick = "Ctrl-Shift-click:"
--L.eventLogCannotUndo = "This cannot be undone."
--L.eventLogSettings = "Log settings"
--L.eventLogSettingsDesc = "Choose which pulls are kept."
--L.eventLogKeepNewPulls = "Keep new pulls (existing logs stay)"
--L.eventLogKillsOnly = "Kills only"
--L.eventLogUnmatchedPullsOnly = "Only with unmatched events"
--L.eventLogLogsPerEncounter = "Logs per encounter"
--L.eventLogFilter = "Filter"
--L.eventLogFilterOn = "on" -- Shown as "Filter (on)" while rows are hidden
--L.eventLogEventType = "Event type"
--L.eventLogTimelineEvents = "Timeline events"
--L.eventLogEncounterWarnings = "Encounter warnings"
--L.eventLogUnmatchedOnly = "Unmatched only"
--L.eventLogShowEverything = "Show everything"
--L.eventLogTabTable = "Table"
--L.eventLogTabString = "String"
--L.eventLogCopyHint = "The text is selected, press Ctrl-C (Cmd-C on Mac) to copy. Spell names and ids are secret and cannot be copied, use the Table tab and a screenshot for those."
--L.eventLogEvents = "%d events"
--L.eventLogUnmatched = "%d unmatched"
--L.eventLogTruncated = "truncated"
--L.eventLogRestored = "restored from a previous session"
--L.eventLogColumnTime = "time" -- Column headers, keep them short
--L.eventLogColumnStage = "stage"
--L.eventLogColumnId = "id"
--L.eventLogColumnDuration = "dur"
--L.eventLogColumnState = "state"
--L.eventLogColumnMatch = "mapped to"
--L.eventLogColumnSecrets = "secrets"
--L.eventLogResultKill = "kill" -- How a pull ended
--L.eventLogResultWipe = "wipe"
--L.eventLogResultInterrupted = "interrupted"
--L.eventLogResultEnded = "ended"
--L.eventLogResultRecording = "recording"
--L.eventLogStateActive = "active" -- The state of a timeline event
--L.eventLogStatePaused = "paused"
--L.eventLogStateFinished = "finished"
--L.eventLogStateCanceled = "canceled"
--L.eventLogStateRemoved = "removed"
--L.eventLogSeverity = "severity %s" -- The severity of a Blizzard encounter warning
--L.eventLogMatchMatched = "matched" -- What a boss module made of a timeline event
--L.eventLogMatchUnmatched = "unmatched"
--L.eventLogMatchIgnored = "ignored"
--L.eventLogMatchNotReported = "not reported"
--L.eventLogWarningReplaced = "replaced" -- What a boss module made of a Blizzard encounter warning
--L.eventLogWarningCaptured = "captured"
--L.eventLogWarningBlocked = "blocked"
--L.eventLogWarningDefault = "default"

-----------------------------------------------------------------------
-- Keystones.lua
--

L.keys = "鑰石"

L.keystoneTitle = "BigWigs 鑰石清單"
L.keystoneHeaderParty = "隊伍"
L.keystoneRefreshParty = "更新隊伍"
L.keystoneHeaderGuild = "公會"
L.keystoneRefreshGuild = "更新公會"
L.keystoneLevelTooltip = "鑰石等級：|cFFFFFFFF%s|r"
L.keystoneMapTooltip = "地城：|cFFFFFFFF%s|r"
L.keystoneRatingTooltip = "傳奇鑰石分數：|cFFFFFFFF%d|r" --按I介面就是傳奇鑰石分數，不是傳奇+
L.keystoneHiddenTooltip = "該玩家隱藏了資訊。"
L.keystoneTabOnline = "線上"
L.keystoneTabAlts = "分身" --NOT SURE
L.keystoneTabTeleports = "傳送"
L.keystoneHeaderMyCharacters = "我的角色"
L.keystoneTeleportNotLearned = "|cFFFF4411尚未學會|r傳送法術「|cFFFFFFFF%s|r」。"
L.keystoneTeleportOnCooldown = "傳送法術「|cFFFFFFFF%s|r」正在|cFFFF4411冷卻中|r，%d 小時  %d 分後可用。"
L.keystoneTeleportReady = "傳送法術「|cFFFFFFFF%s|r」已|cFF33FF99就緒|r，點擊施放。"
L.keystoneTeleportInCombat = "戰鬥中無法傳送。"
L.keystoneTabHistory = "歷史"
L.keystoneHeaderThisWeek = "本周"
L.keystoneHeaderOlder = "先前"
L.keystoneScoreGainedTooltip = "獲得分數：|cFFFFFFFF+%d|r\n地城分數：|cFFFFFFFF%d|r"
L.keystoneCompletedTooltip = "時限內完成：|cFFFFFFFF%d min %d sec|r\n時限：|cFFFFFFFF%d min %d sec|r"
L.keystoneFailedTooltip = "超時完成：|cFFFFFFFF%d min %d sec|r\n時限：|cFFFFFFFF%d min %d sec|r"
L.keystoneExplainer = "傳奇+工具合集，提升你進行傳奇+副本時的遊戲體驗。"
L.keystoneAutoSlot = "自動插鑰石"
L.keystoneAutoSlotDesc = "打開能量之泉時，自動插入鑰石。"
L.keystoneAutoSlotMessage = "已將 %s 插入能量之泉。"
L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t 鑰石已插入"
L.keystoneModuleName = "傳奇+"
L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
L.keystoneStartMessage = "%s +%d 戰鬥開始！" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
L.keystoneCountdownExplainer = "傳奇+地城開始時，播放倒數語音。請選擇使用的語音和倒數秒數。\n\n"
L.keystoneCountdownBeginsDesc = "請選擇在傳奇+地城的倒數計時剩餘幾秒時開始播放倒數語音。"
L.keystoneCountdownBeginsSound = "傳奇+倒數開始時播放音效"
L.keystoneCountdownEndsSound = "傳奇+倒數結束時播放音效"
L.keystoneViewerTitle = "鑰石資訊"
L.keystoneHideGuildTitle = "向公會成員隱藏我的鑰石"
L.keystoneHideGuildDesc = "|cffff4411不推薦。|r啟用此選項會使公會成員無法查看你的鑰石，但你的隊友仍然可以查看。"
L.keystoneHideGuildWarning = "建議你|cffff4411不要關閉|r公會查看功能.\n\n確定仍要關閉嗎？"
L.keystoneAutoShowEndOfRun = "傳奇+地城結束時顯示"
L.keystoneAutoShowEndOfRunDesc = "完成傳奇+地城時開啟鑰石清單。\n\n|cFF33FF99此功能有助於快速查看隊友的新鑰石。|r"
L.keystoneViewerExplainer = "點擊下方按鈕，或輸入 |cFF33FF99/key|r 可以開啟鑰石清單。\n\n"
L.keystoneViewerOpen = "開啟鑰石清單"
L.keystoneViewerKeybindingExplainer = "\n\n或者，替鑰石清單設定一個快捷鍵：\n\n"
L.keystoneViewerKeybindingDesc = "設定開啟鑰石清單的快捷鍵"
L.keystoneClickToWhisper = "點擊發送密語"
L.keystoneClickToTeleportNow = "\n點擊傳送至此"
L.keystoneClickToTeleportCooldown = "\n無法傳送：法術正在冷卻。"
L.keystoneClickToTeleportNotLearned = "\n無法傳送：法術尚未學會。"
L.keystoneHistoryRuns = "總計 %d"
L.keystoneHistoryRunsThisWeekTooltip = "本周地城：|cFFFFFFFF%d|r"
L.keystoneHistoryRunsOlderTooltip = "以前地城：|cFFFFFFFF%d|r"
L.keystoneHistoryScore = "分數 +%d"
L.keystoneHistoryScoreThisWeekTooltip = "本周獲得分數：cFFFFFFFF+%d|r"
L.keystoneHistoryScoreOlderTooltip = "上周分數：|cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
L.keystoneTeleportTip = "點擊副本名字可以直接|cFF33FF99傳送|r到該副本。"
L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|a時空奔行者。" -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
L.keystoneSlashKeys = "同時註冊 |cFF33FF99/keys|r 指令"
L.keystoneSlashKeystone = "同時註冊 |cFF33FF99/keystone|r 指令"
L.unavailableWhilstInCombat = "戰鬥中無法使用"

-- It doesn't really matter what you call it as long as it's recognizable and limited to ~6 characters
L.keystoneShortName_TheRookery = "培育所" --培育
L.keystoneShortName_DarkflameCleft = "暗焰" --暗焰
L.keystoneShortName_PrioryOfTheSacredFlame = "聖焰" --聖焰
L.keystoneShortName_CinderbrewMeadery = "酒莊" --酒莊
L.keystoneShortName_OperationFloodgate = "水閘" --水閘
L.keystoneShortName_TheaterOfPain = "劇場" --劇場
L.keystoneShortName_TheMotherlode = "晶喜" --晶喜
L.keystoneShortName_OperationMechagonWorkshop = "工坊"
L.keystoneShortName_EcoDomeAldani = "秘境" --秘境
L.keystoneShortName_HallsOfAtonement = "贖罪" --贖罪
L.keystoneShortName_AraKaraCityOfEchoes = "回音" --回音
L.keystoneShortName_TazaveshSoleahsGambit = "險招" --索利亞?
L.keystoneShortName_TazaveshStreetsOfWonder = "街道" --街道
L.keystoneShortName_TheDawnbreaker = "破曉" --破曉
L.keystoneShortName_BlackRookHold = "玄鴉"
L.keystoneShortName_CourtOfStars = "眾星"
L.keystoneShortName_DarkheartThicket = "暗心"
L.keystoneShortName_EyeOfAzshara = "艾薩拉"
L.keystoneShortName_HallsOfValor = "英靈"
L.keystoneShortName_MawOfSouls = "靈魂"
L.keystoneShortName_NeltharionsLair = "巢穴"
L.keystoneShortName_TheArcway = "地道"
L.keystoneShortName_VaultOfTheWardens = "看守"
L.keystoneShortName_ReturnToKarazhanLower = "卡拉下"
L.keystoneShortName_ReturnToKarazhanUpper = "卡拉上"
L.keystoneShortName_CathedralOfEternalNight = "永夜"
L.keystoneShortName_SeatOfTheTriumvirate = "三傑"
L.keystoneShortName_WindrunnerSpire = "風行者"
L.keystoneShortName_MagistersTerrace = "博學者"
L.keystoneShortName_MaisaraCaverns = "梅薩拉"
L.keystoneShortName_NexusPointXenas = "奧核點"
L.keystoneShortName_AlgetharAcademy = "學院"
L.keystoneShortName_Skyreach = "擎天峰"
L.keystoneShortName_PitOfSaron = "薩倫"
L.keystoneShortName_KingsRest = "諸王"
L.keystoneShortName_TempleOfSethraliss = "神廟"
L.keystoneShortName_RubyLifePools = "晶紅"
L.keystoneShortName_TheBlindingVale = "谷地"
L.keystoneShortName_VoidscarArena = "競技場"
L.keystoneShortName_DenOfNalorakk = "納羅"
L.keystoneShortName_MurderRow = "兇殺路"
L.keystoneShortName_AltarOfFangs = "毒牙"

-- These short names are for the bar that shows during the Mythic+ countdown
-- Use the real dungeon names but make them shorter to fit on the bar better
L.keystoneShortName_TheRookery_Bar = "培育所"
L.keystoneShortName_DarkflameCleft_Bar = "暗焰"
L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "聖焰"
L.keystoneShortName_CinderbrewMeadery_Bar = "酒莊"
L.keystoneShortName_OperationFloodgate_Bar = "水閘"
L.keystoneShortName_TheaterOfPain_Bar = "劇場"
L.keystoneShortName_TheMotherlode_Bar = "晶喜"
L.keystoneShortName_OperationMechagonWorkshop_Bar = "工坊"
L.keystoneShortName_EcoDomeAldani_Bar = "秘境"
L.keystoneShortName_HallsOfAtonement_Bar = "贖罪"
L.keystoneShortName_AraKaraCityOfEchoes_Bar = "回音"
L.keystoneShortName_TazaveshSoleahsGambit_Bar = "險招"
L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "街道"
L.keystoneShortName_TheDawnbreaker_Bar = "破曉"
L.keystoneShortName_BlackRookHold_Bar = "玄鴉"
L.keystoneShortName_CourtOfStars_Bar = "眾星"
L.keystoneShortName_DarkheartThicket_Bar = "暗心"
L.keystoneShortName_EyeOfAzshara_Bar = "艾薩拉"
L.keystoneShortName_HallsOfValor_Bar = "英靈"
L.keystoneShortName_MawOfSouls_Bar = "靈魂"
L.keystoneShortName_NeltharionsLair_Bar = "巢穴"
L.keystoneShortName_TheArcway_Bar = "地道"
L.keystoneShortName_VaultOfTheWardens_Bar = "看守"
L.keystoneShortName_ReturnToKarazhanLower_Bar = "卡拉下"
L.keystoneShortName_ReturnToKarazhanUpper_Bar = "卡拉上"
L.keystoneShortName_CathedralOfEternalNight_Bar = "永夜"
L.keystoneShortName_SeatOfTheTriumvirate_Bar = "三傑"
L.keystoneShortName_WindrunnerSpire_Bar = "風行者"
L.keystoneShortName_MagistersTerrace_Bar = "博學者"
L.keystoneShortName_MaisaraCaverns_Bar = "梅薩拉"
L.keystoneShortName_NexusPointXenas_Bar = "奧核點"
L.keystoneShortName_AlgetharAcademy_Bar = "學院"
L.keystoneShortName_Skyreach_Bar = "擎天峰"
L.keystoneShortName_PitOfSaron_Bar = "薩倫"
L.keystoneShortName_KingsRest_Bar = "諸王"
L.keystoneShortName_TempleOfSethraliss_Bar = "神廟"
L.keystoneShortName_RubyLifePools_Bar = "晶紅"
L.keystoneShortName_TheBlindingVale_Bar = "谷地"
L.keystoneShortName_VoidscarArena_Bar = "競技場"
L.keystoneShortName_DenOfNalorakk_Bar = "納羅"
L.keystoneShortName_MurderRow_Bar = "兇殺路"
L.keystoneShortName_AltarOfFangs_Bar = "毒牙"

-- Instance Keys "Who has a key?"
L.instanceKeysTitle = "誰有鑰石？"
L.instanceKeysDesc = "進入傳奇地城後，列出誰有該副本的鑰石。\n\n"
L.instanceKeysTest8 = "|cFF00FF98武僧:|r +8"
L.instanceKeysTest10 = "|cFFFF7C0A德魯伊:|r +10"
L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d（%s）" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
L.instanceKeysShowAll = "總是顯示所有玩家"
L.instanceKeysShowAllDesc = "啟用此選項會顯示所有玩家的鑰石，即便鑰石不屬於當前地城。"
L.instanceKeysOtherDungeonColor = "其他地城顏色"
L.instanceKeysOtherDungeonColorDesc = "替非當前地城的鑰石設定不同的文字顏色。"
L.instanceKeysEndOfRunDesc = "預設只在進入傳奇地城時顯示鑰石列表。啟用此選項後，完成傳奇+地城時也會顯示鑰石列表。"
L.instanceKeysHideTitle = "隱藏標題"
L.instanceKeysHideTitleDesc = "隱藏「誰有鑰石？」標題。"

-- Challenges UI Decoration
L.partyRatingHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t隊伍分數"
L.dungeonScoreString = "|c%s%03d|r |cFFFFFFFF+%02d|r |cFF%s%02d:%02d|r |c%s（%s）|r"
L.dungeonScoreNoDataString = "|cFFFFFFFF無資料|r |c%s(%s)|r"
L.dungeonTeleportHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t傳送"

-- Progress %
L.progressPercent = "進度 %"
L.progressPercentDesc = "計算傳奇+ 進度的工具，告訴你擊殺每個敵對目標可以提供多少進度。"
L.progressPercentTooltip = "滑鼠指向敵方單位時，在浮動資訊提示顯示進度百分比"
L.progressPercentTooltipText = {
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t進度：%s%%",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t進度：%s%%（%d）",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t進度：%s%%（%d/%d）",
}
L.progressPercentNameplate = "在敵方名條顯示進度百分比"
L.progressCurrentPull = "當前拉怪進度"
L.progressCurrentPullDesc = "顯示當前這波戰鬥能提供多少進度。\n\n此功能尚未實裝！"
L.settingsForCurrentTarget = "當前目標設定"
L.settingsForOtherTargets = "其他目標設定"

-----------------------------------------------------------------------
-- LFGTimer.lua
--

L.lfgTimerTitle = "佇列就續計時" --加入佇列/從佇列移除/副本已就續/離開佇列
L.lfgTimerExplainer = "「副本已就續」的視窗彈出時，BigWigs 會在確認視窗下方顯示一個計時條，告訴你還有幾秒可以接受邀請。\n\n"
L.lfgUseMaster = "以主音效頻道播放準備確認音效"
L.lfgUseMasterDesc = "啟用後，以主音效頻道播放副本就續的提示音效。若停用此選項，則會改為透過「%s」頻道播放。"

-----------------------------------------------------------------------
-- PLUGINS
-----------------------------------------------------------------------

L.general = "一般"
L.advanced = "進階"
L.comma = "，"
L.reset = "重置"
L.resetDesc = "將上方設定重設為預設值。"
L.resetAll = "重置所有"
--L.resetAllDesc = "Reset all the settings related to '%s' including any anchor positioning."
L.startTest = "開始測試"
L.stopTest = "停止測試"
L.always = "總是"
L.never = "從不"

L.positionX = "X 座標"
L.positionY = "Y 座標"
L.positionExact = "精確位置"
L.positionDesc = "在框中輸入座標，或移動控制條把錨點定位至精確位置。"
L.copyCustomAnchorWidth = "繼承錨點框體寬度"
L.copyCustomAnchorWidthDesc = "當你使用「自定錨點」將計時條依附在特定框體（例如玩家框架）時，勾選此選項可以將計時條的寬度設為與該依附框體相同。"
L.width = "寬度"
L.height = "高度"
L.size = "尺寸"
L.sizeDesc = "通常透過拖動錨點來條整尺寸，如果你需要一個精確的尺寸大小，可以調整這個值，或直接輸入到框中。"
L.fontSizeDesc = "調整捲動軸以更改字型大小，或在輸入框輸入精確數值，最大可以到 200。"
L.disabled = "停用"
L.disableDesc = "即將禁用「%s」的功能，但|cffff4411不建議|r這麼做。\n\n你確定要這麼做嗎？"
L.keybinding = "按鍵綁定"
L.dragToResize = "拖曳調整大小"
L.cannotMoveInCombat = "戰鬥中無法移動。"

-- Anchor Points
L.UP = "向上"
L.DOWN = "向下"
L.TOP = "上"
L.RIGHT = "右"
L.BOTTOM = "下"
L.LEFT = "左"
L.TOPRIGHT = "右上"
L.TOPLEFT = "左上"
L.BOTTOMRIGHT = "右下"
L.BOTTOMLEFT = "左下"
L.CENTER = "中"
L.CENTER_HORIZONTAL = "水平置中"
L.CENTER_VERTICAL = "垂直置中"
L.customAnchorPoint = "進階：自定錨點"
L.sourcePoint = "基準錨點"  -- 中文似乎沒有point和relativePoint的正式譯名?
L.destinationPoint = "相對錨點"
L.drawStrata = "層級"
L.medium = "中"
L.low = "低"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "替代能量"
L.altPowerDesc = "只有在有替代能量作用於玩家的首領戰才會顯示，這類首領數量不多，甚至可以說相當罕見；這個框架會顯示你與團隊中擁有的替代能量，其中團隊的替代能量是以清單的方式列出。如果要調整框架，點擊下方的「測試」按鈕。"
L.toggleDisplayPrint = "顯示將在下次出現。完全禁用此首領戰鬥，需在首領戰鬥選項中切換關閉。"
L.disabledDisplayDesc = "停用全部模組顯示。"
L.test = "測試"
L.altPowerTestDesc = "顯示「替代能量」框架，使你可以移動它，並演示有替代能量中的戰鬥中會如何顯示。"
L.yourPowerBar = "你的能量條"
L.barColor = "能量條顏色"
L.barTextColor = "能量條文字顏色"
L.additionalWidth = "延伸寬度"
L.additionalHeight = "延伸高度"
L.additionalSizeDesc = "替代能量框架有一個基本的最小尺寸，調整卷動軸可以使之增加；或者輸入精確的數值，最高可以到 100。"
L.yourPowerTest = "你的能量：%d" -- Your Power: 42
L.yourAltPower = "你的%s：%d" -- e.g. Your Corruption: 42
L.player = "玩家 %d" -- Player 7
L.disableAltPowerDesc = "全局停用替代能量框架，啟用此選項將使任何首領戰都不顯示此框架。"

-----------------------------------------------------------------------
-- Auras.lua
--

L.auras = "光環" -- Buffs/Debuffs
L.aurasDesc = "BigWigs 使用獨立且醒目的大圖示來追蹤首領對你施放的減益效果。\n|cFF33FF99這能將關鍵的減益狀態與一般的負面效果區分開來，讓你迅速掌握自身狀況。|r\n\n"
--L.onlyActiveDuringBosses = "Only active during bosses"
--L.onlyActiveDuringBossesDesc = "Enabling this option means you will only ever see debuffs during a boss encounter, and not during trash fights."
--L.onlyActiveInRaids = "Only active in raids"
--L.onlyActiveInRaidsDesc = "Enabling this option means you will only ever see debuffs in raids, and not in dungeons or other zones."

L.createTestAura = "創建測試光環"
L.showDispelType = "顯示驅散類型圖示"
L.showDispelTypeDesc = "顯示驅散類型的小圖示。"
L.dispelType = "驅散類型指示"
L.iconSize = "圖示大小"
L.iconSpacing = "圖示間距"
L.showCooldown = "顯示冷卻動畫"
L.showCooldownText = "顯示冷卻文字"
L.cooldownDecimalsThreshold = "開始顯示小數（秒）"
L.cooldownDecimalsThresholdDesc = "設定倒數剩餘幾秒時開始顯示小數。設為 0 則不顯示小數。"
L.cooldownTextScale = "冷卻文字尺寸"
L.growthDirection = "圖示增長方向"
L.aurasOnYou = "自身光環"
L.aurasOnYouDesc = "設定你的光環圖示外觀。\n\n"
L.aurasOnAnother = "他人光環"
L.aurasOnAnotherDesc = "指定一名玩家，設定該玩家身上的光環圖示外觀。\n\n"
L.chooseAPlayer = "選擇一名玩家"
L.theOtherTank = "自動尋找坦克"
L.theOtherTankDesc = "顯示團隊中除你之外的第一名坦克所受到的首領減益效果。（目前：%s）"
L.onlyWhenYouAreTank = "僅在你也是坦克時顯示"
L.playerInYourGroup = "隊伍中的玩家"
--L.tankIndicator = "Tank Indicator"
L.maxIcons = "圖示最大數量"
L.maxIconsDesc = "最多顯示幾個圖示。"
L.aurasHelpTip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBigWigs：這個大圖示可以提示你或其他玩家（例如坦克）獲得的首領減益效果。"

L.aurasTestAnchorText = "玩家\n光環"
L.aurasTestTankAnchorText = "坦克\n光環"

L.auraSounds = "光環音效"
L.addAuraSpell = "添加法術"
L.addAuraSpellDesc = "可以是法術名稱或法術 ID；戰鬥記錄中的法術 ID 是最好的。"
L.invalidSpell = "無效法術"
L.bossDebuffsOnYou = "你：首領光環"
L.bossDebuffsOnTank = "坦克：首領光環"
L.showCountText = "顯示層數"
L.cooldownText = "倒數文字"
L.countText = "層數"
--L.target = "Target"
L.myself = "自己"
L.trigger = "觸發時機"
L.remove = "移除"
--L.throttle = "Throttle"
--L.throttleDesc = "How regularly this sound is allowed to play (in seconds) between each time the aura is triggered. If set to 0, the sound will play every time the aura triggers."
--L.auraSoundTankDesc = "Detects auras on the first player in your group with the \"tank\" role that isn't you. （當前：%s）"
--L.boss = "Boss"
--L.auraSoundBossDesc = "Detects auras on any unit shown on your boss frames during an encounter."
--L.enemy = "Enemy"
--L.auraSoundEnemyDesc = "Detects auras on visible nameplates (enemy nameplates must be enabled). Cannot distinguish between friendly and hostile nameplates."
--L.confirmRemoveAuraSound = "Are you sure you want to remove the aura sound for |cfffed000%s|r (%d)?"

-----------------------------------------------------------------------
-- AutoReply.lua
--

L.autoReply = "自動回覆"
L.autoReplyDesc = "在首領戰期間自動回覆密語"
L.responseType = "回應格式"
L.autoReplyFinalReply = "戰鬥結束後也發送密語"
L.guildAndFriends = "公會與好友"
L.everyoneElse = "所有人"

L.autoReplyBasic = "正處於首領戰的戰鬥中。"
L.autoReplyNormal = "正在與「%s」戰鬥。"
L.autoReplyAdvanced = "正在與「%s」（%s）戰鬥，尚有 %d/%d 人存活。"
L.autoReplyExtreme = "正在與「%s」（%s）戰鬥，尚有 %d/%d 人存活：%s"

L.autoReplyLeftCombatBasic = "已結束首領戰。"
L.autoReplyLeftCombatNormalWin = "已擊敗「%s」。"
L.autoReplyLeftCombatNormalWipe = "在「%s」的戰鬥中滅團。"
L.autoReplyLeftCombatAdvancedWin = "已擊敗「%s」，尚有 %d/%d 人存活。"
L.autoReplyLeftCombatAdvancedWipe = "在「%s」的戰鬥中滅團：%s"

-----------------------------------------------------------------------
-- Bars.lua
--

L.bars = "計時條"
L.style = "風格"
L.bigWigsBarStyleName_Default = "預設"
L.bigWigsBarStyleName_Blizzard = "暴雪"
L.testBarsBtn = "創建測試計時條"
L.testBarsBtn_desc = "創建一個測試計時條以測試當前顯示設定。"

L.toggleAnchorsBtnShow = "顯示移動錨點"
L.toggleAnchorsBtnHide = "隱藏移動錨點"
L.toggleAnchorsBtnHide_desc = "隱藏所有移動錨點，並鎖定所有元素的位置。"
L.toggleBarsAnchorsBtnShow_desc = "顯示所有移動錨點，使你可以移動計時條。"

L.emphasizeAt = "…（秒）後強調"
L.growingUpwards = "向上成長"
L.growingUpwardsDesc = "切換在錨點向上或向下成長。"
L.texture = "材質"
L.emphasize = L.EMPHASIZE

L.enable = "啟用"
L.move = "移動"
--L.moveDesc = "Moves bars that are close to expiring to the expiring bars anchor. If this option is off, expiring bars will simply change size and color."
--L.moveAt = "Move at... (seconds)"
--L.normalBars = "Normal Bars"
--L.expiringBars = "Expiring Bars"
--L.expiringBarsDesc = "When a normal bar is close to expiring, it automatically becomes an expiring bar. Expiring bars can move to a separate anchor and change size and color to draw your attention."
L.align = "對齊"
L.alignText = "文本對齊"
L.alignTime = "時間對齊"
L.time = "時間"
L.timeDesc = "在計時條上顯示或隱藏時間。"
L.textDesc = "是否顯示或隱藏計時條上的文字。"
L.icon = "圖示"
L.iconDesc = "顯示或隱藏計時條圖示。"
L.iconPosition = "圖示位置"
L.iconPositionDesc = "選擇將圖示置於計時條的哪一側。"
L.iconTooltip = "圖示提示"
L.iconTooltipDesc = "當滑鼠指向圖示時，顯示首領技能的詳細資訊。"
--L.detachedIcon = "Detached Icon"
--L.iconOffset = "Icon Offset"
--L.iconWidthOffset = "Icon Width Offset"
--L.barHeightOffset = "Bar Height Offset"
L.font = "字型"
L.restart = "重新加載"
--L.restartDesc = "Restarts expiring bars so they start from a full bar again."
L.fill = "填充"
L.fillDesc = "填充計時條而不是顯示為空。"
L.spacing = "間距"
L.spacingDesc = "更改每個計時條之間的間距"
L.visibleBarLimit = "最大可見數量"
L.visibleBarLimitDesc = "設定同時於螢幕上可見的計時條之最大數量。"

L.localTimer = "本地"
L.timerFinished = "%s：計時條[%s]到時間。"
L.customBarStarted = "自訂計時條「%s」開始於 %s 使用者 %s."
L.sendCustomBar = "發送自訂計時條 '%s' 到BigWigs與DBM使用者."

L.requiresLeadOrAssist = "這個功能需要團隊領隊或助理權限."
L.encounterRestricted = "此功能在戰鬥中不能使用。"
L.wrongCustomBarFormat = "不正確的格式。一個正確的範例是：/raidbar 20 文字"
L.wrongTime = "指定的時間無效。 <time> 可以為一個秒數，一個 分:秒，或是Mm。例如： 5、1:20 或 2m。"

L.wrongBreakFormat = "必須介於 1 至 60 分鐘之間。正確用法：/break 5"
L.sendBreak = "發送休息時間計時器到 BigWigs 和 DBM 用戶。"
L.breakStarted = "休息時間計時器由 %s 用戶 %s 發起。"
L.breakStopped = "休息時間計時器被 %s 取消了。"
L.breakBar = "休息時間"
L.breakMinutes = "休息時間將在 %d 分鐘後結束！"
L.breakSeconds = "休息時間將在 %d 秒後結束！"
L.breakFinished = "休息時間結束！"

L.indicatorTitle = "法術類型指示"
L.indicatorType_Deadly = "致命"
L.indicatorType_Bleed = "流血"
L.indicatorType_Magic = "魔法"
L.indicatorType_Dispels = "驅散"
L.indicatorType_Tank = "坦克"
L.indicatorType_Healer = "治療者"
L.indicatorType_Damager = "傷害輸出"

L.spellIndicatorsPosition = "圖示位置"
L.spellIndicatorsPositionDesc = "選擇將指示圖示顯示在計時條的哪一側。"
L.spellIndicatorsOffset = "圖示位置偏移"
L.spellIndicatorSize = "圖示大小"
L.spellIndicatorSizeDropdown_Large1 = "一個大圖示"
L.spellIndicatorSizeDropdown_Large2 = "二個大圖示"
L.spellIndicatorSizeDropdown_Large3 = "三個大圖示"
L.spellIndicatorSizeDropdown_Small4 = "四個小圖示"
L.spellIndicatorSizeDropdown_Small2 = "二個小圖示"

-----------------------------------------------------------------------
-- BossBlock.lua
--

L.bossBlock = "首領戰訊息封鎖"
L.bossBlockDesc = "設定首領戰鬥期間要封鎖的訊息。\n\n"
L.bossBlockAudioDesc = "設定首領戰鬥期間要靜音的音效。\n\n如果你已經在系統音效設定裡禁用了某些選項，它們將顯示為|cff808080灰色|r。\n\n"
L.movieBlocked = "已經看過此動畫，跳過"
L.blockEmotes = "封鎖畫面中央表情訊息"
L.blockEmotesDesc = "某些首領技能施放時會顯示首領表情，此類訊息過於冗長且不直觀。我們嘗試提供更精簡的訊息，不會影響遊戲體驗、也不會指示玩家要做什麼。\n\n請注意：若你想看首領表情，首領表情仍然會顯示於聊天視窗。"
L.blockMovies = "封鎖重覆的動畫"
L.blockMoviesDesc = "首領戰鬥中的動畫只會播放一次（你每部都能看一次）然後就會被封鎖。"
L.blockFollowerMission = "封鎖要塞彈出訊息"
L.blockFollowerMissionDesc = "要塞會彈出訊息，其中最主要的是追隨者任務完成的提示。\n\n這些彈出訊息有可能在首領戰鬥中遮蓋你的介面中重要的部份，因此我們建議封鎖這些彈出訊息。"
L.blockGuildChallenge = "封鎖公會挑戰彈出訊息"
L.blockGuildChallengeDesc = "公會挑戰彈出訊息會顯示幾種資訊，其中最主要的是你的公會中有小隊完成了一場英雄地城或挑戰地城。\n\n這些彈出訊息有可能在首領戰鬥中遮蓋你的介面，使你看不見重要的提示，因此我們建議封鎖這些彈出訊息。"
L.blockSpellErrors = "封鎖施法失敗訊息"
L.blockSpellErrorsDesc = "如「法術還沒準備好」等顯示於畫面上方的訊息會被封鎖。"
L.blockZoneChanges = "封鎖地區變更訊息"
L.blockZoneChangesDesc = "封鎖畫面中間偏上的地區變更提示訊息，例如「|cFF33FF99暴風城|r」或「|cFF33FF99奧格瑪|r」。"
L.audio = "音效"
L.music = "音樂"
L.ambience = "環境音效"
L.sfx = "音效"
L.errorSpeech = "錯誤提示語音"
L.disableMusic = "關閉音樂（推薦）"
L.disableAmbience = "關閉環境音效（推薦）"
L.disableSfx = "關閉音效（不推薦）"
L.disableErrorSpeech = "關閉錯誤提示語音（推薦）"
L.disableAudioDesc = "關閉魔獸世界的音效選項中的「%s」部份，然後在首領戰之後恢復。這可以幫助您專注在BigWigs的警告音效。"
L.blockTooltipQuests = "滑鼠提示不顯示任務資訊"
L.blockTooltipQuestsDesc = "當你在進行擊殺某首領的任務時，滑鼠提示指向首領會顯示「0/1 完成」，導致滑鼠提示框變得很大，啟用這項功能可以避免這個情況。"
L.blockObjectiveTracker = "隱藏任務追蹤"
L.blockObjectiveTrackerDesc = "在首領戰期間隱藏任務追蹤列表，使你的畫面能夠淨空。\n\n此功能於傳奇難度+ 或追蹤成就時會自動停用。"

L.blockTalkingHead = "隱藏 NPC 說話時彈出的「會話頭像」"
L.blockTalkingHeadDesc = "當 NPC 說話，|cffff4411有時候|r會在螢幕中下方彈出「會話頭像」的對話盒，內含 NPC 的頭像與台詞。\n\n你可以在特定模式的副本中將它設定為禁止顯示。\n\n|cFF33FF99請注意：|r\n 1) 此功能只會禁止框體顯示，不會禁用 NPC 語音，因此你仍然可以聽到 NPC 的對話。 \n 2) 為了安全起見，只有特定對像的會話頭像會被阻檔；任何特殊或獨特的對話（例如一次性任務）都不會被阻檔。 "
L.blockTalkingHeadDungeons = "普通 & 英雄地城"
L.blockTalkingHeadMythics = "傳奇 & 傳奇鑰石地城"
L.blockTalkingHeadRaids = "團隊副本"
L.blockTalkingHeadTimewalking = "時光漫遊（地城 & 團隊副本）"
L.blockTalkingHeadScenarios = "事件"
L.blockTalkingHeadDelves = "探究"

L.redirectPopups = "以 BigWigs 訊息取代通知橫幅"
L.redirectPopupsDesc = "以 BigWigs 訊息取代螢幕中央的通知橫幅，例如「|cFF33FF99寶庫欄位解鎖|r」。這些通知橫幅範圍太大、顯示時間太長，會遮擋介面上的其他元素，導致你無法點擊橫幅之後的東西。"
L.redirectPopupsColor = "橫幅替代訊息顏色"
L.blockDungeonPopups = "封鎖地城通知橫幅"
L.blockDungeonPopupsDesc = "有時候，進入地城彈出的通知橫幅會顯示很長的文本，啟用此選項可以完全隱藏它們。"
L.itemLevel = "物品等級%d"
L.newRespawnPoint = "新的復活點"
L.playerLevel = "等級%d"

L.userNotifySfx = "音效原被「首領戰訊息封鎖」功能關閉，現已強制重啟。"
L.userNotifyMusic = "音樂原被「首領戰訊息封鎖」功能關閉，現已強制重啟。"
L.userNotifyAmbience = "環境音效原被「首領戰訊息封鎖」功能關閉， 現已強制重啟。"
L.userNotifyErrorSpeech = "錯誤提示語音原被「首領戰訊息封鎖」功能關閉，現已強制重啟。"

L.subzone_grand_bazaar = "大市集" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "贊達拉港" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "東穿堂" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "顏色"

L.text = "文字"
L.textShadow = "文字陰影"
L.expiring_normal = "普通"
--L.expiring = "Expiring"
L.emphasized = "強調"

L.resetColorsDesc = "重置以上顏色為預設。"
L.resetAllColorsDesc = "如果為首領戰鬥自訂了顏色設定。這個按鈕將重置替換“所有”顏色為預設。"

L.red = "紅色"
L.redDesc = "一般戰鬥警報"
L.blue = "藍色"
L.blueDesc = "受到影響警報，例如獲得負面效果（中了debuff）。"
L.orange = "橘色"
L.yellow = "黃色"
L.green = "綠色"
L.greenDesc = "好事發生警報，例如負面效果移除（debuff消失）。"
L.cyan = "青色"
L.cyanDesc = "狀態改變警報，例如階段轉換。"
L.purple = "紫色"
L.purpleDesc = "坦克相關警報，例如對坦減益效果疊加（特定層數換坦的debuff）。"

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "倒數文字"
L.textCountdownDesc = "於倒數時顯示倒數文字"
L.countdownColor = "倒數顏色"
L.countdownVoice = "倒數音效"
L.countdownTest = "倒數測試"
L.countdownAt = "倒數…（秒）"
L.countdownAt_desc = "以秒為單位，選擇在首領技能來臨前幾秒開始倒數。"
L.countdown = "倒數"
L.countdownDesc = "倒數功能包括語音和文字倒數。預設情況下，此功能很少啟用，但你可以為任何技能單獨啟用；在首領模組的技能列表中點擊「>>」，就可以選擇單獨啟用特定技能的倒數。"
L.countdownAudioHeader = "語音倒數"
L.countdownTextHeader = "可視文字倒數"
L.resetCountdownDesc = "重設所有倒數計時自訂選項。"
L.resetAllCountdownDesc = "如果你更改了特定首領技能的倒數選項，這個按鈕會在重設所有倒數計時自訂選項時，一併將這些設定全部重置。"

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "訊息盒"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "向外通過 BigWigs 插件訊息顯示。這些包含了圖示，顏色和在同一時間在螢幕上的顯示4個訊息。新的訊息將再一次快速的放大和縮小來提醒用戶。新插入的訊息將增大並立即縮小提醒用戶注意。"
L.emphasizedSinkDescription = "以 BigWigs 強調訊息輸出此插件資訊。此訊息支持文字和顏色，同一時間只能顯示一條訊息。"
L.toggleMessagesAnchorsBtnShow_desc = "顯示所有移動錨點，使你可以移動訊息的位置。"

L.testMessagesBtn = "創建測試訊息"
L.testMessagesBtn_desc = "生成一個測試用的訊息，讓你查看目前設定的訊息外觀。"

L.bwEmphasized = "BigWigs 強調"
L.messages = "訊息"
L.emphasizedMessages = "強調訊息"
L.emphasizedDesc = "強調訊息的目的，是通過在螢幕中央顯示巨大的文字訊息，從而引起你的注意。 預設情況下，此功能很少啟用，但你可以為任何技能單獨啟用；在首領模組的技能列表中點擊「>>」，就可以選擇單獨啟用特定技能的強調訊息。"
L.uppercase = "大寫"
L.uppercaseDesc = "所有的強調訊息都會被轉換為大寫。"

L.useIcons = "使用圖示"
L.useIconsDesc = "訊息旁顯示圖示。"
L.classColors = "職業顏色"
L.classColorsDesc = "有時候訊息內包含了玩家名字，啟用此選項將以職業顏色著色他們的名字。."
L.chatFrameMessages = "聊天框體訊息"
L.chatFrameMessagesDesc = "除了顯示設定，輸出所有 BigWigs 訊息到預設聊天框體。"
L.chatFrameChoice = "選擇聊天框"
L.chatFrame = "聊天框 %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "字型大小"
L.none = "無"
L.thin = "細"
L.thick = "粗"
L.outline = "描邊"
L.monochrome = "點陣描邊"
L.monochromeDesc = "啟用像素化的點陣描邊，移除字體邊緣的平滑效果。"
L.fontColor = "字型顏色"
L.slugRendering = "Slug 字型渲染"
L.slugRenderingDesc = "使用 Slug 函式庫來渲染字型。這能讓大尺寸文字看起來更加銳利，但也可能會改變文字描邊的粗細。|cFF33FF99詳情請見 sluglibrary.com。|r"

L.displayTime = "顯示時間"
L.displayTimeDesc = "以秒計訊息顯示時間。"
L.fadeTime = "消退時間"
L.fadeTimeDesc = "以秒計訊息消退時間。"

L.messagesOptInHeaderOff = "訊息「手動啟用」模式：啟用此選項，會使所有首領模組的訊息預設為「停用」。\n\n你必須分別進入每個模組，手動開啟你想要顯示的訊息。\n\n"
L.messagesOptInHeaderOn = "首領模組的訊息目前處於|cFF33FF99「手動啟用」模式|r。若要顯示特定首領模組的訊息，請進入該首領技能的設定，並開啟「|cFF33FF99訊息|r」選項。\n\n"
L.messagesOptInTitle = "訊息「手動啟用」模式"
L.messagesOptInWarning = "|cffff4411警告！|r\n\n開啟「手動啟用」模式會關閉所有首領模組的訊息。你必須分別進入每個模組，啟用你需要的訊息。\n\n即將重載介面，確定要啟用嗎？"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "名條"
L.testNameplateIconBtn = "顯示測試圖示"
L.testNameplateIconBtn_desc = "創建一個測試圖示，在當前目標的名條上測試外觀設定。"
L.testNameplateTextBtn = "顯示測試文字"
L.testNameplateTextBtn_desc = "創建一個測試文字，在當前目標的名條上測試文字設定。"
L.stopTestNameplateBtn = "停止測試"
L.stopTestNameplateBtn_desc = "停止名條上的圖示與文字測試。"
L.noNameplateTestTarget = "你必需先選擇一個可攻擊的敵對目標，並顯示它的名條，才能使用測試功能。"
L.anchoring = "定位"
L.growStartPosition = "起始位置"
L.growStartPositionDesc = "第一個圖示的位置。"
L.growDirection = "增長方向"
L.growDirectionDesc = "存在複數圖示時，後續圖示的增長方向。"
L.iconSpacingDesc = "調整圖示與圖示之間的間距。"
L.nameplateIconSettings = "圖示設定"
L.keepAspectRatio = "維持寬高比"
L.keepAspectRatioDesc = "維持圖示的 1:1 寬高比，不隨名條的框架大小而拉伸。"
L.iconColor = "圖示顏色"
L.iconColorDesc = "更改圖示的材質顏色。"
L.desaturate = "去飽和度"
L.desaturateDesc = "使圖示顏色變成灰階，而非彩色。"
L.zoom = "縮放"
L.zoomDesc = "調整圖示的材質大小。"
L.showBorder = "顯示邊框"
L.showBorderDesc = "替圖示顯示邊框。"
L.border = "邊框"
L.borderColor = "邊框顏色"
L.borderSize = "邊框大小"
L.borderOffset = "邊框偏移"
L.borderName = "邊框材質"
L.borderDispelColor = "驅散類型邊框染色"
L.showNumbers = "數字"
L.showNumbersDesc = "替圖示顯示數字。"
L.cooldown = "冷卻"
L.cooldownEmphasizeHeader = "預設情況下，「強調」功能是停用的（0 秒）。將此數值設定為 1 秒或更高即可啟用「強調」功能；啟用後，你可以為這些倒數文字設定不同的字型顏色與大小。"
L.showCooldownSwipe = "顯示冷卻動畫"
L.showCooldownSwipeDesc = "當圖示代表的技能正在冷卻中，顯示轉圈的冷卻動畫效果。"
L.showCooldownEdge = "顯示冷卻指針" -- not sure there' s a term in zh already or not, probably not
L.showCooldownEdgeDesc = "當圖示代表的技能正在冷卻中，顯示轉圈的發光指針效果。"
L.inverse = "反轉"
L.inverseSwipeDesc = "反轉冷卻動畫效果。"
L.glow = "發光效果"
L.enableExpireGlow = "冷卻完畢發光效果"
L.enableExpireGlowDesc = "當技能冷卻結束，在圖示周圍顯示發光動畫效果。"
L.glowColor = "發光顏色"
L.glowType = "發光樣式"
L.glowTypeDesc = "替圖示周圍的發光動畫效果選擇樣式。"
L.nameplateTextSettings = "文字設定"
L.fixate_test = "鎖定" -- Text that displays to test on the frame
L.glowAt = "開始發光（秒）"
L.glowAt_desc = "設定技能的冷卻時間剩下幾秒時觸發發光效果。"
L.offsetX = "水平偏移"
L.offsetY = "垂直偏移"
L.headerIconSizeTarget = "當前目標的圖示尺寸"
L.headerIconSizeOthers = "其他目標的圖示尺寸"
L.headerIconPositionTarget = "當前目標的圖示位置"
L.headerIconPositionOthers = "其他目標的圖示位置"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "像素發光"
L.autocastGlow = "自動施法發光" -- 寵物的自動攻擊那種發光
L.buttonGlow = "快捷鍵發光"
L.procGlow = "脈衝發光" -- wa是"觸發光暈"?
L.speed = "速度"
L.animation_speed_desc = "發光動畫效果的播放速度。"
L.lines = "線條"
L.lines_glow_desc = "設定發光動畫效果中有幾條線條。"
L.intensity = "強度"
L.intensity_glow_desc = "設定發光動畫的強度，強度越高，閃光點越多。"
L.length = "長度"
L.length_glow_desc = "設定發光動畫效果中線條的長度。"
L.thickness = "粗細"
L.thickness_glow_desc = "設定發光動畫效果中線條的粗細。"
L.scale = "縮放"
L.scale_glow_desc = "調整發光動畫中閃光點的大小。"
L.startAnimation = "起始動畫"
L.startAnimation_glow_desc = "你選擇的發光效果有起始動畫效果，通常是一個閃爍。這個選項可以選擇是否啟用起始動畫。"

L.nameplateOptInHeaderOff = "\n\n\n\n名條「手動啟用」模式：啟用此選項，會使所有首領模組的名條圖示預設為「停用」。\n\n你必須逐一進入各個模組，手動開啟你想要顯示圖示的名條。\n\n"
L.nameplateOptInHeaderOn = "\n\n\n\n首領模組的名條圖示目前處於|cFF33FF99「手動啟用」模式|r。若要顯示特定目標的名條圖示，請進入該模組的設定，並開啟「|cFF33FF99名條|r」選項。\n\n"
L.nameplateOptInTitle = "名條「手動啟用」模式"
L.nameplateOptInWarning = "|cffff4411警告！|r\n\n開啟「手動啟用」模式會關閉所有首領模組的名條圖示。你必須分別進入每個模組，啟用你需要顯示圖示的名條。\n\n即將重載介面，確定要啟用嗎？"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "自訂距離指示器"
L.proximityTitle = "%d碼 / %d 玩家" -- yd = yards (short)
L.proximity_name = "距離監視"
L.soundDelay = "音效延遲"
L.soundDelayDesc = "當有人太靠近你時指定多長時間 BigWigs 重複間隔等待指定的音效。"

L.close = "關閉"
L.closeProximityDesc = "關閉距離監視器。\n\n要在所有首領戰鬥中停用此功能，你需要到選項的「距離監視」中勾選停用。"
L.lock = "鎖定"
L.lockDesc = "鎖定顯示視窗，防止被移動和縮放。"
L.title = "標題"
L.titleDesc = "顯示或隱藏標題。"
L.background = "背景"
L.backgroundDesc = "顯示或隱藏背景。"
L.toggleSound = "切換音效"
L.toggleSoundDesc = "當近距離視窗有其他過近玩家時切換任一或關閉聲效。"
L.soundButton = "音效按鈕"
L.soundButtonDesc = "顯示或隱藏音效按鈕。"
L.closeButton = "關閉按鈕"
L.closeButtonDesc = "顯示或隱藏關閉按鈕。"
L.showHide = "顯示/隱藏"
L.abilityName = "技能名稱"
L.abilityNameDesc = "在視窗上面顯示或隱藏技能名稱。"
L.tooltip = "工具提示"
L.tooltipDesc = "顯示或隱藏近距離顯示從首領戰鬥技能獲取的法術提示。"

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "倒數類型"
L.combatLog = "自動戰鬥記錄"
L.combatLogDesc = "開怪倒數啟動時，自動開始戰鬥記錄，戰鬥結束後自動停止。"

L.pull = "開怪倒數"
L.engageSoundTitle = "首領戰開始時播放音效"
L.pullStartedSoundTitle = "開怪倒數啟動時播放音效"
L.pullStartedMessageTitle = "開怪倒數啟動時顯示訊息"
L.pullFinishedSoundTitle = "開怪倒數結束時播放音效"
L.pullStartedBy = "%s發起開怪倒數。"
L.pullStopped = "%s取消了開怪倒數。"
L.pullStoppedCombat = "開怪倒數因為你進入戰鬥而取消。"
L.pullIn = "%d秒後開怪"
L.sendPull = "向你的團隊發送開怪倒數。"
L.wrongPullFormat = "無效倒數。正確的格式範例： /pull 5"
L.countdownBegins = "開始倒數"
L.countdownBegins_desc = "以秒為單位，選擇在開怪倒數剩餘幾秒時開始倒數。"
L.pullExplainer = "\n|cFF33FF99/pull|r 會啟動預設的 10 秒倒數計時器。\n|cFF33FF99/pull 7|r 會啟動一個 7 秒倒數計時器，你可以自行設定秒數。\n另外，你也可以在下方設定倒數快捷鍵。\n\n"
L.pullKeybindingDesc = "設定用來啟動開怪倒數的快捷鍵。"

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "圖示"
L.raidIconsDescription = "某些首領戰可能遇到包括但不限於會波及臨近隊友的炸彈類技能、凝視追趕特定玩家的怪物、或類似被特別關注的點名技能，這裡可以自訂團隊圖示來標記這些玩家。\n\n如果只遇到一種技能，很好，只有第一個圖示會被使用。單場戰鬥中，一個圖示不會被使用在兩個不同的技能上，並且同一個技能在下次總是使用相同圖示。\n\n|cffff4411注意：如果玩家已經被手動標記，BigWigs 將不會改變他的團隊標記。|r"
L.primary = "主要"
L.primaryDesc = "戰鬥時使用的第一個團隊圖示。"
L.secondary = "次要"
L.secondaryDesc = "戰鬥時使用的第二個團隊圖示。"

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "音效"
L.soundsDesc = "BigWigs 使用「主音量」通道播放全部音效。如果你覺得音量過小或過大，打開系統音效設定並調整「主音量」捲動軸至適中。\n\n下列選項可以全局設定特定動作播放的提示音效，或設為「None」來停用它們。如果你想更改特定首領技能的提示音效，在首領模組的技能列表中點擊「>>」即可單獨指定。\n\n"
L.oldSounds = "傳統音效設定"

L.Alarm = "鬧鈴"
L.Info = "資訊"
L.Alert = "警告"
L.Long = "長響"
L.Warning = "警報"
L.onyou = "當一個法術或增減益光環施放在你身上時（點名）"
L.underyou = "當你需要離開一個地板技能的範圍時（跑位）"
L.privateaura = "當私有光環施放在你身上時（點名）"

L.customSoundDesc = "播放選定的自訂的聲音，而不是由模塊提供的。"
L.resetSoundDesc = "將前面的音效設定重設為預設值。"
L.resetAllCustomSound = "如果設置全部首領戰鬥自訂的聲音，此按鈕將重置「全部」以這裡自訂的聲音來代替。"
L.soundResetPrint = "「|cFF436EEE%s|r」模組使用的自訂音效「|cFF436EEE%s|r」已不存在。現已重置為預設音效。"

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "首領統計"
L.bossStatsDescription = "記錄與首領相關的各種統計數據，例如你獲勝的次數、被擊敗的次數、首勝日期和最快紀錄。你可以在每個首領的頁面查看統計資料，沒有記錄的首領會隱藏統計資料。"
L.createTimeBar = "顯示「最快擊敗」計時條"
L.bestTimeBar = "最快時間"
L.healthPrint = "血量：%s。"
L.healthFormat = "%s（%.1f%%）"
L.chatMessages = "聊天訊息"
L.newFastestVictoryOption = "新的最佳紀錄"
L.victoryOption = "你的勝利"
L.defeatOption = "你的戰敗"
L.bossHealthOption = "首領血量"
L.bossVictoryPrint = "你擊敗了「%s」，用時%s。" -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "你被「%s」擊敗，用時%s。" -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "新的最快紀錄：（-%s）" -- New fastest victory: (-COMBAT_DURATION)

-----------------------------------------------------------------------
-- Timeline.lua
--

L.timeline = "暴雪時間軸"
L.blizzTimelineSettings = "暴雪首領技能時間軸"	-- follow official translate
L.blizzTimelineSettingsNote = "|cffff4411本頁選項僅控制暴雪內建設定，在此提供是為了方便你與 BigWigs 的設定一起調整。|r"
L.enableBlizzTimeline = "啟用暴雪的首領技能（時間軸）"	-- follow official translate，編輯模式裡這個元素就叫「首領技能」
L.enableBlizzTimelineDesc = "在暴雪內建的首領技能時間軸上顯示所有的首領戰計時條。"
L.show_bars = "顯示來源"
L.bigwigsEnhancedTimers = "BigWigs 風格的計時條 + BigWigs 的增強計時 |cFF33FF99（推薦）|r"
L.blizzBasicAsBars = "BigWigs 風格的計時條 + 暴雪的內建計時"
L.blizzBasicAsBlizzTimeline = "暴雪的「首領技能」時間軸 + 暴雪的內建計時（完全使用暴雪原生）"
L.developerMode = "開發者模式"
L.enhancedModeWarning = "注意！\n\n停用 BigWigs 的增強計時會同步關閉 BigWigs 的其他首領戰功能，包含：\n\n計時條顏色、技能別名、技能計數、自訂音效和語音、倒數計時、計時條開關、額外訊息等等。"
L.blizzTimelineEnhancedWarning = "注意！\n\nBigWigs 增強功能不支援暴雪的「首領技能」時間軸。無法使用技能別名，而且計時可能不準確。\n\n確定要啟用它嗎？"

-----------------------------------------------------------------------
-- Victory.lua
--

L.Victory = "勝利訊息"
L.victoryHeader = "設定擊敗首領後顯示的訊息。"
L.victorySound = "播放勝利音效"
L.victoryMessages = "顯示擊敗首領訊息"
L.victoryMessageBigWigs = "顯示 BigWigs 訊息"
L.victoryMessageBigWigsDesc = "BigWigs 訊息是一條簡單的「已戰勝」訊息。"
L.victoryMessageBlizzard = "顯示暴雪內建訊息"
L.victoryMessageBlizzardDesc = "暴雪內建訊息是畫面中央巨大的淡出淡入動畫效果。"
L.defeated = "你戰勝了%s！" -- 比較適合中文語法

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "滅團"
L.wipeSoundTitle = "滅團時播放音效"
L.respawn = "重生"
L.showRespawnBar = "顯示重生倒數計時器"
L.showRespawnBarDesc = "為滅團後首領重生倒數顯示計時器。"
