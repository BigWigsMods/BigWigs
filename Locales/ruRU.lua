local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "ruRU")
if not L then return end

L.tempRenameFeat = "Вы теперь можете |cFF436EEEпереименовать|r любые способности боссов открыв их дополнительные настройки (>>) и нажав на вкладку Переименовать."

-- API.lua
L.showAddonBar = "Аддон '|cFF436EEE%s|r' создал '%s' полосу длительности."
L.requestAddonProfile = "Аддон '|cFF436EEE%s|r' создал копию строки экспорта Вашего профиля для профиля с именем |cFF33FF99'%s'|r."
L.shortMinutesAndSeconds = "%d мин %d сек" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d сек" -- 28 Seconds
L.shortSubTenSeconds = "%.1f сек" -- 3.2 Seconds
L.accept = "Принять"
L.cancel = "Отмена"
L.confirm_profile_swap = "Аддон |cFF436EEE\"%s\"|r хочет автоматически поменять ваш BigWigs профиль на :\n\n|cFF33FF99\"%s\"|r\n\nВы уверены что хотите этого?"

-- Core.lua
L.berserk = "Берсерк"
L.berserk_desc = "Предупреждать и отсчитывать время до берсерка."
L.altpower = "Отображение альтернативной энергии"
L.altpower_desc = "Показывать окно с альтернативной энергией, в котором выводится информация о значениях этой энергии для каждого игрока вашего рейда."
L.infobox = "Информационный блок"
L.infobox_desc = "Показать блок с информацией, связанной с текущим боем."
L.stages = "Фазы"
L.stages_desc = "Включает функционал, связанный с различными фазами боя, такие как уведомление о смене фазы, полоска длительности фазы, и т.д."
L.warmup = "Подготовка"
L.warmup_desc = "Время, когда начнется схватка с боссом."
L.proximity = "Отображение близости"
L.proximity_desc = "Показывать окно близости при соответствующей схватке, выводя список игроков, которые стоят слишком близко к вам."
L.adds = "Адды"
L.adds_desc = "Включает функционал связанный с различными помощниками во время боя с боссом."
L.health = "Здоровье"
L.health_desc = "Активирует отображение различной информации, связанной со здоровьем во время боя с боссом."
L.energy = "Энергия"
L.energy_desc = "Активирует отображение различной информации, связанной с уровнями энергии во время боя с боссом."
--L.flight = "Flight Timer"
--L.flight_desc = "Show how long a flight will take."

L.already_registered = "|cffff0000ВНИМАНИЕ:|r |cff00ff00%s|r (|cffffff00%s|r) уже загружен как модуль BigWigs, но что-то пытается зарегистрировать его ещё раз. Обычно, это означает, что у вас две копии этого модуля в папке с модификациями (возможно, из-за ошибки программы для обновления модификаций). Мы рекомендуем вам удалить все папки BigWigs и установить его с нуля."

-- Loader / Options.lua
L.okay = "OK"
L.officialRelease = "Вы используете официальную версию BigWigs %s (%s)."
L.alphaRelease = "Вы используете АЛЬФА-ВЕРСИЮ BigWigs %s (%s)."
L.sourceCheckout = "Вы используете отладочный BigWigs %s прямо из репозитория."
L.littlewigsOfficialRelease = "Вы используете официальную версию LittleWigs (%s)."
L.littlewigsAlphaRelease = "Вы используете АЛЬФА-ВЕРСИЮ LittleWigs (%s)."
L.littlewigsSourceCheckout = "Вы используете отладочный LittleWigs прямо из репозитория."
L.guildRelease = "Вы используете версию %d BigWigs, созданную для вашей гильдии на версии %d официального дополнения."
L.getNewRelease = "Ваш BigWigs устарел(/bwv), но вы можете легко его обновить с помощью CurseForge Client. Также, Вы можете обновиться вручную на сайтах curseforge.com или addons.wago.io."
L.warnTwoReleases = "Ваш BigWigs устарел на две версии! Ваша версию может содержать ошибки, меньше возможностей, а может быть и неправильные таймеры. Крайне рекомендуется обновиться."
L.warnSeveralReleases = "|cffff0000Ваш BigWigs устарел на %d версий!! ОЧЕНЬ рекомендуется обновиться, чтобы предотвратить ошибки синхронизации с другими игроками!|r"
L.warnOldBase = "Вы используете версию для гильдии BigWigs (%d), но ваша базовая версия (%d) на %d версий устарела. Это может вызвать проблемы."

L.tooltipHint = "|cffeda55fПравый клик|r открыть настройки."
L.activeBossModules = "Активные модули боссов:"

L.oldVersionsInGroup = "В вашей группе есть игроки с устаревшими версиями BigWigs. Для получения более подробной информации введите команду /bwv."
L.upToDate = "Текущий:"
L.outOfDate = "Устарело:"
L.dbmUsers = "Пользователи DBM:"
L.noBossMod = "Нет аддона:"
L.offline = "Не в сети"

L.missingAddOnPopup = "Отсутствует модификация |cFF436EEE%s|r."
L.missingAddOnRaidWarning = "Отсутствует модификация |cFF436EEE%s|r. В этой зоне не будут отображаться таймеры!"
L.outOfDateAddOnPopup = "Аддон |cFF436EEE%s|r устарел!"
L.outOfDateAddOnRaidWarning = "Аддон |cFF436EEE%s|r устарел! Текущая версия: v%d.%d.%d последняя: v%d.%d.%d!"
L.disabledAddOn = "У вас выключена модификация |cFF436EEE%s|r, таймеры не будут показываться."
L.removeAddOn = "Пожалуйста, удалите '|cFF436EEE%s|r', ему на смену пришло '|cFF436EEE%s|r'."
L.outOfDateContentPopup = "ВНИМАНИЕ!\nВы обновили |cFF436EEE%s|r но необходимо также обновить основную модификацию |cFF436EEEBigWigs|r .\nИгнорирование приведёт к ошибочному функционированию."
L.outOfDateContentRaidWarning = "|cFF436EEE%s|r требует %d версию основной модификации |cFF436EEEBigWigs|r для грамотного функционирования. Текущая версия - %d."
L.addOnLoadFailedWithReason = "BigWigs не смог загрузить аддон |cFF436EEE%s|r по причине: %q. Сообщи разрабу BigWigs!"
L.addOnLoadFailedUnknownError = "BigWigs вызвал ошибку при попытке загрузить аддон |cFF436EEE%s|r. Сообщи разрабу BigWigs!"
L.newFeatures = "Новые возможности BigWigs:"
L.parentheses = "%s (%s)"

L.expansionNames = {
	"Классика", -- Classic
	"The Burning Crusade", -- The Burning Crusade -- would rather leave untranslated
	"Гнев Короля Лича", -- Wrath of the Lich King
	"Катаклизм", -- Cataclysm
	"Туманы Пандарии", -- Mists of Pandaria
	"Воеводы Дренора", -- Warlords of Draenor
	"Легион", -- Legion
	"Битва за Азерот", -- Battle for Azeroth
	"Темные Земли", -- Shadowlands
	"Dragonflight", -- Dragonflight -- Can't figure a out a good way to translate this
	"The War Within", -- The War Within
	"Midnight", -- Midnight
}
--L.forever = "Forever" -- WoW Forever
L.littleWigsExtras = {
	["LittleWigs_Delves"] = "Вылазки",
	["LittleWigs_CurrentSeason"] = "Текущий сезон",
}
L.dayNamesShort = {
	"ВС", -- Sunday
	"ПН", -- Monday
	"ВТ", -- Tuesday
	"СР", -- Wednesday
	"ЧТ", -- Thursday
	"ПТ", -- Friday
	"СБ", -- Saturday
}
L.dayNames = {
	"Воскресенье",
	"Понедельник",
	"Вторник",
	"Среда",
	"Четверг",
	"Пятница",
	"Суббота",
}
L.monthNames = {
	"января",
	"февраля",
	"марта",
	"апреля",
	"мая",
	"июня",
	"июля",
	"августа",
	"сентября",
	"октября",
	"ноября",
	"декабря",
}
L.dateFormat = "%s, %d %s %d г." -- Date format: "Monday 1 January 2025"

-- Media.lua (These are the names of the sounds in the dropdown list in the "sounds" section)
L.Beware = "Берегитесь (Алгалон)"
L.FlagTaken = "Взятие флага (PvP)"
L.Destruction = "Разрушение (Кил'джеден)"
L.RunAway = "Беги, малышка, беги (Злой и страшный серый волк)"
L.spell_on_you = "BigWigs: Заклинание на тебе"
L.spell_under_you = "BigWigs: Заклинание под тобой"
L.simple_no_voice = "Простой (без звука)"

-- Options.lua
L.options = "Настройки"
L.optionsKey = "ID: %s" -- The ID that messages/bars/options use
L.raidBosses = "Рейдовые боссы"
L.dungeonBosses = "Боссы подземелий"
L.introduction = "Добро пожаловать в BigWigs, где бродят боссы. Пожалуйста, пристегните ремни безопасности, запаситесь печеньками и наслаждайтесь поездкой. Он не cъест ваших детей, но поможет подготовиться к встречи с новыми боссами, словно для обеда из 7-ми блюд вашего рейда."
L.sound = "Звук"
L.minimapIcon = "Иконка у миникарты"
L.minimapToggle = "Показать/скрыть иконку у миникарты."
L.compartmentMenu = "Не показывать иконку в списке карты"
L.compartmentMenu_desc = "Отключение этой настройки будет показывать BigWigs в списке аддонов возле карты. Советуется оставить эту настройку активной."
L.configure = "Настройка"
L.resetPositions = "Сброс позиции"
L.selectEncounter = "Выберите схватку"
L.primary_aura_spellId = "Основное заклинание ID: %d"
L.secondary_aura_spellIds = "Вторичное/ые заклинание/я ID: %s"
--L.auraDispelType = "Dispel type: %s"
L.auraDispel_magic = "Магия"
L.auraDispel_curse = "Проклятие"
L.auraDispel_disease = "Болезнь"
L.auraDispel_poison = "Яд"
L.auraDispel_bleed = "Кровотечение"
--L.auraMechanic = "Mechanic: %s"
L.auraMechanic_charmed = "Подчинение"
L.auraMechanic_disoriented = "Дезориентация"
L.auraMechanic_disarmed = "Без оружия"
L.auraMechanic_distracted = "Отвлечение"
L.auraMechanic_fleeing = "Паника"
L.auraMechanic_knockbacked = "Отбрасывание"
L.auraMechanic_rooted = "Обездвиживание"
L.auraMechanic_slowed = "Замедление"
L.auraMechanic_silenced = "Немота"
L.auraMechanic_asleep = "Сон"
L.auraMechanic_snared = "Сковывание"
L.auraMechanic_stunned = "Оглушение"
L.auraMechanic_frozen = "Заморозка"
L.auraMechanic_incapacitated = "Паралич"
L.auraMechanic_bleeding = "Кровотечение"
L.auraMechanic_healing = "Лечение"
L.auraMechanic_polymorphed = "Превращение"
L.auraMechanic_banished = "Изгнание"
L.auraMechanic_shielded = "Защита"
L.auraMechanic_shackled = "Оковы"
L.auraMechanic_mounted = "Верхом"
L.auraMechanic_infected = "Заражение"
L.auraMechanic_turned = "Обращение"
L.auraMechanic_horrified = "Ужас"
L.auraMechanic_invulnerable = "Неуязвимость"
L.auraMechanic_interrupted = "Прерывание"
L.auraMechanic_dazed = "Головокружение"
L.auraMechanic_discovery = "Открытие"
L.auraMechanic_sapped = "Ошеломление"
L.auraMechanic_enraged = "Исступление"
L.auraMechanic_wounded = "Ранение"
L.auraMechanic_taunted = "Провокация"
L.onApplied = "Когда аура применяется"
L.onDose = "Когда аура получает стак"
L.onRemoved = "Когда аура пропадает"
L.listAbilities = "Вывести способности в групповой чат"
L.parenthesesID = "%s |cffA5A5A5(ID: %s)|r"

L.dbmFaker = "Маскировка под DBM"
L.dbmFakerDesc = "Если пользователь DBM делает проверку версий, чтобы увидеть у кого стоит аддон, он обнаружит вас в этом списке. Полезно для гильдий, которые заставляют использовать DBM."
L.zoneMessages = "Показывать сообщения для игровой зоны"
L.zoneMessagesDesc = "Отключив, вы перестанете получать сообщения при входе в зону, для которой нет таймеров BigWigs. Мы рекомендуем оставить включенной, чтобы в случае создания таймеров для новой зоны, вы могли сразу узнать об этом."
L.englishSayMessages = "Сообщения в чат только на Английском"
L.englishSayMessagesDesc = "Все сообщения типа 'сказать' и 'крикруть' во время босса будут всегда отправленны исключительно на английском языке. Потенциально полезно, если в группе игроки с разными родными языками."

L.slashDescTitle = "|cFFFED000Быстрые команды:|r"
L.slashDescPull = "|cFFFED000/pull:|r Отправляет отсчет атаки в рейд."
L.slashDescBreak = "|cFFFED000/break:|r Отправляет таймер перерыва в рейд."
L.slashDescRaidBar = "|cFFFED000/raidbar:|r Отправляет свою полосу в рейд."
L.slashDescLocalBar = "|cFFFED000/localbar:|r Создает таймер, который видите только вы."
L.slashDescRange = "|cFFFED000/range:|r Открывает индикатор близости."
L.slashDescVersion = "|cFFFED000/bwv:|r Выполняет проверку версий BigWigs."
L.slashDescConfig = "|cFFFED000/bw:|r Открывает настройки BigWigs."

L.gitHubDesc = "|cFF33FF99BigWigs это программное обеспечение с открытым исходным кодом, который размещен на GitHub. Мы всегда ищем новых людей, чтобы помочь нам, и каждый желающий может осмотреть наш код, внести свой вклад и отправить отчеты об ошибках. BigWigs хорош, только благодаря помощи большей части сообщества WoW.|r"

L.BAR = "Полосы"
L.MESSAGE = "Сообщения"
L.ICON = "Иконка"
L.SAY = "Сказать"
L.FLASH = "Мигание"
L.EMPHASIZE = "Увеличение"
L.ME_ONLY = "Только, когда на мне"
L.ME_ONLY_desc = "Когда вы включите данную опцию, сообщения для способности будут показываться, только если затрагивают вас. Например, 'Бомба: Игрок' будет показываться только, когда на вас."
L.PULSE = "Импульс"
L.PULSE_desc = "В дополнение к мигающему экрану, вы также получите иконку, связанную с конкретной способностью, в центре экрана, для привлечения внимания."
L.MESSAGE_desc = "Большинство способностей сопровождаются одним или несколькими сообщениями, которые BigWigs будет отображать на экране. Если вы отключите эту опцию, существующие сообщения не будут отображаться."
L.BAR_desc = "Полосы отображаются для некоторых способностей, если это необходимо. Если способность сопровождается полоской, которую вы хотите скрыть, отключите эту опцию"
L.FLASH_desc = "Некоторые способности могут быть более важными, чем другие. Если вы хотите, чтобы ваш экран мигал, при использовании таких способностей, отметьте эту опцию."
L.ICON_desc = "BigWigs может отмечать пострадавших от способностей иконкой. Это способствует их легкому обнаружению."
L.SAY_desc = "Сообщения над головами персонажей легко обнаружить. BigWigs будет использовать канал 'cказать' для оповещения персонажей поблизости, если на вас враждебный эффект."
L.EMPHASIZE_desc = "Включение этой опции увеличит любые сообщения связанные с данной способностью, делая их более видимыми. Вы можете настроить размер и шрифт увеличенных сообщений в главных настройках \"Сообщений\"."
L.PROXIMITY = "Радар"
L.PROXIMITY_desc = "Иногда способности требуют от вас рассредоточиться. Отображение близости будет специально показываться для таких способностей, так что вы сможете понять с одного взгляда, в безопасности вы или нет."
L.ALTPOWER = "Отображение альтернативной энергии"
L.ALTPOWER_desc = "Некоторые битвы используют механику альтернативной энергии. Отображение альтернативной энергии позволяет увидеть минимальные и максимальные значения энергии, что может пригодится для определенных видов тактик."
L.TANK = "Только танки"
L.TANK_desc = "Некоторые способности важны только для танков. Если вы хотите видеть предупреждения для таких способностей, несмотря на вашу роль, отключите эту опцию."
L.HEALER = "Только лекари"
L.HEALER_desc = "Некоторые способности важны только для лекарей. Если вы хотите видеть предупреждения для таких способностей, несмотря на вашу роль, отключите эту опцию."
L.TANK_HEALER = "Только танки и лекари"
L.TANK_HEALER_desc = "Некоторые способности важны только для танков и лекарей. Если вы хотите видеть предупреждения для таких способностей, несмотря на вашу роль, отключите эту опцию."
L.DISPEL = "Только для рассеивателей"
L.DISPEL_desc = "Если вы хотите видеть предупреждения для способности, которую не можете рассеять, отключите опцию."
L.VOICE = "Голосовое оповещение"
L.VOICE_desc = "Если установлен плагин голосового оповещения, эта опция позволит проиграть звуковой файл с голосовым предупреждением для вас."
L.COUNTDOWN = "Обратный отсчет"
L.COUNTDOWN_desc = "Если включено, будет звуковое и визуальное оповещение обратного отсчета 5 последних секунд. Представьте, кто-то отсчитывает \"5... 4... 3... 2... 1...\" большими цифрами посередине экрана."
L.CASTBAR_COUNTDOWN = "Отсчёт (только полоски заклинаний)"
L.CASTBAR_COUNTDOWN_desc = "Если включено, звуковой и аудиоотсчёт будет добавлен для последних 5 секунд полоски."
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "Во время произнесения заклинаний боссов обычно воспроизводится звук. При отключении этой опции ни один из звуков не будет воспроизведён."
L.CASTBAR = "Полосы применения"
L.CASTBAR_desc = "Полосы применения заклинаний иногда отображаются на определённых боссах, чтобы привлечь внимание к важной способности. Если эта способность сопровождается полосой применения, которую вы хотите скрыть, отключите данную опцию."
L.SAY_COUNTDOWN = "Отсчет в /сказать"
L.SAY_COUNTDOWN_desc = "Облачка чата легко заметить. BigWigs будет производить отсчет в /сказать, чтобы оповестить рядом стоящих игроков об окончании времени способности на Вас."
L.ME_ONLY_EMPHASIZE = "Выделить (только для себя)"
L.ME_ONLY_EMPHASIZE_desc = "С включенной опцией все сообщения, связанные с данной способностью будут выделены ТОЛЬКО тогда, когда использованы на Вас, становясь более заметными."
L.NAMEPLATE = "Полосы здоровья"
L.NAMEPLATE_desc = "С включенной опцией, функционал связанный с иконком или текстом, связанный с данной способностью, будет активирован. Это упрощает процесс поиска НПЦ, который использует данную способность, когда таких НПЦ несколько."
L.PRIVATE = "Приватные ауры"
L.PRIVATE_desc = "Приватные ауры не могут быть отслежены как обычно, но звуковое уведомление \"на себе\" может быть включено во вкладке Звука."

L.advanced_options = "Дополнительные настройки"
L.back = "<< Назад"

L.tank = "|cFFFF0000Только для танков.|r "
L.healer = "|cFFFF0000Только для лекарей.|r "
L.tankhealer = "|cFFFF0000Только для танков и лекарей.|r "
L.dispeller = "|cFFFF0000Только для рассеивателей.|r "

L.renames = "Переименовать"
L.noteLabel = "%s (|cFFFFFF99%s|r)"
L.renameLabel = "%s (|cFF3366FF%s|r)"
L.renameHeader = "Установить собственное название для способности. Этот текст будет использован вместо названия способности во всех сообщениях и полосах.\n\n"
L.spellName = "Название способности"
L.spellNameResetDesc = "Эта способность имеет специальное название по умолчанию, нажмите на эту кнопку что-бы использовать изначальное название (обычно название способности)."

-- Sharing.lua
L.import = "Импорт"
L.import_info = "После ввода строки, выберите, какие настройки вы хотите импортировать.\nЕсли настройки не доступны в строке импорта, их нельзя будет выбрать."
L.import_info_active = "Выберите, какие настройки вы хотите импортировать, а затем нажмите кнопку импорта."
L.import_info_none = "|cFFFF0000Строка импорта устарела либо несовместима.|r"
L.export = "Экспорт"
L.export_core = "Экспорт общих настроек"
L.export_info = "Выбрать настроки, которыми вы хотите поделиться экспортом.\n\n|cffff4411Копируются только общие настройки, не затрагивая конкретных боссов.|r"
L.export_string = "Строка экспорта"
L.export_string_desc = "Скопируйте эту строку, что бы победиться настройками."
L.import_string = "Строка импорта"
L.import_string_desc = "Вставьте сюда строку импорта."
L.position = "Позиция"
L.settings = "Настройки"
L.other_settings = "Другие настройки"
L.nameplate_settings_import_desc = "Импортировать все настройки полос здоровья."
L.nameplate_settings_export_desc = "Экспорт всех настроек полос здоровья."
L.position_import_bars_desc = "Импортировать позицию (якоря) полос."
L.position_import_messages_desc = "Импортировать позицию (якоря) сообщений."
L.position_import_countdown_desc = "Импортировать позицию (якоря) отсчёта."
--L.position_import_auras_desc = "Import the position (anchors) of the auras."
L.position_export_bars_desc = "Экспортировать позицию (якоря) полос."
L.position_export_messages_desc = "Экспортировать позицию (якоря) сообщений."
L.position_export_countdown_desc = "Экспортировать позицию (якоря) отсчёта."
--L.position_export_auras_desc = "Export the position (anchors) of the auras."
L.settings_import_bars_desc = "Импортировать общие настройки полос, такие как размер, шрифт и т.д."
L.settings_import_messages_desc = "Импортировать общие настройки сообщений, такие как размер, шрифт и т.д."
L.settings_import_countdown_desc = "Импортировать общие настройки отсчёта, такие как размер, шрифт и т.д."
--L.settings_import_auras_desc = "Import the general aura settings such as size, font, etc."
L.settings_export_bars_desc = "Экспортировать общие настройки полос, такие как размер, шрифт и т.д."
L.settings_export_messages_desc = "Экспортировать общие настройки сообщений, такие как размер, шрифт и т.д."
L.settings_export_countdown_desc = "Экспортировать общие настройки отсчёта, такие как размер, шрифт и т.д."
--L.settings_export_auras_desc = "Export the general aura settings such as size, font, etc."
L.colors_import_bars_desc = "Импортировать цвета полос."
L.colors_import_messages_desc = "Импортировать цвета сообщений."
L.color_import_countdown_desc = "Импортировать цвет отсчёта."
L.colors_export_bars_desc = "Экспортировать цвета полос."
L.colors_export_messages_desc = "Экспортировать цвета сообщений."
L.color_export_countdown_desc = "Экспортировать цвет отсчёта."
L.confirm_import = "Выбранные настройки строки импорта перезапишут настройки в текущем профиле: \n\n|cFF33FF99\"%s\"|r\n\nВы уверенны, что хотите это сделать ?"
L.confirm_import_addon = "Модификация |cFF436EEE\"%s\"|r хочет импортировать настройки BigWigs, перезаписал настройки текущего профиля: \n\n|cFF33FF99\"%s\"|r\n\nВы уверенны, что хотите это сделать ?"
L.confirm_import_addon_new_profile = "Модификация |cFF436EEE\"%s\"|r хочет создать новый профиль BigWigs: \n\n|cFF33FF99\"%s\"|r\n\nПринятия этих изменений переключит профиль на этот."
L.confirm_import_addon_edit_profile = "Модификация |cFF436EEE\"%s\"|r хочет отредактировать один из профилей BigWigs: \n\n|cFF33FF99\"%s\"|r\n\nПринятия этих изменений переключит профиль на этот."
L.no_string_available = "В строке импорте не найдено текста. Сперва импортируйте строку."
L.no_import_message = "Никакие настройки не были импортированны."
L.import_success = "Импортированно: %s" -- Imported: Bar Anchors, Message Colors
L.imported_bar_positions = "Полосы: позиция" -- Intentionally used this format to make it easier on the first glance. Would need to swap first and second words otherwise. Refers to all further lines
L.imported_bar_settings = "Полосы: настройки"
L.imported_bar_colors = "Полосы: цвет"
L.imported_message_positions = "Сообщения: позиция"
L.imported_message_settings = "Сообщения: настройки"
L.imported_message_colors = "Сообщения: цвет"
L.imported_countdown_position = "Отсчёт: позиция"
L.imported_countdown_settings = "Отсчёт: настройки"
L.imported_countdown_color = "Отсчёт: цвет"
L.imported_nameplate_settings = "Настройки полос здоровья"
L.imported_mythicplus_settings = "Настройки эпохальных+"
L.mythicplus_settings_import_desc = "Импортировать все настройки эпохальных+."
L.mythicplus_settings_export_desc = "Экспортировать все настройки эпохальных+."
L.imported_battleres_settings = "Настройки боевого воскрешения"
L.battleres_settings_import_desc = "Импортировать все настройки боевого воскрешения."
L.battleres_settings_export_desc = "Экспортировать все настройки боевого воскрешения."
--L.imported_auras_positions = "Auras Position"
--L.imported_auras_settings = "Auras Settings"
--L.imported_auras_sounds = "Auras Custom Sounds"
--L.auras_custom_sounds = "Custom Sounds"
--L.auras_custom_sounds_import_desc = "Import the custom aura sounds. This replaces all of your current custom aura sounds."
--L.auras_custom_sounds_export_desc = "Export the custom aura sounds."
L.imported_combattimer_settings = "Настройки таймера боя"
L.combattimer_settings_import_desc = "Импортировать все настройки таймера боя."
L.combattimer_settings_export_desc = "Экспортировать все настройки таймера боя."
--L.imported_lfgtimer_settings = "LFG Timer Settings"
--L.lfgtimer_settings_import_desc = "Import all LFG Timer settings."
--L.lfgtimer_settings_export_desc = "Export all LFG Timer settings."
--L.confirm_export_disabled_plugin = "You have |cFF33FF99\"%s\"|r disabled.\n\nExporting it will force-disable this feature for anyone importing this string, |cffff8000even if they want to use it|r.\n\nAre you sure you want to do this?"
--L.confirm_import_disabled_plugin = "The settings you are about to import for |cFF33FF99\"%s\"|r have it disabled.\n\nImporting them will disable it for you as well.\n\nAre you sure you want to do this?"
L.export_bosses = "Экспорт Боссов"
L.export_bosses_info = "Настройки по выбранным Вами боссов из списка ниже будут экспортированы."
L.raids_section = "Рейды"
L.expansion_dungeons_section = "Подземелья дополнения"
L.seasonal_dungeons_section = "Сезонные подземелья"
L.confirm_import_addon_boss_settings = "Аддон |cFF436EEE\"%s\"|r хочет автоматически изменять Ваши настройки боссов BigWigs для всех боссов в следующих разделах:\n\n|cFFFFFF99%s|r\n\nЭто применится к следующему профилю:\n\n|cFF33FF99\"%s\"|r\n\nВы уверены, что хотите это сделать?"

-- InstanceSharing.lua
L.sharing_window_title = "Поделиться настройками босса"
L.sharing_flags = "Общие настройки"
L.sharing_flags_desc = "Импортировать настройки, которые управляют такими параметрами, как 'показывать полосу', 'проигрывать звук', 'показывать сообщение' и т.д.\nОни охватывают большинство флажков в настройках способностей."
L.sharing_export_flags_desc = "Экспортировать настройки, которые управляют такими параметрами, как 'показывать полосу', 'проигрывать звук', 'показывать сообщение' и т.д.\nОни охватывают большинство флажков в настройках способностей."
L.sharing_renames_desc = "Импортировать настроенные переименования."
L.sharing_export_renames_desc = "Экспортировать настроенные переименования."
L.sharing_sounds_desc = "Импортировать звуки, которые будут проигрываться для способностей."
L.sharing_export_sounds_desc = "Экспортировать звуки, которые будут проигрываться для способностей."
L.sharing_auras_desc = "Импортировать настроенные звуки аур."
--L.sharing_export_auras_desc = "Export the configured aura sounds."
L.sharing_colors_desc = "Импортировать настройки цветов для полос и сообщений."
L.sharing_export_colors_desc = "Экспортировать настройки цветов для полос и сообщений."
L.confirm_instance_import = "Выбранные настройки, которые вы собираетесь импортировать, перезапишут настройки в вашем текущем выбранном профиле:\n\n|cFF33FF99\"%s\"|r\n\nПодземелье/рейд:\n|cFFBB66FF\"%s\"|r\n\nВы уверены, что хотите это сделать?"
L.status_text_paste_import = "Вставьте корректную строку импорта"
L.exporting_instance = "Экспорт |cFFBB66FF%s|r" -- Exporting Molten Core
L.importing_instance = "Импорт |cFFBB66FF%s|r" -- Importing Molten Core
L.share = "Поделиться"

-- Statistics
L.statistics = "Статистика"
L.defeat = "Поражение"
L.defeat_desc = "Общее количество поражений от этого босса."
L.victory = "Победа"
L.victory_desc = "Общее количество побед этого босса."
L.fastest = "Самый быстрый"
L.fastest_desc = "Самая быстрая победа, и её дата (Год/Месяц/День)"
L.first = "Первый"
L.first_desc = "Когда первый раз была одержана победа против этого босса, формат:\n[Количество проигрышей до первой победы] - [Длительность боя] - [Год/Месяц/День победы]"

-- Difficulty levels for statistics display on bosses
L.unknown = "Неизвестно"
L.LFR = "LFR"
L.normal = "Обычный"
L.heroic = "Героический"
L.mythic = "Эпохальный"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|aLFR"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|aОбычный"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|aГероический"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|aЭпохальный"
L.timewalk = "Путешествие во времени"
L.solotier8 = "Соло Уровень 8"
L.solotier11 = "Соло Уровень 11"
L.story = "История"
L.mplus = "М+ %d"
L.SOD = "Сезон Открытий"
L.hardcore = "Хардкор"
L.level1 = "Уровень 1"
L.level2 = "Уровень 2"
L.level3 = "Уровень 3"
L.N10 = "Нормал 10"
L.N20 = "Нормал 20"
L.N25 = "Нормал 25"
L.H10 = "Героик 10"
L.H25 = "Героик 25"
L.titan = "Титан" -- Chinese-only "Titan Reforged" servers
L.mythic_flex = "Эпохальный (Гибкий)" -- Mythic (Flexible 15-25 player raids)
L.world = "Ворлд-босс" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "Инструменты"
L.toolsDesc = "BigWigs предоставляет различные инструменты или \"упрощающие жизнь\" функции для ускорения и упрощения процесса убийства боссов."

L.reloadUIWarning = "Изменение этой функции перезагрузит интерфейс и на мгновение покажет экран загрузки. Вы уверены?"
L.qualityOfLife = "Улучшения удобства"
L.notYetImplemented = "Функция еще не реализована" -- When a feature hasn't been implemented yet

-----------------------------------------------------------------------
-- AutoInvite.lua
--

L.autoInviteTitle = "Автоприглашение"
L.autoInviteDesc = "Автоматически приглашать игроков в вашу группу, когда они пишут вам в личку определённое ключевое слово из списка ниже."
L.yes = "Да"
L.no = "Нет"
L.addWords = "Добавить слова"
L.removeWords = "Удалить слова (нажмите для удаления)"
L.invalidWordWarning = "Слово должно быть маленькими буквами и не должно уже быть в списке."
L.groupIsFullConvertToRaid = "Группа заполнена. Преобразовать в рейд?"
L.whisperToPlayerMyGroupIsFull = "[BigWigs] Моя группа теперь заполнена."
L.keywordDetectedInvitingPlayer = "Обнаружено ключевое слово, приглашаю %s."

-----------------------------------------------------------------------
-- AutoRole.lua
--

L.autoRoleTitle = "Автовыбор роли"
L.autoRoleExplainer = "При вступлении в группу или изменении специализации, BigWigs будет автоматически менять вашу роль в группе (Танк, Лекарь, Боец).\n\n"

-----------------------------------------------------------------------
-- BattleRes.lua
--

L.battleResTitle = "Боевые воскрешения"
L.battleResDesc = "Иконка, которая показывает, сколько зарядов боевого воскрешения доступно и сколько времени осталось до получения следующего заряда."
L.battleResDesc2 = "\nВашу |cFF33FF99историю боевых воскрешений|r можно посмотреть в подсказке при наведении на иконку.\nПримечание: эта подсказка будет отображаться только вне боя.\n\n"
L.battleResHistory = "История боевых воскрешений:"
L.battleResDurationText = "Текст длительности"
L.battleResChargesText = "Текст зарядов"
L.battleResNoCharges = "Доступно 0 зарядов"
L.battleResHasCharges = "Доступен 1 или более зарядов"
L.battleResPlaySound = "Проигрывать звук при получении нового заряда"
L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t Текстура иконки (ID заклинания)"
L.iconTextureSpellIDError = "Введите корректный ID заклинания, чтобы использовать его как текстуру иконки."
L.battleResModeIcon = "Режим: иконка"
L.battleResModeText = "Режим: только текст"
L.battleResModeTextTooltip = "Показывает временный фон, чтобы помочь вам переместить функцию боевого воскрешения и увидеть область наведения мыши."

-----------------------------------------------------------------------
-- CombatTimer.lua
--

L.combatTimerTitle = "Таймер боя"
L.anyCombatTimer = "Любой таймер боя"
L.anyCombatTimerDesc = "Таймер, который показывает, как долго вы находитесь в бою, с подсказкой для просмотра истории боя."
L.anyCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tИстория боя"
L.bossCombatTimer = "Таймер боя с боссом"
L.bossCombatTimerDesc = "Таймер, который показывает, как долго вы находитесь в бою с боссом, с подсказкой для просмотра истории схваток с боссами."
L.bossCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tИстория боёв с боссами"
L.bossStagesTimer = "Таймер фаз босса"
L.bossStagesTimerDesc = "Таймер, который сбрасывается при каждой смене фазы схватки с боссом, с подсказкой для просмотра истории фаз босса. Активен только на боссах с несколькими фазами."
L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tИстория фаз босса"
L.stage = "Этап %s"

L.backgroundColor = "Цвет фона"
L.inactive = "Неактивно"
L.whenInactive = "Когда неактивно"
L.doNothing = "Ничего не делать"
L.hide = "Скрыть"
L.colorFade = "Цвет/затухание"
L.inProgress = "В процессе"
L.textFormat = "Формат текста"
L.tooltipHistoryMaxLines = "История: максимум строк"
L.tooltipHistoryMaxLinesDesc = "Выберите, сколько строк истории должна показывать подсказка."
L.tooltipHistoryResetConditions = "История: условия сброса"
L.tooltipHistoryResetConditionsDesc = "Выберите условия, при которых история подсказки должна сбрасываться."
L.enteringRaid = "Вход в рейд"
L.enteringDungeon = "Вход в подземелье"
L.startingMythicKeystone = "Запуск эпохального+ ключа"
L.historyTimeFormat = "История: формат времени"
L.twelveHour = "12-часовой"
L.twentyFourHour = "24-часовой"
L.hideTooltipInCombat = "Скрывать подсказку в бою"
L.customText = "Свой текст (должен содержать %s)"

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

L.keys = "Ключи"

L.keystoneTitle = "BigWigs: Эпохальные подземелья"
L.keystoneHeaderParty = "Группа"
L.keystoneRefreshParty = "Обновить ключи у группы"
L.keystoneHeaderGuild = "Гильдия"
L.keystoneRefreshGuild = "Обновить ключи у гильдии"
L.keystoneLevelTooltip = "Уровень ключа: |cFFFFFFFF%s|r"
L.keystoneMapTooltip = "Подземелье: |cFFFFFFFF%s|r"
L.keystoneRatingTooltip = "Эпохальный+ рейтинг: |cFFFFFFFF%d|r"
L.keystoneHiddenTooltip = "Игрок предпочёл скрыть эту информацию."
L.keystoneTabOnline = "Онлайн"
L.keystoneTabAlts = "Альты"
L.keystoneTabTeleports = "Телепорты"
L.keystoneHeaderMyCharacters = "Мои персонажи"
L.keystoneTeleportNotLearned = "Заклинание телепортации '|cFFFFFFFF%s|r' ещё |cFFFF4411не получено|r."
L.keystoneTeleportOnCooldown = "Заклинание телепортации '|cFFFFFFFF%s|r' находится |cFFFF4411на перезарядке|r ещё %d |4час:часы:часов; и %d |4минуту:минуты:минут;."
L.keystoneTeleportReady = "Заклинание телепортации '|cFFFFFFFF%s|r' |cFF33FF99доступно|r, нажмите для телепортации."
L.keystoneTeleportInCombat = "Вы не можете использовать телепорт пока находитесь в бою."
L.keystoneTabHistory = "История"
L.keystoneHeaderThisWeek = "Текущая неделя"
L.keystoneHeaderOlder = "Более старые"
L.keystoneScoreGainedTooltip = "Изменение рейтинга: |cFFFFFFFF+%d|r\nСчёт полученный за прохождение подземелья: |cFFFFFFFF%d|r"
L.keystoneCompletedTooltip = "Пройдено во время: |cFFFFFFFF%d мин %d сек|r\nЛимит времени: |cFFFFFFFF%d мин %d сек|r"
L.keystoneFailedTooltip = "Не пройдено во время: |cFFFFFFFF%d мин %d сек|r\nЛимит времени: |cFFFFFFFF%d мин %d сек|r"
L.keystoneExplainer = "Инструменты, которые помогут эпохальными+ подземельями."
L.keystoneAutoSlot = "Автоматически вставлять ключ"
L.keystoneAutoSlotDesc = "Автоматически вставляет эпохальный+ ключ в чашу силы при открытии её интерфейса."
L.keystoneAutoSlotMessage = "%s автоматически вставлен в слот чаши силы."
L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t Ключ автоматически вставлен"
L.keystoneModuleName = "Эпохальные+ подземелья"
L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
L.keystoneStartMessage = "%s +%d начался!" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
L.keystoneCountdownExplainer = "Когда вы начинаете эпохальное+ подземелье начнётся отсчёт. Выберите голос который будет озвучить этот отсчёт.\n\n"
L.keystoneCountdownBeginsDesc = "Выберите время за которое начать отсчёт после запуска эпохального+ подземелья."
L.keystoneCountdownBeginsSound = "Проигрывать звук при начале счётчика эпохального+ подземелья "
L.keystoneCountdownEndsSound = "Проигрывать звук при окончании счётчика эпохального+ подземелья"
L.keystoneViewerTitle = "Обозреватель эпохальных+ подземелий"
L.keystoneHideGuildTitle = "Скрывать мой ключ от согильдейцев"
L.keystoneHideGuildDesc = "|cffff4411Не рекомендуем.|r Данный функционал скроект ключи от согильдейцев, но согильдейцы в группе всё равно будут видеть ваш ключ."
L.keystoneHideGuildWarning = "Отключение возможности просмотра вашего ключа для ваших согильдейцев |cffff4411не рекомендуется|r.\n\nВы уверенны, что хотите сделать это?"
L.keystoneAutoShowEndOfRun = "Показать когда эпохальный+ подземелье завершено"
L.keystoneAutoShowEndOfRunDesc = "Автоматически отображать обозреватель эпохальных+ подземелий BigWigs, когда подземелье завершено.\n\n|cFF33FF99Этот функционал поможет найти ключ, который получили игроки в группе с вами.|r"
L.keystoneViewerExplainer = "Вы можете открыть обозреватель эпохальных+ подземелий используя команду |cFF33FF99/key|r или нажатием кнопки ниже.\n\n"
L.keystoneViewerOpen = "Открыть обозреватель эпохальных+ подземелий BigWigs"
L.keystoneViewerKeybindingExplainer = "\n\nВы можете назначить горячую кнопку для открытия окна с эпохальными+ подземельями:\n\n"
L.keystoneViewerKeybindingDesc = "Выберите кнопку для открытия окна эпохальных+ подземелий в BigWigs."
L.keystoneClickToWhisper = "Нажмите для отправки сообщения игроку"
L.keystoneClickToTeleportNow = "\nНажмите для телепортации сюда"
L.keystoneClickToTeleportCooldown = "\nНе возможно, заклинание ещё не доступно"
L.keystoneClickToTeleportNotLearned = "\nНе возможно, заклинание не изученно"
L.keystoneHistoryRuns = "%d всего"
L.keystoneHistoryRunsThisWeekTooltip = "Общее количество завершённых подземелий пройденных до этой недели: |cFFFFFFFF%d|r"
L.keystoneHistoryRunsOlderTooltip = "Общее количество завершённых подземелий пройденных до этой недели: |cFFFFFFFF%d|r"
L.keystoneHistoryScore = "+%d рейтинга"
L.keystoneHistoryScoreThisWeekTooltip = "Общее количество рейтинга полученное за эту неделю: |cFFFFFFFF+%d|r"
L.keystoneHistoryScoreOlderTooltip = "Общее количество рейтинга полученное до этой недели: |cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
L.keystoneTeleportTip = "Нажмите на название подземелья ниже, чтобы |cFF33FF99ТЕЛЕПОРТИРОВАТЬСЯ|r прямо ко входу."
L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|aЭто персонаж Remix режима." -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
L.keystoneSlashKeys = "Также зарегистрировать команду |cFF33FF99/keys|r"
L.keystoneSlashKeystone = "Также зарегистрировать команду |cFF33FF99/keystone|r"
L.unavailableWhilstInCombat = "Недоступно в бою"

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
L.keystoneShortName_TheRookery_Bar = "Гнездовье"
L.keystoneShortName_DarkflameCleft_Bar = "Расселина"
L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "Приорат"
L.keystoneShortName_CinderbrewMeadery_Bar = "Искроварня"
L.keystoneShortName_OperationFloodgate_Bar = "Шлюз"
L.keystoneShortName_TheaterOfPain_Bar = "Теарт боли"
L.keystoneShortName_TheMotherlode_Bar = "Жила"
L.keystoneShortName_OperationMechagonWorkshop_Bar = "Мастерская"
L.keystoneShortName_EcoDomeAldani_Bar = "Заповедник"
L.keystoneShortName_HallsOfAtonement_Bar = "Чертоги"
L.keystoneShortName_AraKaraCityOfEchoes_Bar = "Ара-Кара"
L.keystoneShortName_TazaveshSoleahsGambit_Bar = "Гамбит"
L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "Улицы"
L.keystoneShortName_TheDawnbreaker_Bar = "Рассвет"
L.keystoneShortName_BlackRookHold_Bar = "Чёрная Ладья"
L.keystoneShortName_CourtOfStars_Bar = "Квартал"
L.keystoneShortName_DarkheartThicket_Bar = "Чаща"
L.keystoneShortName_EyeOfAzshara_Bar = "Око"
L.keystoneShortName_HallsOfValor_Bar = "Чертоги"
L.keystoneShortName_MawOfSouls_Bar = "Утроба"
L.keystoneShortName_NeltharionsLair_Bar = "Логово"
L.keystoneShortName_TheArcway_Bar = "Катакомбы"
L.keystoneShortName_VaultOfTheWardens_Bar = "Казематы"
L.keystoneShortName_ReturnToKarazhanLower_Bar = "Ниж. Каражан"
L.keystoneShortName_ReturnToKarazhanUpper_Bar = "Верх. Каражан"
L.keystoneShortName_CathedralOfEternalNight_Bar = "Собор"
L.keystoneShortName_SeatOfTheTriumvirate_Bar = "Престол"
L.keystoneShortName_WindrunnerSpire_Bar = "Шпиль"
L.keystoneShortName_MagistersTerrace_Bar = "Терраса"
L.keystoneShortName_MaisaraCaverns_Bar = "Пещеры"
L.keystoneShortName_NexusPointXenas_Bar = "Зенас"
L.keystoneShortName_AlgetharAcademy_Bar = "Академия"
L.keystoneShortName_Skyreach_Bar = "Небесный Путь"
L.keystoneShortName_PitOfSaron_Bar = "Яма"
L.keystoneShortName_KingsRest_Bar = "Гробница"
L.keystoneShortName_TempleOfSethraliss_Bar = "Храм"
L.keystoneShortName_RubyLifePools_Bar = "Омуты"
L.keystoneShortName_TheBlindingVale_Bar = "Долина"
L.keystoneShortName_VoidscarArena_Bar = "Арена"
L.keystoneShortName_DenOfNalorakk_Bar = "Берлога"
L.keystoneShortName_MurderRow_Bar = "Закоулок"
L.keystoneShortName_AltarOfFangs_Bar = "Алтарь"

-- Instance Keys "Who has a key?"
L.instanceKeysTitle = "У кого есть ключ?"
L.instanceKeysDesc = "При входе в эпохальное подземелье отобразить список игроков, у которых есть подходящий ключ.\n\n"
L.instanceKeysTest8 = "|cFF00FF98Монах:|r +8"
L.instanceKeysTest10 = "|cFFFF7C0AДруид:|r +10"
L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d (%s)" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
L.instanceKeysShowAll = "Всегда показывать всех игроков"
L.instanceKeysShowAllDesc = "При включении данной опции будут отображаться ключи всех игроков, даже те, которые не относятся к тому подземелью, в котором вы находитесь."
L.instanceKeysOtherDungeonColor = "Цвет ключей от других подземелий"
L.instanceKeysOtherDungeonColorDesc = "Выберите цвет текста для игроков, ключи которых не подходят к текущему подземелью."
L.instanceKeysEndOfRunDesc = "По умолчанию список отображается при входе в подземелье. При включении данной опции список будет отображаться и при завершении эпохального+ подземелья."
L.instanceKeysHideTitle = "Скрывать заголовок"
L.instanceKeysHideTitleDesc = "Скрывать заголовок \"У кого есть ключ?\"."

-- Challenges UI Decoration
L.partyRatingHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tРейтинг группы"
L.dungeonScoreString = "|c%s%03d|r |cFFFFFFFF+%02d|r |cFF%s%02d:%02d|r |c%s(%s)|r"
L.dungeonScoreNoDataString = "|cFFFFFFFFНет данных|r |c%s(%s)|r"
L.dungeonTeleportHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tТелепортация"

-- Progress %
L.progressPercent = "Прогресс %"
L.progressPercentDesc = "Инструменты, которые помогают рассчитать, сколько прогресса эпохального+ подземелья вы получите за каждого убитого NPC."
L.progressPercentTooltip = "Показывать прогресс % в подсказках при наведении на вражеских NPC"
L.progressPercentTooltipText = {
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tПрогресс: %s%%",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tПрогресс: %s%% (%d)",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tПрогресс: %s%% (%d/%d)",
}
L.progressPercentNameplate = "Показывать прогресс % на полосах здоровья вражеских NPC"
L.progressCurrentPull = "Текущий пулл"
L.progressCurrentPullDesc = "Показывать общий прогресс, который вы получите за текущую группу NPC, с которой находитесь в бою.\n\nПОКА НЕ РАБОТАЕТ!"
L.settingsForCurrentTarget = "Настройки для текущей цели"
L.settingsForOtherTargets = "Настройки для всех остальных целей"

-----------------------------------------------------------------------
-- LFGTimer.lua
--

L.lfgTimerTitle = "LFG Таймер"
L.lfgTimerExplainer = "Когда приглашение в подземелье появляется BigWigs создаст таймер отображающий сколько времени осталось для принятия приглашения.\n\n"
--L.soundChannel = "Sound Channel"
L.masterVolume = "Общая громкость"
L.dialog = "Диалоги"

-----------------------------------------------------------------------
-- PLUGINS
-----------------------------------------------------------------------

L.general = "Общие"
L.advanced = "Расширенные"
L.comma = ", "
L.reset = "Сброс"
L.resetDesc = "Сбросить настройки выше к их стандартным значениям."
L.resetAll = "Сбросить все"
--L.resetAllDesc = "Reset all the settings related to '%s' including any anchor positioning."
L.startTest = "Начать тест"
L.stopTest = "Остановить тест"
L.always = "Всегда"
L.never = "Никогда"

L.positionX = "Позиция X"
L.positionY = "Позиция Y"
L.positionExact = "Точная позиция"
L.positionDesc = "Введите в поле или передвиньте якорь если вам нужно точное позиционирование."
L.copyCustomAnchorWidth = "Скопировать ширину пользовательского якоря"
L.copyCustomAnchorWidthDesc = "Заменить вашу настройку ширины шириной пользовательского якоря."
L.width = "Ширина"
L.height = "Высота"
L.size = "Размер"
L.sizeDesc = "Обычно размеры меняются перемещением якоря. Если Вам необходим точный размер, можете использовать слайдер или ввести значение в поле."
L.fontSizeDesc = "Отрегулируйте размер шрифта с помощью ползунка или введите значение вручную в поле, если оно выше 200."
L.disabled = "Отключить"
L.disableDesc = "Вы собираетесь отключить функцию '%s', делать это |cffff4411не рекомендуется|r.\n\nВы уверены, что хотите этого?"
L.keybinding = "Назначение клавиш"
L.dragToResize = "Тяните для изменения размера"
L.cannotMoveInCombat = "Нельзя перемещать это во время боя."

-- Anchor Points
L.UP = "Верх"
L.DOWN = "Низ"
L.TOP = "Сверху"
L.RIGHT = "Справа"
L.BOTTOM = "Снизу"
L.LEFT = "Слева"
L.TOPRIGHT = "Сверху справа"
L.TOPLEFT = "Сверху слева"
L.BOTTOMRIGHT = "Снизу справа"
L.BOTTOMLEFT = "Снизу слева"
L.CENTER = "По центру"
L.CENTER_HORIZONTAL = "Центрирование по горизонтали"
L.CENTER_VERTICAL = "Центрирование по вертикали"
L.customAnchorPoint = "Дополнительно: Пользовательские якоря"
L.sourcePoint = "Начальная точка"
L.destinationPoint = "Конечная точка"
L.drawStrata = "Слой отрисовки"
L.medium = "Средний"
L.low = "Низкий"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "Энергия"
L.altPowerDesc = "Монитор Энергии будет отображаться только для боссов, которые используют 'Дополнительную Энергию' к игрокам, что бывает крайне редко. Монитор измеряет количество 'Дополнительной Энергии', имеющейся у вас и вашей группы, и отображает его в виде списка. Чтобы перемещать монитор, используйте кнопку тестирования ниже."
L.toggleDisplayPrint = "Монитор будет показан в следующий раз. Чтобы отключить его полностью, уберите галочку в настройках битв."
L.disabledDisplayDesc = "Отключить монитор для всех модулей."
L.test = "Тест"
L.altPowerTestDesc = "Показать монитор 'Дополнительной Энергии', позволяя перемещать его, и симулировать изменение энергии как на сражении с боссом."
L.yourPowerBar = "Ваша полоса Энергии"
L.barColor = "Цвет полосы"
L.barTextColor = "Цвет текста полосы"
L.additionalWidth = "Дополнительная ширина"
L.additionalHeight = "Дополнительная высота"
L.additionalSizeDesc = "Увеличьте размер стандартного монитора с помощью ползунка или введите значение вручную в поле, если оно выше 100."
L.yourPowerTest = "Ваша энергия: %d" -- Your Power: 42
L.yourAltPower = "%s: %d" -- e.g. Your Corruption: 42
L.player = "Игрок %d" -- Player 7
L.disableAltPowerDesc = "Отключить глобально монитор Энергии, он не будет показываться ни для какого сражения."

-----------------------------------------------------------------------
-- AutoReply.lua
--

L.autoReply = "Автоответчик"
L.autoReplyDesc = "Автоматически отвечать на приватные сообщения в бою с боссом."
L.responseType = "Тип ответа"
L.autoReplyFinalReply = "Также отвечать при выходе из боя"
L.guildAndFriends = "Гильдия и Друзья"
L.everyoneElse = "Все остальные"

L.autoReplyBasic = "Сейчас я в бою с боссом."
L.autoReplyNormal = "Сейчас я в бою с '%s'."
L.autoReplyAdvanced = "Сейчас я в бою с '%s' (%s), %d/%d игроков живо."
L.autoReplyExtreme = "Сейчас я в бою с '%s' (%s), %d/%d игроков живо: %s"

L.autoReplyLeftCombatBasic = "Я больше не в бою с боссом."
L.autoReplyLeftCombatNormalWin = "Я победил '%s'."
L.autoReplyLeftCombatNormalWipe = "Я проиграл '%s'."
L.autoReplyLeftCombatAdvancedWin = "Я победил '%s' с %d/%d живыми игроками."
L.autoReplyLeftCombatAdvancedWipe = "Я проиграл '%s' на: %s"

-----------------------------------------------------------------------
-- Bars.lua
--

L.bars = "Полосы"
L.style = "Стиль"
L.bigWigsBarStyleName_Default = "По умолчанию"
L.bigWigsBarStyleName_Blizzard = "Blizzard"
L.testBarsBtn = "Создать тестовый индикатор оповещений"
L.testBarsBtn_desc = "Создаёт индикатор для теста ваших текущих настроек отображения оповещений BigWigs."

L.toggleAnchorsBtnShow = "Показать фиксаторы"
L.toggleAnchorsBtnHide = "Спрятать фиксаторы"
L.toggleAnchorsBtnHide_desc = "Спрятать все фиксаторы, заблокировав их элементы на месте."
L.toggleBarsAnchorsBtnShow_desc = "Показать все фиксаторы, позволяя двигать полосы."

L.emphasizeAt = "Увеличение на... (секунды)"
L.growingUpwards = "Рост вверх"
L.growingUpwardsDesc = "Переключение направления роста вверх или вниз от якоря."
L.texture = "Текстура"
L.emphasize = L.EMPHASIZE

L.enable = "Включить"
L.move = "Перемещение"
--L.moveDesc = "Moves bars that are close to expiring to the expiring bars anchor. If this option is off, expiring bars will simply change size and color."
--L.moveAt = "Move at... (seconds)"
--L.normalBars = "Normal Bars"
--L.expiringBars = "Expiring Bars"
--L.expiringBarsDesc = "When a normal bar is close to expiring, it automatically becomes an expiring bar. Expiring bars can move to a separate anchor and change size and color to draw your attention."
L.align = "Выравнивание"
L.alignText = "Выравнивание текста"
L.alignTime = "Выравнивание времени"
L.time = "Время"
L.timeDesc = "Показывать или скрывать остаток времени на полосах."
L.textDesc = "Показать или скрыть текст на полосах."
L.icon = "Иконка"
L.iconDesc = "Показывать или скрывать иконку полосы."
L.iconPosition = "Позиция Иконки"
L.iconPositionDesc = "Выберите, где на полосе будет находиться иконка."
L.iconTooltip = "Подсказка иконки"
L.iconTooltipDesc = "Показывать подсказку с информацией о способности босса при наведении на иконку."
--L.detachedIcon = "Detached Icon"
--L.iconOffset = "Icon Offset"
--L.iconWidthOffset = "Icon Width Offset"
--L.barHeightOffset = "Bar Height Offset"
L.font = "Шрифт"
L.restart = "Перезапуск"
--L.restartDesc = "Restarts expiring bars so they start from a full bar again."
L.fill = "Заполнение"
L.fillDesc = "Заполнение полос, вместо убывания."
L.spacing = "Промежуток"
L.spacingDesc = "Изменить промежуток между полосами."
L.visibleBarLimit = "Лимит отображаемых полос"
L.visibleBarLimitDesc = "Установить максимальное количество полос, отображаемых единовременно."
--L.backgroundEmptyOnly = "Empty Area Only"
--L.backgroundEmptyOnlyDesc = "Only show the background in the empty part of the bar, preventing it from showing through a transparent bar color."

L.localTimer = "Локальный"
L.timerFinished = "%s: Таймер [%s] завершен."
L.customBarStarted = "Таймер '%s' начат %s игроком %s."
L.sendCustomBar = "Отправка таймера '%s' пользователям BigWigs и DBM."

L.requiresLeadOrAssist = "Эта функция требует быть лидером рейда или помощником."
L.encounterRestricted = "Это функция не может быть использована во время битвы."
L.wrongCustomBarFormat = "Неверный формат. Правильно будет: /raidbar 20 текст"
L.wrongTime = "Неверно указанное время. <время> может быть числом в секундах, М:С парой, или Mm. Например, 5, 1:20 или 2m."

L.wrongBreakFormat = "Должно быть между 1 и 60 минутами. Например: /break 5"
L.sendBreak = "Отправка таймера перерыва пользователям BigWigs и DBM."
L.breakStarted = "Перерыв начат %s игроком %s."
L.breakStopped = "%s отменил перерыв."
L.breakBar = "Перерыв"
L.breakMinutes = "Перерыв закончится через %d |4минуту:минуты:минут;!"
L.breakSeconds = "Перерыв закончится через %d секунд!"
L.breakFinished = "Перерыв закончен!"

L.indicatorTitle = "Индикаторы заклинаний"
L.indicatorType_Deadly = "Смертельные"
L.indicatorType_Bleed = "Кровотечение"
L.indicatorType_Magic = "Магия"
L.indicatorType_Dispels = "Развеивание"
L.indicatorType_Tank = "Танк"
L.indicatorType_Healer = "Лекарь"
L.indicatorType_Damager = "Боец"

L.spellIndicatorsPosition = "Позиция индикаторов заклинаний"
L.spellIndicatorsPositionDesc = "Выберите, где на полосе должны располагаться индикаторы заклинаний."
L.spellIndicatorsOffset = "Смещение индикаторов заклинаний"
L.spellIndicatorSize = "Размер индикаторов заклинаний"
L.spellIndicatorSizeDropdown_Large1 = "Большой (1 индикатор)"
L.spellIndicatorSizeDropdown_Large2 = "Большой (2 индикатора)"
L.spellIndicatorSizeDropdown_Large3 = "Большой (3 индикатора)"
L.spellIndicatorSizeDropdown_Small4 = "Малый (4 индикатора)"
L.spellIndicatorSizeDropdown_Small2 = "Малый (2 индикатора)"

-----------------------------------------------------------------------
-- BossBlock.lua
--

L.bossBlock = "Фильтр событий"
L.bossBlockDesc = "Настройте вещи, которые вы хотите скрыть в течении боя с боссом.\n\n"
L.bossBlockAudioDesc = "Выбрать, какие звуки отключить во время боя с боссом.\n\n|cff808080Серым|r помечены те звуки, которые отключены в настройках WoW.\n\n"
L.movieBlocked = "Вы видели этот ролик, пропускаем его."
L.blockEmotes = "Скрыть эмоции посередине экрана"
L.blockEmotesDesc = "Некоторые боссы показывают текст для определенных способностей. Эти сообщения и слишком длинные и избыточные. Мы стараемся предоставлять более подходящие сообщения, которые не вмешиваются в ваш геймплей и не говорят вам что конкретно вы должны делать.\n\nОбратите внимание: Эмоции босса всегда будут доступны в чате, если вы захотите их прочитать."
L.blockMovies = "Скрыть повторяющиеся ролики"
L.blockMoviesDesc = "Ролики боссов будут проиграны лишь один раз (то есть вы сможете посмотреть каждый) и последующие воспроизведения будут заблокированы."
L.blockFollowerMission = "Скрыть уведомления заданий соратников"
L.blockFollowerMissionDesc = "Всплывающие сообщения соратников показывают в основном уведомление о выполнении задания.\n\nЭти уведомления могут скрыть важные части вашего интерфейса в течении боя с боссом, поэтому мы рекомендуем скрыть их."
L.blockGuildChallenge = "Скрыть уведомления о гильдейских испытаниях"
L.blockGuildChallengeDesc = "Гильдейские испытания в основном показывают информацию, когда группа людей в вашей гильдии завершает прохождение подземелья в героическом режиме или в режиме испытаний.\n\nЭти уведомления могут скрыть важные части вашего интерфейса в течении боя с боссом, поэтому мы рекомендуем скрыть их."
L.blockSpellErrors = "Скрыть сообщения о неудавшихся заклинаниях"
L.blockSpellErrorsDesc = "Сообщения, такие как \"Заклинание не готово\", которые отображаются наверху экрана, будут скрыты."
L.blockZoneChanges = "Скрывать уведомления о смене текущей зоны"
L.blockZoneChangesDesc = "Скрывает сообщение сверху по центру, когда вы меняете локацию, например '|cFF33FF99Штормград|r' или '|cFF33FF99Оргримар|r'."
L.audio = "Звук"
L.music = "Музыка"
L.ambience = "Фоновые звуки"
L.sfx = "Звуковые эффекты"
L.errorSpeech = "Сообщения об ошибках"
L.disableMusic = "Выключить музыку (рекомендуется)"
L.disableAmbience = "Выключить фоновые звуки (рекомендуется)"
L.disableSfx = "Выключить звуковые эффекты (не рекомендуется)"
L.disableErrorSpeech = "Заглушить звук сообщений об ошибках (рекомендуется)"
L.disableAudioDesc = "Во время боя с боссом '%s' будут выключены для того чтобы помочь вам сконцентрироваться на звуках предупреждений BigWigs. После выхода из боя звуки будут включены обратно."
L.blockTooltipQuests = "Заблокировать цели квестов в подсказке"
L.blockTooltipQuestsDesc = "Когда вам требуется убить босса для квеста, подсказка показывает обычно \"0/1 выполнено\", при наведении мышкой на босса. Эта опция скрывает список целей других игроков, чтобы подсказка не разрослась слишком высоко."
L.blockObjectiveTracker = "Скрыть панель отслеживания квестов"
L.blockObjectiveTrackerDesc = "Панель отслеживания квестов будет скрыта во время боя с боссом чтобы освободить место на экране.\n\nЭтого НЕ случится если вы находитесь в эпохальном+ подземелье или отслеживаете достижение."

L.blockTalkingHead = "Скрыть окно диалога 'Говорящая голова'"
L.blockTalkingHeadDesc = "'Говорящая голова' это всплывающее окно с диалогом NPC, в котором есть голова и текст, расположенное в нижней центральной части экрана и которое |cffff4411иногда|r отображается во время разговора NPC.\n\nВы можете выбрать тип подземелья, в котором оно будет заблокировано.\n\n|cFF33FF99Обратите внимание:|r\n 1) Эта функция позволит голосу NPC воспроизводиться, чтобы вы могли его слышать.\n 2) В целях безопасности будут заблокированы только определенные говорящие головы. Ничего особенного или уникального, например одноразового квеста, не будет заблокировано."
L.blockTalkingHeadDungeons = "Обычные и Героические подземелья"
L.blockTalkingHeadMythics = "Эпохальные подземелья и ключи"
L.blockTalkingHeadRaids = "Рейды"
L.blockTalkingHeadTimewalking = "Путешествия во времени (подземелья и рейды)"
L.blockTalkingHeadScenarios = "Сценарии"
L.blockTalkingHeadDelves = "Вылазки"

L.redirectPopups = "Перенапрявлять выскакивающие уведомления в BigWigs"
L.redirectPopupsDesc = "Выскакивающие уведомления посреди экрана по типу '|cFF33FF99ячейки великого хранилища доступны|r' будут теперь показываться в виде сообщений BigWigs. Эти уведомления бывают слишком большими, длиться слишком долго и могут блокировать возможность клика сквозь них."
L.redirectPopupsColor = "Цвет перенаправленного уведомления"
L.blockDungeonPopups = "Скрывать уведомления о входе в подземелья"
L.blockDungeonPopupsDesc = "Уведомления о входе в подземелья иногда бывают очень длинными. Включив эту настройку, они будут полностью скрыты."
L.itemLevel = "Уровень предмета: %d"
L.newRespawnPoint = "Новая точка воскрешения"
L.playerLevel = "%d-го уровня"

L.userNotifySfx = "Звуковые эффекты были отключён BossBlock-ом, включаю обратно..."
L.userNotifyMusic = "Музыка была отключена BossBlock-ом, включаю обратно..."
L.userNotifyAmbience = "Звуки мира были отключены BossBlock-ом, включаю обратно..."
L.userNotifyErrorSpeech = "Звук ошибок был отключён BossBlock-ом, включаю обратно..."

L.subzone_grand_bazaar = "Большой базар" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "Порт Зандалара" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "Восточный трансепт" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "Цвета"

L.text = "Текст"
L.textShadow = "Тень текста"
L.expiring_normal = "Обычные"
--L.expiring = "Expiring"
L.emphasized = "Увеличенные"

L.resetColorsDesc = "Сброс цветов на стандартные значения."
L.resetAllColorsDesc = "Если вы настроили цвета для каких-либо событий боя с боссом, эта кнопка сбросит ВСЕ такие настройки."

L.red = "Красный"
L.redDesc = "Общие оповещения боя."
L.blue = "Синий"
L.blueDesc = "Оповещение событий, касающихся непосредственно Вас, например, наложение дебаффа."
L.orange = "Оранжевый"
L.yellow = "Желтый"
L.green = "Зеленый"
L.greenDesc = "Оповещение хороших событий, например, снятие дебаффа с Вас."
L.cyan = "Циановый"
L.cyanDesc = "Оповещение о изменении статуса боя, например, переход на следующую фазу."
L.purple = "Фиолетовый"
L.purpleDesc = "Оповещение о способностях только для танков, например, стаки дебаффа на танке."

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "Текст отсчета"
L.textCountdownDesc = "Показывать цифры во время отсчета"
L.countdownColor = "Цвет отсчета"
L.countdownVoice = "Голос отсчета"
L.countdownTest = "Тестировать отсчет"
L.countdownAt = "Отсчет с... (секунд)"
L.countdownAt_desc = "Выберите, сколько времени должно оставаться до способности босса (в секундах), когда начнется обратный отсчет."
L.countdown = "Отсчет"
L.countdownDesc = "Функция обратного отсчета включает голосовой и текстовый обратный отсчет. По умолчанию он обычно выключен, но вы можете включить его для любой способности босса при просмотре настроек боя с конкретным боссом."
L.countdownAudioHeader = "Голосовой звук отсчета"
L.countdownTextHeader = "Отображаемый текст отсчета"
L.resetCountdownDesc = "Сбрасывает все указанные выше настройки обратного отсчета на значения по умолчанию."
L.resetAllCountdownDesc = "Если вы выбрали свои голоса обратного отсчета для какого-либо боя с боссом, эта кнопка сбросит ВСЕ их, а также сбросит все указанные выше настройки обратного отсчета на значения по умолчанию."

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "ИнфоБлок"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "Пути вывода сообщений. Отображение поддерживает иконки, цвета и позволяет вывести до 4х сообщений на экран. Новые сообщения будут расти в размерах, и вновь сокращаться, чтобы уведомить игрока."
L.emphasizedSinkDescription = "Пути вывода увеличенных сообщений. Отображение поддерживает текст и цвета, и позволяет вывести одно сообщение за один раз."
L.toggleMessagesAnchorsBtnShow_desc = "Показать все фиксаторы, позволяя двигать позиции сообщений."

L.testMessagesBtn = "Создать текстовое сообщение"
L.testMessagesBtn_desc = "Создаёт текстовое сообщение для тестирования текущих настроек."

L.bwEmphasized = "BigWigs Увеличение"
L.messages = "Сообщения"
L.emphasizedMessages = "Увеличенные сообщения"
L.emphasizedDesc = "Смысл увеличенного сообщения - привлечь ваше внимание огромным сообщением в центре экрана. Оно редко включено по умолчанию, но вы можете включить его для любой способности в настройках боя с конкретным боссом."
L.uppercase = "БОЛЬШИМИ БУКВАМИ"
L.uppercaseDesc = "Все увеличенные сообщения будут отображаться ЗАГЛАВНЫМИ буквами."

L.useIcons = "Использовать иконки"
L.useIconsDesc = "Показывать иконку возле сообщения."
L.classColors = "Окраска по классу"
L.classColorsDesc = "Сообщения иногда содержат имена игроков. При включении опции эти имена будут окрашены в цвета классов."
L.chatFrameMessages = "Сообщения в чат"
L.chatFrameMessagesDesc = "Выводить все сообщения BigWigs в стандартное окно чата в дополнение к настройкам отображения."
L.chatFrameChoice = "Выбрать окно чата"
L.chatFrame = "Окно чата %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "Размер шрифта"
L.none = "Нет"
L.thin = "Тонкий"
L.thick = "Толстый"
L.outline = "Контур"
L.monochrome = "Монохромный"
L.monochromeDesc = "Включение монохромного флага, убирается любое сглаживание краев шрифта."
L.fontColor = "Цвет шрифта"
L.slugRendering = "Отрисовка Slug"
L.slugRenderingDesc = "Шрифты отрисовываются с помощью библиотеки Slug. Иногда это делает шрифты более чёткими при большом размере, но может изменить размер контура. |cFF33FF99Подробнее на sluglibrary.com.|r"

L.displayTime = "Время отображения"
L.displayTimeDesc = "Сколько секунд будет показываться сообщение"
L.fadeTime = "Время затухания"
L.fadeTimeDesc = "Сколько секунд будет затухать сообщение"

L.messagesOptInHeaderOff = "Режим ручного включения сообщений модулей боссов: включение этой опции отключит сообщения во ВСЕХ ваших модулях боссов.\n\nВам нужно будет пройтись по каждому модулю и вручную включить нужные сообщения.\n\n"
L.messagesOptInHeaderOn = "Режим ручного включения сообщений модулей боссов |cFF33FF99АКТИВЕН|r. Чтобы видеть сообщения модулей боссов, откройте настройки конкретной способности босса и включите опцию '|cFF33FF99Сообщения|r'.\n\n"
L.messagesOptInTitle = "Режим ручного включения сообщений модулей боссов"
L.messagesOptInWarning = "|cffff4411ВНИМАНИЕ!|r\n\nВключение режима ручного включения отключит сообщения во ВСЕХ ваших модулях боссов. Вам нужно будет пройтись по каждому модулю и вручную включить нужные сообщения.\n\nИнтерфейс сейчас будет перезагружен, вы уверены?"

-----------------------------------------------------------------------
-- Auras.lua
--

L.auras = "Ауры" -- Buffs/Debuffs
L.aurasDesc = "BigWigs может помочь Вам отслеживать дебаффы босса, если они будут наложены на Вас, отображая их как иконки.\n|cFF33FF99Это может помочь Вам с отображением важных дебаффов отдельно от обычных.|r\n\n"
--L.onlyActiveDuringBosses = "Only active during bosses"
--L.onlyActiveDuringBossesDesc = "Enabling this option means you will only ever see debuffs during a boss encounter, and not during trash fights."
--L.onlyActiveInRaids = "Only active in raids"
--L.onlyActiveInRaidsDesc = "Enabling this option means you will only ever see debuffs in raids, and not in dungeons or other zones."

L.createTestAura = "Создать тестовую ауру"
L.showDispelType = "Показывать индикатор типа рассеивания"
L.showDispelTypeDesc = "Показывать иконку на ауре, если её можно рассеить."
L.dispelType = "Индикатор типа рассеивания"
L.iconSize = "Размер иконки"
L.iconSpacing = "Отступ между иконками"
L.showCooldown = "Показывать спираль восстановления"
L.showCooldownText = "Показывать текст восстановления"
L.cooldownDecimalsThreshold = "Порог десятичных чисел"
L.cooldownDecimalsThresholdDesc = "Порог в секундах, при котором начнут отображаться десятичные числа."
L.cooldownTextScale = "Масштаб текста восстановления"
L.growthDirection = "Направление роста иконок"
L.aurasOnYou = "Ауры на вас"
L.aurasOnYouDesc = "Настройте иконки для аур, которые применяются к вам.\n\n"
L.aurasOnAnother = "Ауры на другом игроке"
L.aurasOnAnotherDesc = "Выберите конкретного игрока и настройте иконки для аур, которые применяются к нему.\n\n"
L.chooseAPlayer = "Выберите игрока"
L.theOtherTank = "Автоматически найти танка"
L.theOtherTankDesc = "Показывать дебаффы босса, наложенные на первого танка в вашей группе, исключая Вас самих. (Current: %s)"
L.onlyWhenYouAreTank = "Показывать только если вы тоже танк"
L.playerInYourGroup = "Игрок в вашей группе"
L.tankIndicator = "Индикатор танка"
L.maxIcons = "Максимум иконок"
L.maxIconsDesc = "Максимальное количество отображаемых иконок."
L.aurasHelpTip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBigWigs: Теперь Вы можете видеть наложенные на Вас дебаффы босса в виде иконок, а также дебаффы босса на другом игроке, например на танке."

L.aurasTestAnchorText = "Ауры\nИгрока"
L.aurasTestTankAnchorText = "Ауры\nТанка"

L.auraSounds = "Звуки ауры"
L.addAuraSpell = "Добавить способность"
L.addAuraSpellDesc = "Теперь Вы можете добавить способности по их названию, но рекомендуется использовать ID способности из логов."
L.invalidSpell = "Неподходящая способность"
L.bossDebuffsOnYou = "Дебаффы босса на Вас"
L.bossDebuffsOnTank = "Дебаффы босса на Танке"
L.showCountText = "Показывать стаки"
L.cooldownText = "Длительность перезарядки"
L.countText = "Накладывание"
--L.target = "Target"
L.myself = "На себя"
L.trigger = "Условие воспроизведения"
L.remove = "Исключить"
--L.throttle = "Throttle"
--L.throttleDesc = "How regularly this sound is allowed to play (in seconds) between each time the aura is triggered. If set to 0, the sound will play every time the aura triggers."
--L.auraSoundTankDesc = "Detects auras on the first player in your group with the \"tank\" role that isn't you. (Текущий: %s)"
--L.onlyPlayWhenYouAreTank = "Only play when you are also a tank"
--L.onlyPlayWhenYouAreTankDesc = "Enabling this option means the sound will only play if both you and the target have the \"tank\" role."
--L.boss = "Boss"
--L.auraSoundBossDesc = "Detects auras on any unit shown on your boss frames during an encounter."
--L.enemy = "Enemy"
--L.auraSoundEnemyDesc = "Detects auras on visible nameplates (enemy nameplates must be enabled). Cannot distinguish between friendly and hostile nameplates."
--L.confirmRemoveAuraSound = "Are you sure you want to remove the aura sound for |cfffed000%s|r (%d)?"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "Полосы здоровья"
L.testNameplateIconBtn = "Показать тестовую иконку"
L.testNameplateIconBtn_desc = "Создаёт тестовую иконку с текущими настройками для проверки на полосе здоровья цели."
L.testNameplateTextBtn = "Показать тестовый текст"
L.testNameplateTextBtn_desc = "Создаёт тест текста для текущих настроек на полосе здоровья цели."
L.stopTestNameplateBtn = "Остановить тесты"
L.stopTestNameplateBtn_desc = "Останавливает тесты иконки и текста на полосах здоровья."
L.noNameplateTestTarget = "Необходимо взять в цель враждебную цель, которую можно атаковать, ради работы теста."
L.anchoring = "Якоря"
L.growStartPosition = "Позиция начала роста"
L.growStartPositionDesc = "Стартовая позиция для первой иконки."
L.growDirection = "Направление роста"
L.growDirectionDesc = "Направление, в котором иконку будут расти со стартовой позиции."
L.iconSpacingDesc = "Изменить свободное пространство между иконками."
L.nameplateIconSettings = "Настройки иконик"
L.keepAspectRatio = "Сохранять соотношение сторон"
L.keepAspectRatioDesc = "Сохранять соотношение сторон иконки 1:1 вместо растягивания по панели."
L.iconColor = "Цвет иконки"
L.iconColorDesc = "Меняет цвет текстуры иконки."
L.desaturate = "Обесцветить"
L.desaturateDesc = "Обесцвечивает текстурку иконки."
L.zoom = "Приближение"
L.zoomDesc = "Приблизить текстурку иконки."
L.showBorder = "Показать границу"
L.showBorderDesc = "Показывает границу вокруг иконки."
L.border = "Граница"
L.borderColor = "Цвет границы"
L.borderSize = "Размер границы"
L.borderOffset = "Смещение границы"
L.borderName = "Название границы"
L.borderDispelColor = "Цвет границы от типа рассеивания"
L.showNumbers = "Показывать цифры"
L.showNumbersDesc = "Показывает цифры на иконке."
L.cooldown = "Кулдаун"
L.cooldownEmphasizeHeader = "По умолчанию выделение отключено (0 секунд). Установка значения 1 секунда или выше включит выделение. Это позволит задать другой цвет и размер шрифта для этих чисел."
L.showCooldownSwipe = "Показывать анимацию"
L.showCooldownSwipeDesc = "Показывать свайп анимацию активной иконки."
L.showCooldownEdge = "Показывать кромку"
L.showCooldownEdgeDesc = "Показывать кромку на активном кулдауне."
L.inverse = "Инверсия"
L.inverseSwipeDesc = "Инвертировать анимацию кулдауна."
L.glow = "Свечение"
L.enableExpireGlow = "Активировать свечение окончания"
L.enableExpireGlowDesc = "Показывать свечение вокруг иконки при завершении кулдауна."
L.glowColor = "Цвет Cвечения"
L.glowType = "Тип Cвечения"
L.glowTypeDesc = "Меняет тип свечения вокруг иконки."
L.nameplateTextSettings = "Настройки текста"
L.fixate_test = "Тест фиксации" -- Text that displays to test on the frame
L.glowAt = "Начало свечения (секунды)"
L.glowAt_desc = "Выбрать, на скольки секундах оставшегося кулдауна начинается свечение."
L.offsetX = "Смещение X"
L.offsetY = "Смещение Y"
L.headerIconSizeTarget = "Размер иконки текущей цели"
L.headerIconSizeOthers = "Размер иконки всех других целей"
L.headerIconPositionTarget = "Позиция иконки текущей цели"
L.headerIconPositionOthers = "Позиция иконки всех других целей"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "Пиксельное свечение"
L.autocastGlow = "Свечение автоприменения"
L.buttonGlow = "Свечение кнопки"
L.procGlow = "Проковое свечение"
L.speed = "Скорость"
L.animation_speed_desc = "Скорость анимации свечения."
L.lines = "Линии"
L.lines_glow_desc = "Количество линий в анимации свечения."
L.intensity = "Интенсивность"
L.intensity_glow_desc = "Интенсивность эффекта свечения, выше значения - больше искр."
L.length = "Длина"
L.length_glow_desc = "Длина линий в анимации свечения."
L.thickness = "Толщина"
L.thickness_glow_desc = "Толщина полосок в анимации свечения."
L.scale = "Масштаб"
L.scale_glow_desc = "Масштаб искр в анимации."
L.startAnimation = "Начать анимацию"
L.startAnimation_glow_desc = "Это свечение имеет анимацию начала, эта настройка активирует/деактивирует эту анимацию."

L.nameplateOptInHeaderOff = "\n\n\n\nРежим ручного включения полос здоровья модулей боссов: включение этой опции отключит полосы здоровья во ВСЕХ ваших модулях боссов.\n\nВам нужно будет пройтись по каждому модулю и вручную включить нужные полосы здоровья.\n\n"
L.nameplateOptInHeaderOn = "\n\n\n\nРежим ручного включения полос здоровья модулей боссов |cFF33FF99АКТИВЕН|r. Чтобы видеть полосы здоровья модулей боссов, откройте настройки конкретной способности босса и включите опцию '|cFF33FF99Полосы здоровья|r'.\n\n"
L.nameplateOptInTitle = "Режим ручного включения полос здоровья модулей боссов"
L.nameplateOptInWarning = "|cffff4411ВНИМАНИЕ!|r\n\nВключение режима ручного включения отключит полосы здоровья во ВСЕХ ваших модулях боссов. Вам нужно будет пройтись по каждому модулю и вручную включить нужные полосы здоровья.\n\nИнтерфейс сейчас будет перезагружен, вы уверены?"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "Пользовательский радар"
L.proximityTitle = "%d м / %d |4игрок:игрока:игроков;"
L.proximity_name = "Радар близости"
L.soundDelay = "Задержка звука"
L.soundDelayDesc = "Определяет как долго BigWigs должен подождать между повторением заданного звука, когда кто-то слишком близко к вам."

L.close = "Закрыть"
L.closeProximityDesc = "Закрывает окно радара близости.\n\nЧтобы полностью его отключить для любого боя, вам нужно зайти в опции соответствующего босса и там отключить опцию 'Близость'."
L.lock = "Фиксировать"
L.lockDesc = "Фиксирование рамки, предотвращает перемещение и изменение размера."
L.title = "Название"
L.titleDesc = "Показать или скрыть название."
L.background = "Фон"
L.backgroundDesc = "Показать или скрыть фон."
L.toggleSound = "Переключение звука"
L.toggleSoundDesc = "Включить/выключить звуковое оповещение окна близости, когда вы находитесь слишком близко к другому игроку."
L.soundButton = "Кнопка звука"
L.soundButtonDesc = "Показать или скрыть кнопку звука."
L.closeButton = "Кнопка закрытия"
L.closeButtonDesc = "Показать или скрыть кнопку закрытия."
L.showHide = "Показ/скрыть"
L.abilityName = "Название способности"
L.abilityNameDesc = "Показывает или скрывает название способности в верхней части окна."
L.tooltip = "Подсказка"
L.tooltipDesc = "Показывает или скрывает подсказку заклинания в окне близости, если эта способность связана боссом."

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "Тип обратного отсчета"
L.combatLog = "Автоматическая запись лога боя"
L.combatLogDesc = "Лог боя будет автоматически запускаться когда таймер атаки будет запущен и останавливаться по окончании боя с боссом."

L.pull = "Атака"
L.engageSoundTitle = "Воспроизвести звук, когда начинается бой с боссом"
L.pullStartedSoundTitle = "Воспроизвести звук, когда запускается таймер атаки"
L.pullStartedMessageTitle = "Показывать сообщение при запуске таймера пулла"
L.pullFinishedSoundTitle = "Воспроизвести звук, когда завершается таймер атаки"
L.pullStartedBy = "Пулл таймер начат: %s."
L.pullStopped = "%s отменил таймер атаки."
L.pullStoppedCombat = "Таймер атаки  отменен, поскольку Вы вступили в бой."
L.pullIn = "Атакуем через %d сек"
L.sendPull = "Отправляю пулл таймер группе."
L.wrongPullFormat = "Неправильная команда. Пример правильного формата: /pull 5"
L.countdownBegins = "Начать отсчет"
L.countdownBegins_desc = "Выберите, сколько времени должно оставаться до пулла (в секундах), когда начнется обратный отсчет."
L.pullExplainer = "\n|cFF33FF99/pull|r начнёт обычный таймер отсчёта атаки.\n|cFF33FF99/pull 7|r начнёт таймер отсчёта на 7 секунд, вы можете выбрать любое число для отсчёта.\nТак-же вы можете назначить клавишу для запуска таймера отсчёта атаки.\n\n"
L.pullKeybindingDesc = "Выберите кнопку для начала таймера отсчёта."

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "Метки"
L.raidIconsDescription = "Некоторые битвы могут включать способности типа 'бомба', накладываемые на определенных игроков или способности преследования. Здесь вы можете настроить рейдовые метки, используемые для обозначения таких игроков.\n\nЕсли в битве имеется только одна такая способность, будет использована первая метка. Одна метка никогда не будет использована для разных способностей, в следующий раз будет использована та же иконка.\n\n|cffff4411Помните, если игрок был отмечен вручную, BigWigs не будет менять его метку.|r"
L.primary = "Основная"
L.primaryDesc = "Первая метка рейда, которая будет использоваться скриптом события."
L.secondary = "Второстепенная"
L.secondaryDesc = "Вторая метка рейда, которая будет использоваться скриптом события."

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "Звуки"
L.soundsDesc = "BigWigs использует звуковой канал 'Общая громкость' для воспроизведения всех своих звуков.Для настройки громкости звуков из аддона, откройте настроки WoW и измените значение ползунка 'Общая громкость' до желаемого уровня.\n\nТут вы можете настроить различные звуковые сообщения аддона для конкретных случаев, или отключить их, выбрав значение 'None'. Что бы изменить звук для конкретной способности босса, необходимо настроить это в окне способностей босса.\n\n"
L.oldSounds = "Старые звуки"

L.Alarm = "Тревога"
L.Info = "Информация"
L.Alert = "Оповещение"
L.Long = "Долгий"
L.Warning = "Предупреждение"
L.onyou = "Заклинание, бафф или дебафф на тебе"
L.underyou = "Тебе нужно выйти из заклинания под ногами"
L.privateaura = "Когда на вас 'Приватная Аура'"

L.customSoundDesc = "Воспроизводить пользовательский звук, вместо используемого в модуле."
L.resetSoundDesc = "Сбрасывает указанные выше звуки к значениям по умолчанию."
L.resetAllCustomSound = "Если вы используете свои звуки для какой-либо битвы, это кнопка спросит ВСЕ такие звуки на стандартные."
L.soundResetPrint = "Модуль '|cFF436EEE%s|r' использует пользовательский звук '|cFF436EEE%s|r', которого больше не существует. Сбрасываем на значение по умолчанию."

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "Статистика боссов"
L.bossStatsDescription = "Запись различных статистик связанных с боссами, такие как количество побед, поражений; дату первого убийства и информацию о самой быстрой победе. Эта статистика видна для каждого босса в окне настроек, либо спрятана, если нет записей."
L.createTimeBar = "Отображать полосу 'Лучшее время'"
L.bestTimeBar = "Лучшее время"
L.healthPrint = "Здоровье: %s."
L.healthFormat = "%s (%.1f%%)"
L.chatMessages = "Сообщения в чат"
L.newFastestVictoryOption = "Новая самая быстрая победа"
L.victoryOption = "Вы победили"
L.defeatOption = "Вы проиграли"
L.bossHealthOption = "Здоровье босса"
L.bossVictoryPrint = "Вы победили '%s' спустя %s." -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "Вы проиграли '%s' спустя %s." -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "Новая самая быстрая победа: (-%s)" -- New fastest victory: (-COMBAT_DURATION)

-----------------------------------------------------------------------
-- Timeline.lua
--

L.timeline = "Временная шкала"
L.blizzTimelineSettings = "Настройки временной шкалы Blizzard"
L.blizzTimelineSettingsNote = "|cffff4411Эти параметры управляют только настройками Blizzard и добавлены сюда для удобства.|r"
L.enableBlizzTimeline = "Включить временную шкалу Blizzard"
L.enableBlizzTimelineDesc = "Показывать все таймеры схватки с боссом на временной шкале Blizzard."
L.show_bars = "Показывать полосы из"
L.bigwigsEnhancedTimers = "Улучшенные таймеры BigWigs отображаются как полосы BigWigs |cFF33FF99(рекомендуется)|r"
L.blizzBasicAsBars = "Базовые таймеры Blizzard отображаются как полосы BigWigs"
L.blizzBasicAsBlizzTimeline = "Базовые таймеры Blizzard отображаются на временной шкале Blizzard"
L.developerMode = "Режим разработчика"
L.enhancedModeWarning = "|cffff4411ВНИМАНИЕ!|r\n\nОтключение улучшенного режима отключит многие возможности BigWigs, включая:\n\nцвета полос, переименования заклинаний, счётчики, пользовательские звуки/голос, обратные отсчёты, включение/отключение полос, дополнительные сообщения и т.д."
L.blizzTimelineEnhancedWarning = "|cffff4411ВНИМАНИЕ!|r\n\nВременная шкала Blizzard не поддерживает улучшенные возможности BigWigs. Вы НЕ получите переименованные заклинания и будете видеть неточные таймеры.\n\nВы уверены, что хотите включить её?"

-----------------------------------------------------------------------
-- Victory.lua
--

L.Victory = "Победа"
L.victoryHeader = "Настройки действий, которые должны быть выполнены после победы над боссом."
L.victorySound = "Проигрывать звук победы над боссом"
L.victoryMessages = "Показывать сообщения о победе над боссом"
L.victoryMessageBigWigs = "Показывать сообщение BigWigs"
L.victoryMessageBigWigsDesc = "Сообщение BigWigs - это простая надпись \"босс был побежден\"."
L.victoryMessageBlizzard = "Показывать сообщение Blizzard"
L.victoryMessageBlizzardDesc = "Сообщение Blizzard - это очень большая анимация \"босс был побежден\" в центре вашего экрана."
L.defeated = "%s терпит поражение"

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "Вайп"
L.wipeSoundTitle = "Проигрывать звук после вайпа"
L.respawn = "Появление босса"
L.showRespawnBar = "Показывать таймер появления"
L.showRespawnBarDesc = "Показывать таймер, который отсчитывает время до появления босса после вайпа."
