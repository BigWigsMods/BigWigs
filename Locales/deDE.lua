local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "deDE")
if not L then return end

L.tempRenameFeat = "Du kannst alle Bossfähigkeiten nun |cFF436EEEUmbenennen|r in den erweiterten Einstellungen (>>) in der Umbenennen Registerkarte."

-- API.lua
L.showAddonBar = "Das Addon '|cFF436EEE%s|r' hat die Leiste '%s' erstellt."
L.requestAddonProfile = "Das Addon '|cFF436EEE%s|r' hat soeben eine Kopie des Exportstrings für das Profil |cFF33FF99'%s'|r erstellt."
L.shortMinutesAndSeconds = "%d Min %d Sek" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d Sek" -- 28 Seconds
L.shortSubTenSeconds = "%.1f Sek" -- 3.2 Seconds
L.accept = "Annehmen"
L.cancel = "Abbrechen"
L.confirm_profile_swap = "Das Addon |cFF436EEE\"%s\"|r möchte das BigWigs Profil automatisch wechseln zu:\n\n|cFF33FF99\"%s\"|r\n\nBist Du sicher, dass dies geschehen soll?"

-- Core.lua
L.berserk = "Berserker"
L.berserk_desc = "Warnt, wenn der Boss zum Berserker wird."
L.altpower = "Anzeige alternativer Energien"
L.altpower_desc = "Zeigt ein Fenster mit alternativen Energien der einzelnen Gruppenmitglieder."
L.infobox = "Informationsbox"
L.infobox_desc = "Zeigt eine Box mit Informationen zur Bossbegegnung an"
L.stages = "Phasen"
L.stages_desc = "Funktionen für bestimmte Phasen von Bossbegegnungen wie Warnungen zum Phasenwechsel, Leisten für die Phasendauer, etc. aktivieren."
L.warmup = "Bosskampf beginnt"
L.warmup_desc = "Verbleibende Zeit bis zum Start der Bossbegegnung."
L.proximity = "Näherungsanzeige"
L.proximity_desc = "Zeigt, falls für diese Begegnung relevant, das Näherungsfenster an. Es listet alle Spieler auf, die Dir zu nahe stehen."
L.adds = "Adds"
L.adds_desc = "Aktiviert Funktionen für die verschiedenen Adds, die während der Bossbegegnung erscheinen."
L.health = "Gesundheit"
L.health_desc = "Aktiviert Funktionen für die Anzeige verschiedener Gesundheits-Informationen während der Bossbegegnung."
L.energy = "Energie"
L.energy_desc = "Aktiviert Funktionen für die Anzeige von Informationen über die verschiedenen Energielevel während der Bossbegegnung."
L.flight = "Flugdauer"
L.flight_desc = "Die Dauer eines Fluges anzeigen."

L.already_registered = "|cffff0000WARNUNG:|r |cff00ff00%s|r (|cffffff00%s|r) existiert bereits als Modul in BigWigs, aber irgend etwas versucht es erneut anzumelden. Dies bedeutet normalerweise, dass Du zwei Kopien des Moduls aufgrund eines Fehlers beim Aktualisieren in Deinem Addon-Ordner hast. Es wird empfohlen, jegliche BigWigs-Ordner zu löschen und dann von Grund auf neu zu installieren."

-- Loader / Options.lua
L.okay = "OK"
L.officialRelease = "Bei dir läuft ein offizieller Release von BigWigs %s (%s)."
L.alphaRelease = "Bei dir läuft ein ALPHA RELEASE von BigWigs %s (%s)."
L.sourceCheckout = "Bei dir läuft ein Source Code Checkout von BigWigs %s direkt aus dem Repository."
L.littlewigsOfficialRelease = "Bei dir läuft ein offizieller Release von LittleWigs (%s)."
L.littlewigsAlphaRelease = "Bei dir läuft ein ALPHA RELEASE von LittleWigs (%s)."
L.littlewigsSourceCheckout = "Bei dir läuft ein Source Code Checkout von LittleWigs direkt aus dem Repository."
L.guildRelease = "Du nutzt Version %d von BigWigs für Deine Gilde, basierend auf Version %d des offiziellen Addons."
L.getNewRelease = "Dein BigWigs ist veraltet (/bwv), aber Du kannst es mit Hilfe des CurseForge Clients einfach aktualisieren. Alternativ kannst Du es auch von curseforge.com oder addons.wago.io herunterladen und manuell aktualisieren."
L.warnTwoReleases = "Dein BigWigs ist 2 Versionen älter als die neueste Version! Deine Version könnte Fehler, fehlende Funktionen oder völlig falsche Timer beinhalten. Es wird dringend empfohlen, BigWigs zu aktualisieren."
L.warnSeveralReleases = "|cffff0000Dein BigWigs ist um %d Versionen veraltet!! Wir empfehlen Dir DRINGEND, BigWigs zu aktualisieren, um Synchronisationsprobleme zwischen Dir und anderen Spielern zu verhindern!|r"
L.warnOldBase = "Du nutzt eine Gildenversion von BigWigs (%d), aber die Basisversion (%d) ist seit %d Veröffentlichungen veraltet. Dies kann zu Problemen führen."

L.tooltipHint = "|cffeda55fRechtsklick|r, um auf die Optionen zuzugreifen."
L.activeBossModules = "Aktive Bossmodule:"

L.oldVersionsInGroup = "Es gibt Spieler in Deiner Gruppe mit |cffff0000veralteten Versionen|r von BigWigs. Mehr Details mit /bwv."
L.upToDate = "Aktuell:"
L.outOfDate = "Veraltet:"
L.dbmUsers = "DBM-Nutzer:"
L.noBossMod = "Kein Bossmod:"
L.offline = "Offline"

L.missingAddOnPopup = "Das |cFF436EEE%s|r Addon fehlt!"
L.missingAddOnRaidWarning = "Das |cFF436EEE%s|r Addon fehlt! In dieser Zone werden keine Timer angezeigt!"
L.outOfDateAddOnPopup = "Das |cFF436EEE%s|r Addon ist veraltet!"
L.outOfDateAddOnRaidWarning = "Das |cFF436EEE%s|r Addon ist veraltet! Du nutzt v%d.%d.%d doch aktuell ist v%d.%d.%d!"
L.disabledAddOn = "Du hast das Addon |cFF436EEE%s|r deaktiviert, Timer werden nicht angezeigt."
L.removeAddOn = "Bitte entferne '|cFF436EEE%s|r', da es durch '|cFF436EEE%s|r' ersetzt wurde."
L.outOfDateContentPopup = "WARNUNG!\nDu hast |cFF436EEE%s|r aktualisiert, aber Du musst auch das Haupt |cFF436EEEBigWigs|r Addon aktualisieren.\nAndernfalls wird die Funktionalität eingeschränkt sein."
L.outOfDateContentRaidWarning = "|cFF436EEE%s|r benötigt Version %d des Haupt |cFF436EEEBigWigs|r Addons zur korrekten Funktion, allerdings hast Du Version %d."
L.addOnLoadFailedWithReason = "BigWigs konnte das Addon |cFF436EEE%s|r nicht laden wegen %q. Bitte den Entwicklern melden!"
L.addOnLoadFailedUnknownError = "BigWigs hat einen Fehler beim Laden des Addons |cFF436EEE%s|r verursacht. Bitte den Entwicklern melden!"
L.newFeatures = "Neue BigWigs Features:"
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
	"Schattenlande", -- Shadowlands
	"Dragonflight", -- Dragonflight
	"The War Within", -- The War Within
	"Midnight", -- Midnight
}
L.forever = "Forever" -- WoW Forever
L.littleWigsExtras = {
	["LittleWigs_Delves"] = "Tiefen",
	["LittleWigs_CurrentSeason"] = "Aktuelle Saison",
}
L.dayNamesShort = {
	"SO", -- Sunday
	"MO", -- Monday
	"DI", -- Tuesday
	"MI", -- Wednesday
	"DO", -- Thursday
	"FR", -- Friday
	"SA", -- Saturday
}
L.dayNames = {
	"Sonntag",
	"Montag",
	"Dienstag",
	"Mittwoch",
	"Donnerstag",
	"Freitag",
	"Samstag",
}
L.monthNames = {
	"Januar",
	"Februar",
	"März",
	"April",
	"Mai",
	"Juni",
	"Juli",
	"August",
	"September",
	"Oktober",
	"November",
	"Dezember",
}
L.dateFormat = "%s %d %s %d" -- Date format: "Monday 1 January 2025"

-- Media.lua (These are the names of the sounds in the dropdown list in the "sounds" section)
L.Beware = "Hütet Euch (Algalon)"
L.FlagTaken = "Flagge aufgenommen (PvP)"
L.Destruction = "Zerstörung (Kil'jaeden)"
L.RunAway = "Lauf kleines Mädchen, lauf (Der große böse Wolf)"
L.spell_on_you = "BigWigs: Zauber auf Dir"
L.spell_under_you = "BigWigs: Zauber unter Dir"
L.simple_no_voice = "Einfach (Keine Stimme)"

-- Options.lua
L.options = "Optionen"
L.optionsKey = "ID: %s" -- The ID that messages/bars/options use
L.raidBosses = "Schlachtzugsbosse"
L.dungeonBosses = "Dungeonbosse"
L.introduction = "Willkommen bei BigWigs, dort, wo die Bossbegegnungen rumschwirren. Bitte legen Sie Ihren Sicherheitsgurt an, stellen Sie die Rückenlehne gerade und genießen Sie den Flug. Wir werden Ihnen und Ihrer Raidgruppe bei der Begegnung mit Bossen zur Hand gehen und sie Ihnen als 7-Gänge-Menü zubereiten."
L.sound = "Sound"
L.minimapIcon = "Minikartensymbol"
L.minimapToggle = "Zeigt oder versteckt das Minikartensymbol."
L.compartmentMenu = "Kein Addonmenü Icon"
L.compartmentMenu_desc = "Durch Deaktivieren dieser Option wird BigWigs im Addons Menü an der Minimap angezeigt. Wir empfehlen, diese Option aktiviert zu lassen."
L.configure = "Einstellungen"
L.resetPositions = "Positionen zurücksetzen"
L.selectEncounter = "Wähle Begegnung"
L.primary_aura_spellId = "Primäre Zauber-ID: %d"
L.secondary_aura_spellIds = "Sekundäre Zauber-ID(s): %s"
L.auraDispelType = "Bannhinweis: %s"
L.auraDispel_magic = "Magie"
L.auraDispel_curse = "Fluch"
L.auraDispel_disease = "Krankheit"
L.auraDispel_poison = "Gift"
L.auraDispel_bleed = "Blutung"
L.auraMechanic = "Mechanik: %s"
L.auraMechanic_charmed = "Betört"
L.auraMechanic_disoriented = "Desorientiert"
L.auraMechanic_disarmed = "Entwaffnet"
L.auraMechanic_distracted = "Abgelenkt"
L.auraMechanic_fleeing = "Fliehend"
L.auraMechanic_knockbacked = "Zurückgestoßen"
L.auraMechanic_rooted = "Bewegungsunfähig"
L.auraMechanic_slowed = "Verlangsamt"
L.auraMechanic_silenced = "Zum Schweigen gebracht"
L.auraMechanic_asleep = "In Schlaf versetzt"
L.auraMechanic_snared = "Verlangsamt"
L.auraMechanic_stunned = "Betäubt"
L.auraMechanic_frozen = "Eingefroren"
L.auraMechanic_incapacitated = "Handlungsunfähig"
L.auraMechanic_bleeding = "Blutend"
L.auraMechanic_healing = "Heilend"
L.auraMechanic_polymorphed = "Verwandelt"
L.auraMechanic_banished = "Verbannt"
L.auraMechanic_shielded = "Abgeschirmt"
L.auraMechanic_shackled = "In Ketten gelegt"
L.auraMechanic_mounted = "Reitet"
L.auraMechanic_infected = "Infiziert"
L.auraMechanic_turned = "Vertrieben"
L.auraMechanic_horrified = "Entsetzt"
L.auraMechanic_invulnerable = "Unverwundbar"
L.auraMechanic_interrupted = "Unterbrochen"
L.auraMechanic_dazed = "Benommen"
L.auraMechanic_discovery = "Entdeckung"
L.auraMechanic_sapped = "Ausgeschaltet"
L.auraMechanic_enraged = "Wütend"
L.auraMechanic_wounded = "Verwundet"
L.auraMechanic_taunted = "Verspottet"
L.onApplied = "Beim Auferlegen"
L.onDose = "Bei Stapeln"
L.onRemoved = "Beim Entfernen"
L.listAbilities = "Fähigkeiten im Chat auflisten"
L.parenthesesID = "%s |cffA5A5A5(ID: %s)|r"

L.dbmFaker = "Täusche DBM Nutzung vor"
L.dbmFakerDesc = "Wenn ein DBM-Nutzer eine Versionskontrolle ausführt erscheinst Du in der Liste. Nützlich für Gilden die auf DBM bestehen."
L.zoneMessages = "Gebietsmeldungen anzeigen"
L.zoneMessagesDesc = "Wenn Du diese Option deaktivierst, zeigt BigWigs beim Betreten von Gebieten ohne installierte Bossmods keine Meldungen mehr an. Es wird empfohlen, diese Option aktiviert zu lassen, da sie über neu erstellte Timer für neue Gebiete informiert."
L.englishSayMessages = "Sprechblasen immer auf Englisch senden"
L.englishSayMessagesDesc = "Alle 'Sagen' und 'Schreien' Nachrichten, welche Du während eines Bosskampfes sendest, werden immer auf Englisch ausgegeben. Kann in Gruppen mit Spielern verschiedener Sprachen nützlich sein."

L.slashDescTitle = "|cFFFED000Slash-Befehle:|r"
L.slashDescPull = "|cFFFED000/pull:|r Sendet einen Countdown zum Pull an den Raid."
L.slashDescBreak = "|cFFFED000/break:|r Sendet einen Pausentimer an den Schlachtzug."
L.slashDescRaidBar = "|cFFFED000/raidbar:|r Sendet eine benutzerdefinierte Leiste an den Raid."
L.slashDescLocalBar = "|cFFFED000/localbar:|r Erstellt eine benutzerdefinierte Leiste, welche nur Du sehen kannst."
L.slashDescRange = "|cFFFED000/range:|r Öffnet die Näherungsanzeige."
L.slashDescVersion = "|cFFFED000/bwv:|r Führt einen BigWigs Versionscheck durch."
L.slashDescConfig = "|cFFFED000/bw:|r Öffnet die BigWigs Konfiguration."

L.gitHubDesc = "|cFF33FF99BigWigs ist Open-Source-Software auf GitHub. Wir sind immer auf der Suche nach neuen Menschen, die uns helfen, und jeder ist willkommen, unseren Code zu inspizieren, Beiträge zu leisten und Fehlerberichte einzureichen. BigWigs ist hauptsächlich durch die großartige WoW-Gemeinschaft im Laufe der Zeit zu etwas Großem geworden.|r"

L.BAR = "Leisten"
L.MESSAGE = "Nachrichten"
L.ICON = "Symbole"
L.SAY = "Sagen"
L.FLASH = "Aufleuchten"
L.EMPHASIZE = "Hervorheben"
L.ME_ONLY = "Nur anzeigen, wenn ich betroffen bin"
L.ME_ONLY_desc = "Wenn diese Option aktiviert ist wird diese Fähigkeit nur angezeigt, wenn Du betroffen bist. Zum Beispiel wird 'Bombe: Spieler' nur angezeigt, wenn dies Dich betrifft."
L.PULSE = "Impuls"
L.PULSE_desc = "Zusätzlich zum Aufleuchten des Bildschirms kann für diese bestimmte Fähigkeit kurzzeitig ein Symbol in der Bildschirmmitte angezeigt werden, um Deine Aufmerksamkeit zu erlangen."
L.MESSAGE_desc = "Für die meisten Bossfähigkeiten gibt es eine oder mehrere Nachrichten, die BigWigs anzeigt. Wenn Du diese Option deaktivierst, wird keine der zugehörigen Nachrichten angezeigt."
L.BAR_desc = "Leisten werden für Bossfähigkeiten angezeigt, sofern sie sinnvoll sind. Falls diese Fähigkeit eine Leiste besitzt, die Du verstecken möchtest, kannst Du die Option deaktivieren."
L.FLASH_desc = "Einige Fähigkeiten mögen wichtiger sein als andere. Wenn Du bei Auftreten oder kurz vor dieser Fähigkeit den Bildschirm aufleuchten lassen möchtest, aktiviere diese Option."
L.ICON_desc = "BigWigs kann Spieler, die von Fähigkeiten betroffen sind, durch ein Symbol markieren. Das erleichtert das Bemerken."
L.SAY_desc = "Chatblasen sind leicht zu sehen. BigWigs benutzt eine /sagen-Nachricht, um Leute um Dich herum auf Effekte auf Dir aufmerksam zu machen."
L.EMPHASIZE_desc = "Wenn diese Funktion aktiviert wird, werden Nachrichten, die mit dieser Fähigkeit verbunden sind, hervorgehoben. Dadurch werden sie größer und besser sichtbar. Du kannst die Größe und Schriftart von hervorgehobenen Nachrichten in den Haupteinstellungen unter \"Nachrichten\" einstellen."
L.PROXIMITY = "Näherungsanzeige"
L.PROXIMITY_desc = "Fähigkeiten von Begegnungen erfordern manchmal, dass alle Mitspieler auseinander stehen. Die Näherungsanzeige wird speziell für diese Fähigkeit eingestellt, sodass Du auf einen Blick siehst, ob Du sicher bist oder nicht."
L.ALTPOWER = "Anzeige alternativer Energien"
L.ALTPOWER_desc = "Einige Bosse nutzen die alternativen Energien für Mitspieler in der Gruppe. Die Anzeige alternativer Energien bietet einen schnellen Überblick darüber, wer am meisten/wenigsten alternative Energie besitzt. Dies kann bei Taktiken oder Einteilungen helfen."
L.TANK = "Nur Tank"
L.TANK_desc = "Einige Fähigkeiten sind lediglich für Tanks wichtig. Wenn Du Warnungen für diese Fähigkeit unabhägig von Deiner Rolle angezeigt bekommen möchtest, deaktiviere diese Option."
L.HEALER = "Nur Heiler"
L.HEALER_desc = "Einige Fähigkeiten sind lediglich für Heiler wichtig. Wenn Du Warnungen für diese Fähigkeit unabhägig von Deiner Rolle angezeigt bekommen möchtest, deaktiviere diese Option."
L.TANK_HEALER = "Nur Tank & Heiler"
L.TANK_HEALER_desc = "Einige Fähigkeiten sind lediglich für Tanks und Heiler wichtig. Wenn Du Warnungen für diese Fähigkeit unabhägig von Deiner Rolle angezeigt bekommen möchtest, deaktiviere diese Option."
L.DISPEL = "Nur Banner"
L.DISPEL_desc = "Wenn Du Warnungen für diese Fähigkeit sehen willst, obwohl Du sie nicht bannen kannst, deaktiviere diese Option."
L.VOICE = "Stimmen"
L.VOICE_desc = "Wenn ein Stimmplugin installiert ist, aktiviert diese Option die Wiedergabe einer Sounddatei, welche die Warnung laut ausspricht."
L.COUNTDOWN = "Countdown"
L.COUNTDOWN_desc = "Wenn aktiviert, wird ein hör- und sichtbarer Countdown für die letzten 5 Sekunden hinzugefügt. Stell Dir vor es zählt jemand runter \"5... 4... 3... 2... 1...\" mit einer großen Zahl in der Mitte des Bildschirms."
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "Bossfähigkeiten nutzen in der Regel Sounds um wahrgenommen zu werden. Wenn diese Option deaktiviert wird, werden die zugehörigen Sounds nicht abgespielt."
L.CASTBAR = "Zauberbalken"
L.CASTBAR_desc = "Manchmal werden Zauberbalken bei diversen Bossen angezeigt um auf wichtige Fähigkeiten aufmerksam zu machen. Wenn diese Zauberbalken nicht angezeigt werden sollen, muss diese Option deaktiviert werden."
L.CASTBAR_COUNTDOWN = "Countdown (nur Zauberbalken)"
L.CASTBAR_COUNTDOWN_desc = "Bei Aktivierung werden ein Stimm- und visueller Countdown für die letzten 5 Sekunden eines Zauberbalkens hinzugefügt."
L.SAY_COUNTDOWN = "Sprechblasen-Countdown"
L.SAY_COUNTDOWN_desc = "Sprechblasen sind gut sichtbar. BigWigs nutzt oftmals Sprechblasen zum Herunterzählen, um Spieler in der Nähe vor auslaufenden Fähigkeiten zu warnen."
L.ME_ONLY_EMPHASIZE = "Hervorheben (nur auf mir)"
L.ME_ONLY_EMPHASIZE_desc = "Die Aktivierung dieser Option hebt Nachrichten zu dieser Fähigkeit NUR DANN hervor, wenn diese auf Dich angewandt wurden. Dadurch werden diese größer und sichtbarer dargestellt."
L.NAMEPLATE = "Namensplaketten"
L.NAMEPLATE_desc = "Wenn aktiviert, werden Funktionen wie Symbole und Text zu dieser spezifischen Fähigkeit an den Namensplaketten dargestellt. Dies macht es einfacher zu erkennen, welcher NPC eine Fähigkeit wirkt, wenn mehrere NPCs diese wirken."
L.PRIVATE = "Private Aura"
L.PRIVATE_desc = "Diese Einstellungen sind nur für allgemeine Zauberwarnungen und Leisten!\n\nDu kannst den abzuspielenden Sound wenn Du von dieser Fähigkeit betroffen bist unter \"Private Aurasounds\" im \"Wähle Begegnung\" Dropdown-Menü oben rechts ändern."

L.advanced_options = "Erweiterte Optionen"
L.back = "<< Zurück"

L.tank = "|cFFFF0000Warnungen nur für Tanks.|r "
L.healer = "|cFFFF0000Warnungen nur für Heiler.|r "
L.tankhealer = "|cFFFF0000Warnungen nur für Tanks und Heiler.|r "
L.dispeller = "|cFFFF0000Warnungen nur für Banner.|r "

L.renames = "Umbenennen"
L.noteLabel = "%s (|cFFFFFF99%s|r)"
L.renameLabel = "%s (|cFF3366FF%s|r)"
L.renameHeader = "Einen benutzerdefinierten Namen für die Fähigkeit festlegen. Dieser Text wird an Stelle des Zaubernamens in allen Nachrichten und Leisten genutzt.\n\n"
L.spellName = "Zaubername"
L.spellNameResetDesc = "Diese Fähigkeit hat standardmäßig einen benutzerdefinierten Namen, auf die Schaltfläche klicken um den Originalnamen zu verwenden (normalerweise ein Zaubername)."

-- Sharing.lua
L.import = "Importieren"
L.import_info = "Nach der Eingabe eines Strings kann gewählt werden welche Einstellungen importiert werden sollen.\nWenn Einstellungen im Import-String nicht verfügbar sind, sind diese nicht wählbar."
L.import_info_active = "Zu importierende Teile auswählen und auf Importieren Button klicken."
L.import_info_none = "|cFFFF0000Der Import-String ist inkompatibel oder veraltet.|r"
L.export = "Exportieren"
L.export_core = "Kern exportieren"
L.export_info = "Zu exportierende und zu teilende Einstellungen wählen.\n\n|cffff4411Es können nur allgemeine Einstellungen geteilt werden und keine Boss-spezifischen Einstellungen.|r"
L.export_string = "Export-String"
L.export_string_desc = "BigWigs String kopieren zum Teilen der Einstellungen."
L.import_string = "Import-String"
L.import_string_desc = "BigWigs String zum Importieren hier einfügen."
L.position = "Position"
L.settings = "Einstellungen"
L.other_settings = "Andere Einstellungen"
L.nameplate_settings_import_desc = "Alle Einstellungen der Namensplaketten importieren."
L.nameplate_settings_export_desc = "Alle Einstellungen der Namensplaketten exportieren."
L.position_import_bars_desc = "Die Position (Anker) der Leisten importieren."
L.position_import_messages_desc = "Die Position (Anker) der Nachrichten importieren."
L.position_import_countdown_desc = "Die Position (Anker) des Countdowns importieren."
L.position_import_auras_desc = "Die Position (Anker) der Auren importieren."
L.position_export_bars_desc = "Die Position (Anker) der Leisten exportieren."
L.position_export_messages_desc = "Die Position (Anker) der Nachrichten exportieren."
L.position_export_countdown_desc = "Die Position (Anker) des Countdowns exportieren."
L.position_export_auras_desc = "Die Position (Anker) der Auren exportieren."
L.settings_import_bars_desc = "Allgemeine Einstellungen der Leisten wie Größe, Schriftart, etc. importieren."
L.settings_import_messages_desc = "Allgemeine Einstellungen der Nachrichten wie Größe, Schriftart, etc. importieren."
L.settings_import_countdown_desc = "Allgemeine Einstellungen des Countdowns wie Stimme, Größe, Schriftart, etc. importieren."
L.settings_import_auras_desc = "Allgemeine Einstellungen der Auren wie Stimme, Größe, Schriftart, etc. importieren."
L.settings_export_bars_desc = "Allgemeine Einstellungen der Leisten wie Größe, Schriftart, etc. exportieren."
L.settings_export_messages_desc = "Allgemeine Einstellungen der Nachrichten wie Größe, Schriftart, etc. exportieren."
L.settings_export_countdown_desc = "Allgemeine Einstellungen des Countdowns wie Stimme, Größe, Schriftart, etc. exportieren."
L.settings_export_auras_desc = "Allgemeine Einstellungen der Auren wie Stimme, Größe, Schriftart, etc. exportieren."
L.colors_import_bars_desc = "Die Farben der Leisten importieren."
L.colors_import_messages_desc = "Die Farben der Nachrichten importieren."
L.color_import_countdown_desc = "Die Farbe des Countdowns importieren."
L.colors_export_bars_desc = "Die Farben der Leisten exportieren."
L.colors_export_messages_desc = "Die Farben der Nachrichten exportieren."
L.color_export_countdown_desc = "Die Farbe des Countdowns exportieren."
L.confirm_import = "Die zum Import gewählten Einstellungen überschreiben die Einstellungen im derzteit gewählten Profil:\n\n|cFF33FF99\"%s\"|r\n\nBist Du sicher, dass Du dies tun willst?"
L.confirm_import_addon = "Das Addon |cFF436EEE\"%s\"|r möchte automatisch neue BigWigs Einstellungen importieren, diese überschreiben die Einstellungen im aktuell gewählten BigWigs Profil:\n\n|cFF33FF99\"%s\"|r\n\nBist Du sicher, dass Du dies tun willst?"
L.confirm_import_addon_new_profile = "Das Addon |cFF436EEE\"%s\"|r möchte automatisch das folgende BigWigs Profil erstellen:\n\n|cFF33FF99\"%s\"|r\n\nDas Akzeptieren dieses neuen Profils aktiviert dieses."
L.confirm_import_addon_edit_profile = "Das Addon |cFF436EEE\"%s\"|r möchte automatisch das folgende BigWigs Profil editieren:\n\n|cFF33FF99\"%s\"|r\n\nDas Akzeptieren dieser Änderungen aktiviert diese."
L.no_string_available = "Kein Import-String zum Importieren gespeichert. Zuerst einen String importieren."
L.no_import_message = "Es wurden keine Einstellungen importiert."
L.import_success = "Importiert: %s" -- Imported: Bar Anchors, Message Colors
L.imported_bar_positions = "Leisten Positionen"
L.imported_bar_settings = "Leisten Einstellugen"
L.imported_bar_colors = "Leisten Farben"
L.imported_message_positions = "Nachrichten Positionen"
L.imported_message_settings = "Nachrichten Einstellugen"
L.imported_message_colors = "Nachrichten Farben"
L.imported_countdown_position = "Countdown Position"
L.imported_countdown_settings = "Countdown Einstellungen"
L.imported_countdown_color = "Countdown Farbe"
L.imported_nameplate_settings = "Namensplaketten Einstellungen"
L.imported_mythicplus_settings = "Mythisch+ Einstellungen"
L.mythicplus_settings_import_desc = "Alle Mythisch+ Einstellungen importieren."
L.mythicplus_settings_export_desc = "Alle Mythisch+ Einstellungen exportieren."
L.imported_battleres_settings = "Battle Res Einstellungen"
L.battleres_settings_import_desc = "Alle Battle Res Einstellungen importieren."
L.battleres_settings_export_desc = "Alle Battle Res Einstellungen exportieren."
L.imported_auras_positions = "Auren Positionen"
L.imported_auras_settings = "Auren Einstellungen"
L.imported_auras_sounds = "Benutzerdefinierte Auren Sounds"
L.auras_custom_sounds = "Benutzerdefinierte Sounds"
L.auras_custom_sounds_import_desc = "Benutzerdefinierte Auren Sounds importieren. Dies ersetzt alle akuellen Auren Sounds."
L.auras_custom_sounds_export_desc = "Benutzerdefinierte Auren Sounds exportieren."
L.imported_combattimer_settings = "Kampf-Timer Einstellungen"
L.combattimer_settings_import_desc = "Alle Kampf-Timer Einstellungen importieren."
L.combattimer_settings_export_desc = "Alle Kampf-Timer Einstellungen exportieren."
L.imported_lfgtimer_settings = "Dungeonbrowser-Timer Einstellungen"
L.lfgtimer_settings_import_desc = "Alle Dungeonbrowser-Timer Einstellungen importieren."
L.lfgtimer_settings_export_desc = "Alle Dungeonbrowser-Timer Einstellungen exportieren."
L.confirm_export_disabled_plugin = "|cFF33FF99\"%s\"|r ist deaktiviert.\n\nDas Exportieren wird dieses Feature bei jedem Import des Strings deaktivieren, |cffff8000auch wenn jemand es nutzen möchte|r.\n\nBist Du sicher, dass Du dies tun willst?"
L.confirm_import_disabled_plugin = "Die zu importierenden Einstellungen für |cFF33FF99\"%s\"|r haben dieses deaktiviert.\n\nDas Importieren wird es auch bei Dir deaktivieren.\n\nBist Du sicher, dass Du dies tun willst?"
L.export_bosses = "Bosse exportieren"
L.export_bosses_info = "Die Konfiguration aller Bosse in den unten gewählten Zonen wird exportiert."
L.raids_section = "Schlachtzüge"
L.expansion_dungeons_section = "Dungeons der Erweiterung"
L.seasonal_dungeons_section = "Dungeons der Saison"
L.confirm_import_addon_boss_settings = "Das Addon |cFF436EEE\"%s\"|r möchte automatisch die BigWigs Boss Einstellungen für alle Bosse in den folgenden Zonen ändern:\n\n|cFFFFFF99%s|r\n\nDies wird auf das folgende Profil angewandt:\n\n|cFF33FF99\"%s\"|r\n\nBist Du sicher, dass Du dies tun willst?"

-- InstanceSharing.lua
L.sharing_window_title = "Boss Einstellungen teilen"
L.sharing_flags = "Allgemeine Einstellungen"
L.sharing_flags_desc = "Einstellungen wie 'Leiste anzeigen', 'Sound abspielen', 'Nachricht anzeigen' etc. importieren.\nDiese Decken die meisten Kontrollkästchen der Fähigkeiten ab."
L.sharing_export_flags_desc = "Einstellungen wie 'Leiste anzeigen', 'Sound abspielen', 'Nachricht anzeigen' etc. exportieren.\nDiese Decken die meisten Kontrollkästchen der Fähigkeiten ab."
L.sharing_renames_desc = "Importiert die benutzerdefinierten Umbenennungen."
L.sharing_export_renames_desc = "Exportiert die benutzerdefinierten Umbenennungen."
L.sharing_sounds_desc = "Importiert, welche Sounds für Fähigkeiten abgespielt werden."
L.sharing_export_sounds_desc = "Exportiert, welche Sounds für Fähigkeiten abgespielt werden."
L.sharing_auras_desc = "Die konfigurierten Aura Sounds importieren."
L.sharing_export_auras_desc = "Die konfigurierten Aura Sounds exportieren."
L.sharing_colors_desc = "Importiert die Farbeinstellungen für Leisten und Nachrichten."
L.sharing_export_colors_desc = "Exportiert die Farbeinstellungen für Leisten und Nachrichten."
L.confirm_instance_import = "Die zum Import gewählten Einstellungen überschreiben die Einstellungen im derzeit gewählten Profil:\n\n|cFF33FF99\"%s\"|r\n\nInstanz:\n|cFFBB66FF\"%s\"|r\n\nBist Du sicher?"
L.status_text_paste_import = "Gültigen Importstring einfügen"
L.exporting_instance = "Exportiere |cFFBB66FF%s|r" -- Exporting Molten Core
L.importing_instance = "Importiere |cFFBB66FF%s|r" -- Importing Molten Core
L.share = "Teilen"

-- Statistics
L.statistics = "Statistiken"
L.defeat = "Niederlagen"
L.defeat_desc = "Die Gesamtzahl der Niederlagen dieser Begegnung."
L.victory = "Siege"
L.victory_desc = "Die Gesamtzahl der Siege dieser Begegnung."
L.fastest = "Schnellster"
L.fastest_desc = "Der schellste Sieg und das Datum wann dieser war (Jahr/Monat/Tag)"
L.first = "Erster"
L.first_desc = "Der erste Sieg über diesen Gegner, folgend formatiert:\n[Anzahl der Niederlagen vor dem ersten Sieg] - [Kampfdauer] - [Jahr/Monat/Tag des Sieges]"

-- Difficulty levels for statistics display on bosses
L.unknown = "Unbekannt"
L.LFR = "LFR"
L.normal = "Normal"
L.heroic = "Heroisch"
L.mythic = "Mythisch"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|aLFR"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|aNormal"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|aHeroisch"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|aMythisch"
L.timewalk = "Zeitwanderung"
L.solotier8 = "Solo Stufe 8"
L.solotier11 = "Solo Stufe 11"
L.story = "Story"
L.mplus = "Mythisch+ %d"
L.SOD = "Saison der Entdeckungen"
L.hardcore = "Hardcore"
L.level1 = "Stufe 1"
L.level2 = "Stufe 2"
L.level3 = "Stufe 3"
L.N10 = "Normal 10"
L.N20 = "Normal 20"
L.N25 = "Normal 25"
L.H10 = "Heroisch 10"
L.H25 = "Heroisch 25"
L.titan = "Titan" -- Chinese-only "Titan Reforged" servers
L.mythic_flex = "Mythisch (Flex)" -- Mythic (Flexible 15-25 player raids)
L.world = "Welt" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "Werkzeuge"
L.toolsDesc = "BigWigs bietet verschiedene Werkzeuge oder Features der \"Lebensqualität\" zur Beschleunigung und Vereinfachung von Bossbegegnungen."

L.reloadUIWarning = "Die Änderung dieser Funktion lädt das Interface neu und zeigt kurz den Ladebildschirm an. Bist Du sicher?"
L.qualityOfLife = "Lebensqualität"
L.notYetImplemented = "Noch nicht implementiert" -- When a feature hasn't been implemented yet

-----------------------------------------------------------------------
-- AutoInvite.lua
--

L.autoInviteTitle = "Automatische Einladung"
L.autoInviteDesc = "Spieler automatisch in die Gruppe einladen, wenn sie eines der festgelegten Wörter aus der untenstehenden Liste flüstern."
L.yes = "Ja"
L.no = "Nein"
L.addWords = "Wörter hinzufügen"
L.removeWords = "Wörter entfernen (Klicken zum Entfernen)"
L.invalidWordWarning = "Wort muss klein geschrieben und noch nicht in der Liste sein."
L.groupIsFullConvertToRaid = "Gruppe ist voll. Zu Schlachtzug konvertieren?"
L.whisperToPlayerMyGroupIsFull = "[BigWigs] Meine Gruppe ist jetzt voll."
L.keywordDetectedInvitingPlayer = "Schlüsselwort erkannt, lade %s ein."

-----------------------------------------------------------------------
-- AutoRole.lua
--

L.autoRoleTitle = "Automatische Rollenwahl"
L.autoRoleExplainer = "Jedes mal, wenn einer Gruppe beigetreten wird, oder die Talentspezialisierung in einer Gruppe geändert wird, passt BigWigs automatisch die Gruppenrolle (Tank, Heiler, Schaden) entsprechend an.\n\n"

-----------------------------------------------------------------------
-- BattleRes.lua
--

L.battleResTitle = "Battle Res"
L.battleResDesc = "Zeigt ein Symbol an, welches die Anzahl der verfügbaren Battle Res Aufladungen sowie die Zeit bis zur nächsten Aufladung anzeigt."
L.battleResDesc2 = "\nDer |cFF33FF99Battle Res Verlauf|r wird im Tooltip beim Überfahren des Symbols mit der Maus angezeigt.\nHinweis: Dieser Tooltip wird nur außerhalb des Kampfes angezeigt.\n\n"
L.battleResHistory = "Battle Res Verlauf:"
L.battleResDurationText = "Dauer Text"
L.battleResChargesText = "Aufladungen Text"
L.battleResNoCharges = "0 Aufladungen verfügbar"
L.battleResHasCharges = "1 oder mehr Aufladungen verfügbar"
L.battleResPlaySound = "Einen Sound wiedergeben wenn eine neue Aufladung verfügbar ist"
L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t Symbol Textur (Zauber ID)"
L.iconTextureSpellIDError = "Es muss eine gültige Zauber ID zur Nutzung der Symbol Textur genutzt werden."
L.battleResModeIcon = "Modus: Symbol"
L.battleResModeText = "Modus: Nur Text"
L.battleResModeTextTooltip = "Es wird vorübergehend ein Hintergrund angezeigt, um beim Bewegen der Battle Res Funktion behilflich zu sein und den Mouseover Bereich anzuzeigen."

-----------------------------------------------------------------------
-- CombatTimer.lua
--

L.combatTimerTitle = "Kampf-Timer"
L.anyCombatTimer = "Timer für jeden Kampf"
L.anyCombatTimerDesc = "Ein Timer, welcher die Kampfdauer anzeigt, mit einem Tooltip des Kampfverlaufs."
L.anyCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tKampfverlauf"
L.bossCombatTimer = "Timer für Bosskämpfe"
L.bossCombatTimerDesc = "Ein Timer, welcher die Kampfdauer für Bossbegegnungen anzeigt, mit einem Tooltip des Kampfverlaufs für Bosse."
L.bossCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBoss Kampfverlauf"
L.bossStagesTimer = "Phasen-Timer für Bosskämpfe"
L.bossStagesTimerDesc = "Ein Timer, welcher bei jeder neuen Phase einer Bossbegegnung zurückgesetzt wird, mit einem Tooltip des Phasenverlaufs für Bosse. Nur bei Bossen mit mehreren Phasen aktiv."
L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBoss Phasenverlauf"
L.stage = "Phase %s"

L.backgroundColor = "Hintergrundfarbe"
L.inactive = "Inaktiv"
L.whenInactive = "Bei Inaktivität"
L.doNothing = "Nichts tun"
L.hide = "Verstecken"
L.colorFade = "Farbe/Verblassen"
L.inProgress = "Im Gange"
L.textFormat = "Textformat"
L.tooltipHistoryMaxLines = "Verlauf: Max Zeilen"
L.tooltipHistoryMaxLinesDesc = "Legt fest, wie viele Zeilen des Verlaufs im Tooltip dargestellt werden."
L.tooltipHistoryResetConditions = "Verlauf: Rücksetzbedingungen"
L.tooltipHistoryResetConditionsDesc = "Auswählen, unter welchen Bedingungen der Tooltip Verlauf zurückgesetzt wird."
L.enteringRaid = "Betreten eines Schlachtzuges"
L.enteringDungeon = "Betreten eines Dungeons"
L.startingMythicKeystone = "Starten einer Mythic+"
L.historyTimeFormat = "Verlauf: Zeitformat"
L.twelveHour = "12 Stunden"
L.twentyFourHour = "24 Stunden"
L.hideTooltipInCombat = "Tooltip im Kampf verstecken"
L.customText = "Angepasster Text (Muss %s enthalten)"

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

L.keys = "Schlüsselsteine"

L.keystoneTitle = "BigWigs Schlüsselsteine"
L.keystoneHeaderParty = "Gruppe"
L.keystoneRefreshParty = "Gruppe aktualisieren"
L.keystoneHeaderGuild = "Gilde"
L.keystoneRefreshGuild = "Gilde aktualisieren"
L.keystoneLevelTooltip = "Schlüsselstein Stufe: |cFFFFFFFF%s|r"
L.keystoneMapTooltip = "Dungeon: |cFFFFFFFF%s|r"
L.keystoneRatingTooltip = "Mythisch+ Wertung: |cFFFFFFFF%d|r"
L.keystoneHiddenTooltip = "Der Spieler hat entschieden diese Information zu verstecken."
L.keystoneTabOnline = "Online"
L.keystoneTabAlts = "Twinks"
L.keystoneTabTeleports = "Teleports"
L.keystoneHeaderMyCharacters = "Meine Charaktere"
L.keystoneTeleportNotLearned = "Der Teleportzauber '|cFFFFFFFF%s|r' wurde noch |cFFFF4411nicht erlernt|r."
L.keystoneTeleportOnCooldown = "Der Teleportzauber '|cFFFFFFFF%s|r' |cFFFF4411klingt ab|r für %d |4Stunde:Stunden; und %d |4Minute:Minuten;."
L.keystoneTeleportReady = "Der Teleportzauber '|cFFFFFFFF%s|r' ist |cFF33FF99bereit|r, klicken zum Wirken."
L.keystoneTeleportInCombat = "Teleportation hierhin im Kampf nicht möglich."
L.keystoneTabHistory = "Verlauf"
L.keystoneHeaderThisWeek = "Diese Woche"
L.keystoneHeaderOlder = "Älter"
L.keystoneScoreGainedTooltip = "Erhaltene Wertung: |cFFFFFFFF+%d|r\nDungeon Wertung: |cFFFFFFFF%d|r"
L.keystoneCompletedTooltip = "Im Zeitfenster abgeschlossen: |cFFFFFFFF%d Min %d Sek|r\nZeitlimit: |cFFFFFFFF%d Min %d Sek|r"
L.keystoneFailedTooltip = "Nicht im Zeitfenster abgeschlossen: |cFFFFFFFF%d Min %d Sek|r\nZeitlimit: |cFFFFFFFF%d Min %d Sek|r"
L.keystoneExplainer = "Eine Sammlung verschiedener Werkzeuge zur Verbesserung der Mythisch+ Erfahrung."
L.keystoneAutoSlot = "Schlüsselstein automatisch einsetzen"
L.keystoneAutoSlotDesc = "Setzt den Schlüsselstein automatisch beim Öffnen des Borns der Macht ein."
L.keystoneAutoSlotMessage = "%s wurde automatisch in den Born der Macht eingesetzt."
L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t Schlüsselstein automatisch eingesetzt"
L.keystoneModuleName = "Mythisch+"
L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
L.keystoneStartMessage = "%s +%d beginnt jetzt!" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
L.keystoneCountdownExplainer = "Beim Starten eines Mythisch+ Dungeons beginnt ein Countdown. Wiederzugebende Stimme sowie Länge des Countdowns wählen.\n\n"
L.keystoneCountdownBeginsDesc = "Auswählen, ab welcher Restzeit des Mythisch+ Starttimers der Countdown startet."
L.keystoneCountdownBeginsSound = "Einen Sound beim Start des Mythisch+ Countdowns wiedergeben"
L.keystoneCountdownEndsSound = "Einen Sound am Ende des Mythisch+ Countdowns wiedergeben"
L.keystoneViewerTitle = "Schlüsselstein Anzeige"
L.keystoneHideGuildTitle = "Meinen Schlüsselstein vor meinen Gildenmitgliedern verstecken"
L.keystoneHideGuildDesc = "|cffff4411Nicht empfohlen.|r Diese Funktion verhindert die Anzeige Deines Schlüsselsteins für die Gildenmitglieder. Jedes Mitglied der Gruppe kann diesen weiterhin sehen."
L.keystoneHideGuildWarning = "Die Deaktivierung der Anzeige Deines Schlüsselsteins für Deine Gilde wird |cffff4411nicht empfohlen|r.\n\nBist Du sicher?"
L.keystoneAutoShowEndOfRun = "Nach Beenden von Mythisch+ anzeigen"
L.keystoneAutoShowEndOfRunDesc = "Die Schlüsselstein Anzeige automatisch nach Abschluss des Mythisch+ Dungeons anzeigen.\n\n|cFF33FF99Dies kann helfen, die neu erhaltenen Schlüsselsteine der Gruppe zu sehen.|r"
L.keystoneViewerExplainer = "Die Schlüsselstein Anzeige kann durch Nutzung des Befehls |cFF33FF99/key|r oder die untenstehende Schaltfläche geöffnet werden.\n\n"
L.keystoneViewerOpen = "Schlüsselstein Anzeige öffnen"
L.keystoneViewerKeybindingExplainer = "\n\nEs kann eine Tastenbelegung zum Öffnen der Schlüsselstein Anzeige festgelegt werden:\n\n"
L.keystoneViewerKeybindingDesc = "Tastenbelegung zum Öffnen der Schlüsselstein Anzeige wählen."
L.keystoneClickToWhisper = "Zum Anflüstern klicken"
L.keystoneClickToTeleportNow = "\nZum dorthin Teleportieren klicken"
L.keystoneClickToTeleportCooldown = "\nTeleport nicht möglich, Zauber klingt ab"
L.keystoneClickToTeleportNotLearned = "\nTeleport nicht möglich, Zauber nicht erlernt"
L.keystoneHistoryRuns = "Gesamt: %d"
L.keystoneHistoryRunsThisWeekTooltip = "Gesamtzahl der Dungeons diese Woche: |cFFFFFFFF%d|r"
L.keystoneHistoryRunsOlderTooltip = "Gesamtzahl der Dungeons vor dieser Woche: |cFFFFFFFF%d|r"
L.keystoneHistoryScore = "Wertung: +%d"
L.keystoneHistoryScoreThisWeekTooltip = "Gesamte diese Woche erhaltene Wertung: |cFFFFFFFF+%d|r"
L.keystoneHistoryScoreOlderTooltip = "Gesamte vor dieser Woche erhaltene Wertung: |cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
L.keystoneTeleportTip = "Dungeonnamen unten anklicken um direkt zum Dungeoneingang zu |cFF33FF99TELEPORTIEREN|r."
L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|aDies ist ein Zeitläufer Charakter." -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
L.keystoneSlashKeys = "Den |cFF33FF99/keys|r Slash-Befehl registrieren"
L.keystoneSlashKeystone = "Den |cFF33FF99/keystone|r Slash-Befehl registrieren"
L.unavailableWhilstInCombat = "Im Kampf nicht verfügbar"

-- It doesn't really matter what you call it as long as it's recognizable and limited to ~6 characters
L.keystoneShortName_TheRookery = "ROOK"
L.keystoneShortName_DarkflameCleft = "DFC"
L.keystoneShortName_PrioryOfTheSacredFlame = "PRIO"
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
L.keystoneShortName_TheRookery_Bar = "Brutstätte"
L.keystoneShortName_DarkflameCleft_Bar = "Dunkelflammenspalt"
L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "Priorat"
L.keystoneShortName_CinderbrewMeadery_Bar = "Brauerei"
L.keystoneShortName_OperationFloodgate_Bar = "Schleuse"
L.keystoneShortName_TheaterOfPain_Bar = "Theater"
L.keystoneShortName_TheMotherlode_Bar = "Riesenflöz"
L.keystoneShortName_OperationMechagonWorkshop_Bar = "Werkstatt"
L.keystoneShortName_EcoDomeAldani_Bar = "Biokuppel"
L.keystoneShortName_HallsOfAtonement_Bar = "Hallen"
L.keystoneShortName_AraKaraCityOfEchoes_Bar = "Ara-Kara"
L.keystoneShortName_TazaveshSoleahsGambit_Bar = "Schachzug"
L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "Straßen"
L.keystoneShortName_TheDawnbreaker_Bar = "Morgenbringer"
L.keystoneShortName_BlackRookHold_Bar = "Rabenwehr"
L.keystoneShortName_CourtOfStars_Bar = "Hof"
L.keystoneShortName_DarkheartThicket_Bar = "Dickicht"
L.keystoneShortName_EyeOfAzshara_Bar = "Auge"
L.keystoneShortName_HallsOfValor_Bar = "Hallen"
L.keystoneShortName_MawOfSouls_Bar = "Schlund"
L.keystoneShortName_NeltharionsLair_Bar = "Hort"
L.keystoneShortName_TheArcway_Bar = "Arkus"
L.keystoneShortName_VaultOfTheWardens_Bar = "Verlies"
L.keystoneShortName_ReturnToKarazhanLower_Bar = "Unteres Kara"
L.keystoneShortName_ReturnToKarazhanUpper_Bar = "Oberes Kara"
L.keystoneShortName_CathedralOfEternalNight_Bar = "Kathedrale"
L.keystoneShortName_SeatOfTheTriumvirate_Bar = "Triumvirat"
L.keystoneShortName_WindrunnerSpire_Bar = "Turm"
L.keystoneShortName_MagistersTerrace_Bar = "Terrasse"
L.keystoneShortName_MaisaraCaverns_Bar = "Kavernen"
L.keystoneShortName_NexusPointXenas_Bar = "Xenas"
L.keystoneShortName_AlgetharAcademy_Bar = "Akademie"
L.keystoneShortName_Skyreach_Bar = "Himmelsnadel"
L.keystoneShortName_PitOfSaron_Bar = "Grube"
L.keystoneShortName_KingsRest_Bar = "Königsruh"
L.keystoneShortName_TempleOfSethraliss_Bar = "Tempel"
L.keystoneShortName_RubyLifePools_Bar = "Becken"
L.keystoneShortName_TheBlindingVale_Bar = "Tal"
L.keystoneShortName_VoidscarArena_Bar = "Arena"
L.keystoneShortName_DenOfNalorakk_Bar = "Bau"
L.keystoneShortName_MurderRow_Bar = "Gasse"
L.keystoneShortName_AltarOfFangs_Bar = "Altar"

-- Instance Keys "Who has a key?"
L.instanceKeysTitle = "Wer hat einen Schlüsselstein?"
L.instanceKeysDesc = "Beim Betreten eines mythischen Dungeons werden die Spieler, welche einen Schlüsselstein für diesen Dungeon haben, als Liste angezeigt.\n\n"
L.instanceKeysTest8 = "|cFF00FF98Mönch:|r +8"
L.instanceKeysTest10 = "|cFFFF7C0ADruide:|r +10"
L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d (%s)" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
L.instanceKeysShowAll = "Immer alle Spieler anzeigen"
L.instanceKeysShowAllDesc = "Durch Aktivierung dieser Option werden alle Spieler in der Liste angezeigt, auch wenn deren Schlüsselstein nicht zum aktuellen Dungeon passt."
L.instanceKeysOtherDungeonColor = "Farbe anderer Dungeons"
L.instanceKeysOtherDungeonColorDesc = "Schriftfarbe für Spieler wählen, deren Schlüsselstein nicht zum aktuellen Dungeon passt."
L.instanceKeysEndOfRunDesc = "Standardmäßig wird die Liste nur beim Betreten eines mythischen Dungeons angezeigt. Durch Aktivierung dieser Option wird die Liste auch nach Abschluss von Mythisch+ Dungeons angezeigt."
L.instanceKeysHideTitle = "Titel verstecken"
L.instanceKeysHideTitleDesc = "Versteckt den \"Wer hat einen Schlüsselstein?\" Titel."

-- Challenges UI Decoration
L.partyRatingHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tGruppenwertung"
L.dungeonScoreString = "|c%s%03d|r |cFFFFFFFF+%02d|r |cFF%s%02d:%02d|r |c%s(%s)|r"
L.dungeonScoreNoDataString = "|cFFFFFFFFKeine Daten|r |c%s(%s)|r"
L.dungeonTeleportHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tTeleport"

-- Progress %
L.progressPercent = "Fortschritt %"
L.progressPercentDesc = "Werkzeuge zur Berechnung des Mythisch+ Fortschritts durch das Töten der einzelnen Gegner."
L.progressPercentTooltip = "Beim Überfahren von Gegnern mit der Maus den Fortschritt in % im Tooltip anzeigen"
L.progressPercentTooltipText = {
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tFortschritt: %s%%",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tFortschritt: %s%% (%d)",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tFortschritt: %s%% (%d/%d)",
}
L.progressPercentNameplate = "Fortschritt in % an Namensplaketten von Gegnern anzeigen"
L.progressCurrentPull = "Aktueller Pull"
L.progressCurrentPullDesc = "Gesamtfortschritt, der durch die im Kampf befindlichen Gegner erhalten wird, anzeigen.\n\nNOCH NICHT FUNKTIONSTÜCHTIG!"
L.settingsForCurrentTarget = "Einstellungen für das aktuelle Ziel"
L.settingsForOtherTargets = "Einstellungen für alle anderen Ziele"

-----------------------------------------------------------------------
-- LFGTimer.lua
--

L.lfgTimerTitle = "Dungeonbrowser-Timer"
L.lfgTimerExplainer = "Immer wenn ein Dungeonbrowser Popup für eine Warteschlange erscheint, erstellt BigWigs einen Timer mit der verbleibenden Zeit zum Akzeptieren.\n\n"
L.soundChannel = "Soundkanal"
L.masterVolume = "Gesamtlautstärke"
L.dialog = "Dialoge"

-----------------------------------------------------------------------
-- PLUGINS
-----------------------------------------------------------------------

L.general = "Allgemein"
L.advanced = "Erweitert"
L.comma = ", "
L.reset = "Zurücksetzen"
L.resetDesc = "Die obigen Einstellungen auf Standardwerte zurücksetzen."
L.resetAll = "Alle zurücksetzen"
L.resetAllDesc = "Setzt alle Einstellungen für '%s' inklusive jeglicher Ankerposition zurück."
L.startTest = "Test starten"
L.stopTest = "Test beenden"
L.always = "Immer"
L.never = "Nie"

L.positionX = "X-Position"
L.positionY = "Y-Position"
L.positionExact = "Exakte Positionierung"
L.positionDesc = "Zur exakten Positionierung vom Ankerpunkt einen Wert in der Box eingeben oder den Schieberegler bewegen."
L.copyCustomAnchorWidth = "Angepasste Ankerbreite kopieren"
L.copyCustomAnchorWidthDesc = "Die Breiteneinstellung mit der Breite des angepassten Ankers überschreiben."
L.width = "Breite"
L.height = "Höhe"
L.size = "Größe"
L.sizeDesc = "Normalerweise wird die Größe festgelegt, indem Du den Anker bewegst. Falls Du eine exakte Größe benötigst, bewege diesen Schieber oder trage den Wert in das Feld ein."
L.fontSizeDesc = "Schriftgröße über den Schieberegler oder durch Eingabe eines Wertes in der Box (maximal 200) festlegen."
L.disabled = "Deaktivieren"
L.disableDesc = "Du bist dabei, das Feature '%s' zu deaktivieren, was |cffff4411nicht empfohlen|r wird.\n\nBist Du sicher, dass Du das tun willst?"
L.keybinding = "Tastenbelegung"
L.dragToResize = "Zum Anpassen ziehen"
L.cannotMoveInCombat = "Verschieben im Kampf nicht möglich."

-- Anchor Points
L.UP = "Hoch"
L.DOWN = "Runter"
L.TOP = "Oben"
L.RIGHT = "Rechts"
L.BOTTOM = "Unten"
L.LEFT = "Links"
L.TOPRIGHT = "Oben Rechts"
L.TOPLEFT = "Oben Links"
L.BOTTOMRIGHT = "Unten Rechts"
L.BOTTOMLEFT = "Unten Links"
L.CENTER = "Mitte"
L.CENTER_HORIZONTAL = "Mitte-Horizontal"
L.CENTER_VERTICAL = "Mitte-Vertikal"
L.customAnchorPoint = "Erweitert: Benutzerdefinierter Ankerpunkt"
L.sourcePoint = "Ursprungspunkt"
L.destinationPoint = "Zielpunkt"
L.drawStrata = "Schichten"
L.medium = "Mittel"
L.low = "Niedrig"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "Alternative Energien"
L.altPowerDesc = "Die Anzeige alternativer Energien wird nur bei Bossen aktiv, welche Spieler mit alternativen Energien belegen, was selten der Fall ist. Die Anzeige informiert in einer Liste über die 'Alternativen Energien', welche Deine Gruppe und Du habt. Nutze den folgenden Testbutton um die Anzeige zu verschieben."
L.toggleDisplayPrint = "Die Anzeige wird das nächste Mal wieder erscheinen. Um sie für diesen Bosskampf komplett zu deaktivieren, musst Du sie in den Bosskampf-Optionen ausschalten."
L.disabledDisplayDesc = "Deaktiviert die Anzeige für alle Module, die sie benutzen."
L.test = "Test"
L.altPowerTestDesc = "Zeigt die Anzeige der 'Alternative Energien' und ermöglicht das Verschieben. Gleichzeitig wird eine Vorschau der Energieänderung wie in einem Bosskampf gegeben."
L.yourPowerBar = "Deine Energie Leiste"
L.barColor = "Farbe der Leiste"
L.barTextColor = "Textfarbe der Leiste"
L.additionalWidth = "Zusätzliche Breite"
L.additionalHeight = "Zusätzliche Höhe"
L.additionalSizeDesc = "Vergrößert die Standardanzeige über den Schieberegler oder durch Eingabe eines Wertes in der Box (maximal 100)."
L.yourPowerTest = "Deine Energie: %d" -- Your Power: 42
L.yourAltPower = "Dein(e) %s: %d" -- e.g. Your Corruption: 42
L.player = "Spieler %d" -- Player 7
L.disableAltPowerDesc = "Die Anzeige alternativer Energien komplett deaktivieren, sodass sie bei keiner Bossbegegnung angezeigt wird."

-----------------------------------------------------------------------
-- Auras.lua
--

L.auras = "Auren" -- Buffs/Debuffs
L.aurasDesc = "BigWigs kann helfen, Boss Debuffs bei Anwendung auf Dich zu verfolgen, indem diese als Symbole angezeigt werden.\n|cFF33FF99Dies kann helfen, da diese kritischen Debuffs separat von den übrigen Debuffs angezeigt werden.|r\n\n"
L.onlyActiveDuringBosses = "Nur bei Bossen aktiv"
L.onlyActiveDuringBossesDesc = "Durch diese Option werden Debuffs nur während Bossbegegnungen und nicht bei Trashkämpfen angezeigt."
L.onlyActiveInRaids = "Nur in Schlachtzügen aktiv"
L.onlyActiveInRaidsDesc = "Durch die Aktivierung dieser Option werden Debuffs nur in Schlachtzügen und nicht in Dungeons oder anderen Zonen angezeigt."

L.createTestAura = "Testaura erstellen"
L.showDispelType = "Bannhinweise anzeigen"
L.showDispelTypeDesc = "Zeigt ein Symbol auf der Aura an, wenn ein Banntyp vorhanden ist."
L.dispelType = "Anzeige Bannhinweise"
L.iconSize = "Symbolgröße"
L.iconSpacing = "Symbolabstand"
L.showCooldown = "Abklingzeit Zirkel anzeigen"
L.showCooldownText = "Abklingzeit Text anzeigen"
L.cooldownDecimalsThreshold = "Dezimal-Schwellenwert"
L.cooldownDecimalsThresholdDesc = "Ab welchem Schwellenwert in Sekunden sollen Dezimalstellen angezeigt werden."
L.cooldownTextScale = "Abklingzeit Text Maßstab"
L.growthDirection = "Richtung der Symbole"
L.aurasOnYou = "Auren auf Dir"
L.aurasOnYouDesc = "Passe die Symbole für Auren auf Dir an.\n\n"
L.aurasOnAnother = "Auren auf anderen"
L.aurasOnAnotherDesc = "Wählen einen bestimmten Spieler und passe die Symbole for Auren auf diesem an.\n\n"
L.chooseAPlayer = "Spieler wählen"
L.theOtherTank = "Automatisch einen Tank finden"
L.theOtherTankDesc = "Boss Debuffs auf dem ersten Tank in Deiner Gruppe außer Dir anzeigen. (Aktuell: %s)"
L.onlyWhenYouAreTank = "Nur wenn Du auch ein Tank bist anzeigen"
L.playerInYourGroup = "Ein Spieler in Deiner Gruppe"
L.tankIndicator = "Tank Indikator"
L.maxIcons = "Maximale Symbolanzahl"
L.maxIconsDesc = "Die maximale Anzahl der angezeigten Symbole."
L.aurasHelpTip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBigWigs: Du kannst jetzt Deine Boss Debuffs als Symbole sehen, oder sogar die Boss Debuffs eines anderen Spielers (z.B. eines Tanks)."

L.aurasTestAnchorText = "Spieler\nAuren"
L.aurasTestTankAnchorText = "Tank\nAuren"

L.auraSounds = "Auren Sounds"
L.addAuraSpell = "Zauber hinzufügen"
L.addAuraSpellDesc = "Zauber können mit ihren Namen hinzugefügt werden, aber die Nutzung der Zauber-ID aus but it is always best to use the spell ID from logs."
L.invalidSpell = "Ungültiger Zauber"
L.bossDebuffsOnYou = "Boss Debuffs auf Dir"
L.bossDebuffsOnTank = "Boss Debuffs auf Tank"
L.showCountText = "Stapel anzeigen"
L.cooldownText = "Abklingzeitdauer"
L.countText = "Anwendungen"
L.target = "Ziel"
L.myself = "Ich"
L.trigger = "Auslöser"
L.remove = "Entfernen"
L.throttle = "Drosseln"
L.throttleDesc = "Legt fest, wie regelmäßig (in Sekunden) dieser Sound zwischen dem Auslösen der Aura gespielt werden darf. Bei Eingabe von 0 wird der Sound bei jedem Auslösen der Aura gespielt."
L.auraSoundTankDesc = "Erkennt Auren auf dem ersten Spieler in der Gruppe neben Dir mit der Tank-Rolle. (Aktuell: %s)"
L.onlyPlayWhenYouAreTank = "Nur abspielen wenn Du ebenfalls ein Tank bist"
L.onlyPlayWhenYouAreTankDesc = "Durch die Aktivierung dieser Option wird der Sound nur abgespielt, wenn Du und das Ziel die Rolle \"Schutz\" haben."
L.boss = "Boss"
L.auraSoundBossDesc = "Erkennt Auren auf jeglichen Einheiten, welche im Bossfenster im Kampf angezeigt werden."
L.enemy = "Gegner"
L.auraSoundEnemyDesc = "Erkennt Auren auf sichtbaren Namensplaketten (Gegnerische Namensplaketten müssen aktiviert sein). Es kann nicht zwischen freundlichen und feindlichen Namensplaketten unterschieden werden."
L.confirmRemoveAuraSound = "Bist Du sicher, dass der Auren Sound für |cfffed000%s|r (%d) entfernt werden soll?"

-----------------------------------------------------------------------
-- AutoReply.lua
--

L.autoReply = "Automatisch antworten"
L.autoReplyDesc = "Automatisch auf Flüsternachrichten antworten, wenn ich mich in einem Bosskampf befinde."
L.responseType = "Antwortart"
L.autoReplyFinalReply = "Auch flüstern wenn ich den Kampf verlassen habe"
L.guildAndFriends = "Gilde & Freunde"
L.everyoneElse = "Jeden"

L.autoReplyBasic = "Ich befinde mich in einem Bosskampf."
L.autoReplyNormal = "Ich kämpfe gerade gegen '%s'."
L.autoReplyAdvanced = "Ich kämpfe gerade gegen '%s' (%s) und %d/%d Spieler sind noch am Leben."
L.autoReplyExtreme = "Ich kämpfe gerade gegen '%s' (%s) und %d/%d Spieler sind noch am Leben: %s"

L.autoReplyLeftCombatBasic = "Ich befinde mich nicht mehr im Bosskampf."
L.autoReplyLeftCombatNormalWin = "Ich habe gegen '%s' gewonnen."
L.autoReplyLeftCombatNormalWipe = "Ich habe gegen '%s' verloren."
L.autoReplyLeftCombatAdvancedWin = "Ich habe gegen '%s' gewonnen und %d/%d Spieler waren noch am leben."
L.autoReplyLeftCombatAdvancedWipe = "Ich habe gegen '%s' verloren bei: %s"

-----------------------------------------------------------------------
-- Bars.lua
--

L.bars = "Leisten"
L.style = "Stil"
L.bigWigsBarStyleName_Default = "Standard"
L.bigWigsBarStyleName_Blizzard = "Blizzard"
L.testBarsBtn = "Testleiste erstellen"
L.testBarsBtn_desc = "Erstellt eine Leiste zum Testen der aktuellen Einstellungen an."

L.toggleAnchorsBtnShow = "Anker einblenden"
L.toggleAnchorsBtnHide = "Anker ausblenden"
L.toggleAnchorsBtnHide_desc = "Blendet alle Ankerpunkte aus und fixiert alle Anzeigen."
L.toggleBarsAnchorsBtnShow_desc = "Zeigt alle Bewegungs-Anker zum Bewegen der Leisten."

L.emphasizeAt = "Hervorheben bei... (Sekunden)"
L.growingUpwards = "Nach oben erweitern"
L.growingUpwardsDesc = "Legt fest, ob die Leisten aufwärts oder abwärts vom Ankerpunkt angezeigt werden."
L.texture = "Textur"
L.emphasize = L.EMPHASIZE

L.enable = "Aktiviert"
L.move = "Bewegen"
L.moveDesc = "Bewegt ablaufende Leisten zum ablaufenden Anker. Ist diese Option nicht aktiv, werden ablaufende Leisten lediglich in Größe und Farbe geändert."
L.moveAt = "Bewegen bei... (Sekunden)"
L.normalBars = "Normale Leisten"
L.expiringBars = "Ablaufende Leisten"
L.expiringBarsDesc = "Wenn eine normale Leiste bald abläuft, wird diese zu einer ablaufenden Leiste. Ablaufende Leisten können an einen separaten Anker bewegt werden und Größe sowie Farbe ändern, um Aufmerksamkeit zu erregen."
L.align = "Ausrichtung"
L.alignText = "Textausrichtung"
L.alignTime = "Zeitausrichtung"
L.time = "Zeit"
L.timeDesc = "Bestimmt, ob die verbleibende Zeit auf den Leisten angezeigt wird."
L.textDesc = "Text in den Leisten anzeigen oder verstecken."
L.icon = "Symbol"
L.iconDesc = "Zeigt oder versteckt die Symbole auf den Leisten."
L.iconPosition = "Symbolposition"
L.iconPositionDesc = "Wähle, wo sich das Symbol auf der Leiste befinden soll."
L.iconTooltip = "Symbol Tooltip"
L.iconTooltipDesc = "Zeigt beim Überfahren des Symbols mit der Maus einen Tooltip mit Informationen zur Bossfähigkeit."
L.detachedIcon = "Symbol lösen"
L.iconOffset = "Symbolversatz"
L.iconWidthOffset = "Symbol Breitenversatz"
L.barHeightOffset = "Symbol Höhenversatz"
L.font = "Schriftart"
L.restart = "Neu starten"
L.restartDesc = "Startet ablaufende Leisten neu, sodass sie wieder mit einer vollen Leiste beginnen."
L.fill = "Füllen"
L.fillDesc = "Füllt die Leisten anstatt sie zu entleeren."
L.spacing = "Abstand"
L.spacingDesc = "Verändert den Abstand zwischen den Leisten."
L.visibleBarLimit = "Maximale Leistenanzahl"
L.visibleBarLimitDesc = "Legt die maximale Anzahl der Leisten fest, welche gleichzeitig angezeigt werden."
L.backgroundEmptyOnly = "Nur im leeren Bereich"
L.backgroundEmptyOnlyDesc = "Zeigt den Hintergrund nur im leeren Bereich der Leiste an um die Anzeige durch eine transparente Leistenfarbe zu verhindern."

L.localTimer = "Lokal"
L.timerFinished = "%s: Timer [%s] beendet."
L.customBarStarted = "Custombar '%s' wurde gestartet von %s Nutzer %s."
L.sendCustomBar = "Sende Custombar '%s' an BigWigs- und DBM-Nutzer."

L.requiresLeadOrAssist = "Diese Funktion benötigt Schlachtzugsleiter oder -assistent."
L.encounterRestricted = "Diese Funktion kann während des Bosskampfes nicht genutzt werden."
L.wrongCustomBarFormat = "Ungültiges Format. Beispiel: /raidbar 20 text"
L.wrongTime = "Ungültige Zeitangabe. <Zeit> kann eine Zahl in Sekunden, eine M:S Paarung, oder Mm sein. Beispiel: 5, 1:20 oder 2m."

L.wrongBreakFormat = "Muss zwischen 1 und 60 Minuten liegen. Beispiel: /break 5"
L.sendBreak = "Sende Pausentimer an BigWigs- und DBM-Nutzer."
L.breakStarted = "Pause wurde von %s-Nutzer %s gestartet."
L.breakStopped = "Pause wurde von %s abgebrochen."
L.breakBar = "Pause"
L.breakMinutes = "Pause endet in %d |4Minute:Minuten;!"
L.breakSeconds = "Pause endet in %d |4Sekunde:Sekunden;!"
L.breakFinished = "Die Pause ist vorbei!"

L.indicatorTitle = "Zauberunterstützungssymbole"
L.indicatorType_Deadly = "Tödlich"
L.indicatorType_Bleed = "Blutung"
L.indicatorType_Magic = "Magischer"
L.indicatorType_Dispels = "Bannungen"
L.indicatorType_Tank = "Tank"
L.indicatorType_Healer = "Heiler"
L.indicatorType_Damager = "Schaden"

L.spellIndicatorsPosition = "Position der Symbole"
L.spellIndicatorsPositionDesc = "Auswählen, wo an der Leiste die Symbole positioniert werden sollen."
L.spellIndicatorsOffset = "Versatz der Symbole"
L.spellIndicatorSize = "Größe der Symbole"
L.spellIndicatorSizeDropdown_Large1 = "Groß (1 Symbol)"
L.spellIndicatorSizeDropdown_Large2 = "Groß (2 Symbole)"
L.spellIndicatorSizeDropdown_Large3 = "Groß (3 Symbole)"
L.spellIndicatorSizeDropdown_Small4 = "Klein (4 Symbole)"
L.spellIndicatorSizeDropdown_Small2 = "Klein (2 Symbole)"

-----------------------------------------------------------------------
-- BossBlock.lua
--

L.bossBlock = "Boss Block"
L.bossBlockDesc = "Legt fest, was während einer Bossbegegnung blockiert wird.\n\n"
L.bossBlockAudioDesc = "Konfiguriert, welche Sounds während Bossbegegnungen stummgeschaltet werden.\n\nJede hier |cff808080ausgegraute|r Option wurde in den WoW Soundeinstellungen deaktiviert.\n\n"
L.movieBlocked = "Da Du diese Zwischensequenz bereits gesehen hast, wird sie übersprungen."
L.blockEmotes = "Hinweise in der Bildschirmmitte blockieren"
L.blockEmotesDesc = "Einige Bosse zeigen sehr lange und ungenaue Hinweise für spezielle Fähigkeiten an. BigWigs versucht kürzere und passendere Mitteilungen zu erstellen, die den Spielfluss weniger beeinflussen.\n\nHinweis: Bossmitteilungen werden weiterhin im Chat sichtbar sein und können dort gelesen werden."
L.blockMovies = "Wiederholte Filmsequenzen blockieren"
L.blockMoviesDesc = "Filmsequenzen aus Bossbegegnungen werden einmalig wiedergegeben (sodass jede angeschaut werden kann) und danach blockiert."
L.blockFollowerMission = "Popups der Anhänger blockieren"
L.blockFollowerMissionDesc = "Popups der Anhänger zeigen hauptsächlich abgeschlossene Missionen von Anhängern an.\n\nDa diese Popups während des Bosskampfes ablenken und das Interface überdecken können, sollten sie blockiert werden."
L.blockGuildChallenge = "Popups von Gildenherausforderungen blockieren"
L.blockGuildChallengeDesc = "Popups von Gildenherausforderungen zeigen hauptsächlich den Abschluss eines heroischen Dungeons oder des Herausforderungsmodus an.\n\nDa diese Popups während des Bosskampfes ablenken und das Interface überdecken können, sollten sie blockiert werden."
L.blockSpellErrors = "Hinweise zu fehlgeschlagenen Zaubern blockieren"
L.blockSpellErrorsDesc = "Nachrichten wie \"Fähigkeit noch nicht bereit\", welche normalerweise oben auf dem Bildschirm auftauchen, werden blockiert."
L.blockZoneChanges = "Zonenwechsel Nachrichten blockieren"
L.blockZoneChangesDesc = "Die Nachrichten in der oberen Mitte des Bildschirms wenn eine neue Zone betreten wird wie '|cFF33FF99Sturmwind|r' oder '|cFF33FF99Orgrimmar|r' werden blockiert."
L.audio = "Audio"
L.music = "Musik"
L.ambience = "Umgebungsgeräusche"
L.sfx = "Soundeffekte"
L.errorSpeech = "Audiofehlermeldungen"
L.disableMusic = "Musik stummschalten (empfohlen)"
L.disableAmbience = "Umgebungsgeräusche stummschalten (empfohlen)"
L.disableSfx = "Soundeffekte stummschalten (nicht empfohlen)"
L.disableErrorSpeech = "Audiofehlermeldungen stummschalten (empfohlen)"
L.disableAudioDesc = "Die Option '%s' im WoW Soundmenü wird deaktiviert und erst nach dem Bosskampf wieder aktiviert. Dies kann helfen sich auf die BigWigs Sounds zu konzentrieren."
L.blockTooltipQuests = "Questziele im Tooltip blockieren"
L.blockTooltipQuestsDesc = "Wenn zum Abschluss einer Quest ein Boss getötet werden muss, wird der Fortschritt normalerweise im MouseOver-Tooltip mit '0/1 abgeschlossen' angezeigt. Dieser Fortschritt wird im Kampf versteckt, damit der Tooltip nicht zu groß wird."
L.blockObjectiveTracker = "Questverfolgung ausblenden"
L.blockObjectiveTrackerDesc = "Die Liste mit verfolgten Quests wird im Bosskampf ausgeblendet um Anzeigeplatz zu sparen.\n\nDies passiert NICHT in Mythic+ oder beim Verfolgen eines Erfolges."

L.blockTalkingHead = "'Sprechende Dialoge' NPC Popup verstecken"
L.blockTalkingHeadDesc = "Die 'Sprechenden Dialoge' sind Popup Dialogboxen, welche |cffff4411manchmal|r mit dem Kopf des NPCs und einem Chattext in der unteren Mitte des Bildschirms angezeigt werden, während ein NPC spricht.\n\nEs kann festgelegt werden, in welchen Instanztypen diese Dialoge blockiert werden.\n\n|cFF33FF99Bitte beachten:|r\n 1) Diese Funktion behält die NPC Stimme bei, sodass diese gehört werden kann.\n 2) Sicherheitshalber werden nur spezifische Dialoge blockiert. Spezielle oder einmalige Dialoge wie Einmal-Quests werden nicht blockiert."
L.blockTalkingHeadDungeons = "Normale & Heroische Dungeons"
L.blockTalkingHeadMythics = "Mythische & Mythisch+ Dungeons"
L.blockTalkingHeadRaids = "Schlachtzüge"
L.blockTalkingHeadTimewalking = "Zeitwanderung (Dungeons & Schlachtzüge)"
L.blockTalkingHeadScenarios = "Szenarien"
L.blockTalkingHeadDelves = "Tiefen"

L.redirectPopups = "Popup Banner als BigWigs Nachrichten ausgeben"
L.redirectPopupsDesc = "Popup Banner in der Mitte des Bildschirms wie das '|cFF33FF99Platz für Schatzkammer aufgewertet|r' Banner werden stattdessen als BigWigs Nachrichten angezeigt. Diese Banner können recht groß und lange Zeit angezeigt werden, was die Möglichkeit blockiert durch diese hindurch zu Klicken."
L.redirectPopupsColor = "Farbe der ausgegebenen Nachricht"
L.blockDungeonPopups = "Popup Banner in Instanzen blockieren"
L.blockDungeonPopupsDesc = "Die Popup Banner beim Betreten einer Instanz können sehr lange Texte enthalten. Die Aktivierung dieser Option blockiert diese komplett."
L.itemLevel = "Gegenstandsstufe %d"
L.newRespawnPoint = "Neuer Wiederbelebungspunkt"
L.playerLevel = "Stufe %d"

L.userNotifySfx = "Soundeffekte wurden von BossBlock deaktiviert, Aktivierung wird erzwungen."
L.userNotifyMusic = "Musik wurde von BossBlock deaktiviert, Aktivierung wird erzwungen."
L.userNotifyAmbience = "Umgebungsgeräusche wurden von BossBlock deaktiviert, Aktivierung wird erzwungen."
L.userNotifyErrorSpeech = "Audiofehlermeldungen wurden von BossBlock deaktiviert, Aktivierung wird erzwungen."

L.subzone_grand_bazaar = "Der Große Basar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "Der Hafen von Zandalar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "Östliches Transept" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "Farben"

L.text = "Text"
L.textShadow = "Textschatten"
L.expiring_normal = "Normal"
L.expiring = "Ablaufend"
L.emphasized = "Hervorgehoben"

L.resetColorsDesc = "Setzt die obenstehenden Farben auf ihre Ausgangswerte zurück."
L.resetAllColorsDesc = "Falls Du veränderte Farbeinstellungen für Bosse benutzt, wird dieser Button ALLE zurücksetzen, sodass erneut die hier festgelegten Farben verwendet werden."

L.red = "Rot"
L.redDesc = "Allgemeine Bosswarnungen."
L.blue = "Blau"
L.blueDesc = "Warnungen für Dinge welche Dich direkt betreffen wie Zauber auf Dir."
L.orange = "Orange"
L.yellow = "Gelb"
L.green = "Grün"
L.greenDesc = "Warnungen für positive Dinge wie ein von Dir entfernter Zauber."
L.cyan = "Cyan"
L.cyanDesc = "Warnungen für Statusänderungen im Bosskampf wie Phasenwechsel."
L.purple = "Violett"
L.purpleDesc = "Warnungen für tankspezifische Fähigkeiten wie ein stapelnder Tankdebuff."

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "Countdown-Text"
L.textCountdownDesc = "Zeige einen sichtbaren Zähler während eines Countdowns."
L.countdownColor = "Countdown-Farbe"
L.countdownVoice = "Countdown-Stimme"
L.countdownTest = "Countdown testen"
L.countdownAt = "Countdown ab... (Sekunden)"
L.countdownAt_desc = "Verbleibende Zeit einer Bossfähigkeit (in Sekunden) wählen, wenn der Countdown beginnt."
L.countdown = "Countdown"
L.countdownDesc = "Die Countdown Funktion besteht aus einem gesprochenen Audio-Countdown sowie einem visuellen Text-Coutdown. Sie ist selten standardmäßig aktiviert, aber kann für jede Bossfähigkeit in den jeweiligen Einstellungen der Bosse aktiviert werden."
L.countdownAudioHeader = "Gesprochener Audio-Countdown"
L.countdownTextHeader = "Visueller Text-Countdown"
L.resetCountdownDesc = "Setzt alle obigen Countdown Einstellungen auf ihre Standardwerte zurück."
L.resetAllCountdownDesc = "Wenn Du veränderte Countdowns für Bossbegegnungen gewählt hast, wird dieser Button ALLE zurücksetzen und die obigen Countdown Einstellungen auf ihre Standardwerte zurücksetzen."

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "InfoBox"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "Sendet die BigWigs-Ausgabe durch die normale BigWigs-Nachrichtenanzeige. Diese Anzeige unterstützt Symbole, Farben und kann 4 Nachrichten gleichzeitig anzeigen. Neuere Nachrichten werden größer und schrumpfen dann wieder schnell, um die Aufmerksamkeit dementsprechend zu lenken."
L.emphasizedSinkDescription = "Sendet Ausgaben dieses Addons durch BigWigs’ Anzeige für hervorgehobene Nachrichten. Diese Anzeige unterstützt Text und Farbe und kann nur eine Nachricht gleichzeitig anzeigen."
L.toggleMessagesAnchorsBtnShow_desc = "Zeigt alle Bewegungs-Anker zum Bewegen der Nachrichten."

L.testMessagesBtn = "Testnachricht erstellen"
L.testMessagesBtn_desc = "Erstellt eine Nachricht zum Testen der aktuellen Anzeigeeinstellungen."

L.bwEmphasized = "BigWigs Hervorgehoben"
L.messages = "Nachrichten"
L.emphasizedMessages = "Hervorgehobene Nachrichten"
L.emphasizedDesc = "Hervorgehobene Nachrichten dienen dazu die Aufmerksamkeit zu erregen, indem eine große Nachricht in der Bildschirmmitte angezeigt wird. Diese sind selten standardmäßig aktiviert, aber können für jegliche Bossfähigkeiten in den Einstellungen des jeweiligen Bosses aktiviert werden."
L.uppercase = "GROSSBUCHSTABEN"
L.uppercaseDesc = "Alle hervorgehobenen Nachrichten werden in GROSSBUCHSTABEN konvertiert."

L.useIcons = "Symbole verwenden"
L.useIconsDesc = "Zeigt Symbole neben Nachrichten an."
L.classColors = "Klassenfarben"
L.classColorsDesc = "Teilweise enthalten Nachrichten Spielernamen. Durch Aktivierung dieser Option werden die Namen in Ihrer Klassenfarbe angezeigt."
L.chatFrameMessages = "Chatfenster-Nachrichten"
L.chatFrameMessagesDesc = "Gibt alle BigWigs-Nachrichten im Standard-Chatfenster aus, zusätzlich zu der Einstellung unter 'Ausgabe'."
L.chatFrameChoice = "Chatfenster wählen"
L.chatFrame = "Chatfenster %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "Schriftgröße"
L.none = "Nichts"
L.thin = "Dünn"
L.thick = "Dick"
L.outline = "Kontur"
L.monochrome = "Monochrom"
L.monochromeDesc = "Schaltet den Monochrom-Filter an/aus, der die Schriftenkantenglättung entfernt."
L.fontColor = "Schriftfarbe"
L.slugRendering = "Slug Rendering"
L.slugRenderingDesc = "Schriftarten werden unter Nutzung der Slug Bibliothek gerendert. Dadurch können große Schriftarten teilweise schärfer dargestellt werden, aber es kann sich die Größe der Kontur ändern. |cFF33FF99Siehe sluglibrary.com für weitere Informationen.|r"

L.displayTime = "Anzeigedauer"
L.displayTimeDesc = "Bestimmt, wie lange (in Sekunden) Nachrichten angezeigt werden."
L.fadeTime = "Ausblendedauer"
L.fadeTimeDesc = "Bestimmt, wie lange (in Sekunden) das Ausblenden der Nachrichten dauert."

L.messagesOptInHeaderOff = "Boss-Mod Nachrichten 'Opt-in' Modus: Durch Aktivierung dieser Option werden die Nachrichten ALLER Bossmodule deaktiviert.\n\nEs ist nötig in jedem Modul händisch die gewünschten Nachrichten zu aktivieren.\n\n"
L.messagesOptInHeaderOn = "Boss-Mod Nachrichten 'Opt-in' Modus ist |cFF33FF99AKTIV|r. Um Boss-Mod Nachrichten zu sehen, muss in den Einstellungen einer spezifischen Bossfähigkeit die '|cFF33FF99Nachrichten|r' Option aktiviert werden.\n\n"
L.messagesOptInTitle = "Boss-Mod Nachrichten 'Opt-in' Modus"
L.messagesOptInWarning = "|cffff4411WARNUNG!|r\n\nDurch Aktivierung des 'Opt-in' Modus werden die Nachrichten ALLER Bossmodule deaktiviert. Zur Aktivierung müssen händisch in jeder gewünschten Bossfähigkeit die Nachrichten aktiviert werden.\n\nDas UI wird jetzt neu geladen, bist Du sicher?"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "Namensplaketten"
L.testNameplateIconBtn = "Testsymbol anzeigen"
L.testNameplateIconBtn_desc = "Erstellt ein Testsymbol zum Testen der aktuellen Symboleinstellungen an der anvisierten Namensplakette."
L.testNameplateTextBtn = "Testtext anzeigen"
L.testNameplateTextBtn_desc = "Erstellt einen Testtext zum Testen der aktuellen Texteinstellungen an der anvisierten Namensplakette."
L.stopTestNameplateBtn = "Tests stoppen"
L.stopTestNameplateBtn_desc = "Stoppt die Symbol- und Texttests an den Namensplaketten."
L.noNameplateTestTarget = "Es muss ein feindliches angreifbares Ziel zum Testen der Namensplaketten-Funktionen anvisiert werden."
L.anchoring = "Verankerung"
L.growStartPosition = "Startposition der Symbole"
L.growStartPositionDesc = "Die Startposition für das erste Symbol."
L.growDirection = "Richtung der Symbole"
L.growDirectionDesc = "Die Richtung in welche die Symbole von der Startposition wachsen."
L.iconSpacingDesc = "Abstand zwischen den Symbolen ändern."
L.nameplateIconSettings = "Symboleinstellungen"
L.keepAspectRatio = "Seitenverhältnis beibehalten"
L.keepAspectRatioDesc = "Behält das Seitenverhältnis des Symbols 1:1 bei, anstatt es in den Rahmen passend zu Strecken."
L.iconColor = "Symbolfarbe"
L.iconColorDesc = "Ändert die Farbe der Symboltextur."
L.desaturate = "Entsättigen"
L.desaturateDesc = "Entsättigt die Symboltextur."
L.zoom = "Zoom"
L.zoomDesc = "Zoomt die Symboltextur."
L.showBorder = "Rand anzeigen"
L.showBorderDesc = "Zeigt einen Rand um das Symbol."
L.border = "Rand"
L.borderColor = "Randfarbe"
L.borderSize = "Randgröße"
L.borderOffset = "Randversatz"
L.borderName = "Randname"
L.borderDispelColor = "Randfarbe abhängig von Banntyp"
L.showNumbers = "Zahlen anzeigen"
L.showNumbersDesc = "Zeigt Zahlen auf dem Symbol an."
L.cooldown = "Abklingzeit"
L.cooldownEmphasizeHeader = "Standardmäßig ist Hervorheben deaktiviert (0 Sekunden). Ein Wert von 1 Sekunde oder höher aktiviert Hervorheben. Dies ermöglicht eine andere Textfarbe und Textgröße für diese Zahlen festzulegen."
L.showCooldownSwipe = "Zirkel anzeigen"
L.showCooldownSwipeDesc = "Zeigt einen Zirkel auf der Abklingzeit, wenn diese aktiv ist."
L.showCooldownEdge = "Kante hervorheben"
L.showCooldownEdgeDesc = "Hebt die Kante des Zirkels auf der Abklingzeit hervor, wenn diese aktiv ist."
L.inverse = "Invertieren"
L.inverseSwipeDesc = "Invertiert die Abklingzeit Animationen."
L.glow = "Leuchten"
L.enableExpireGlow = "Aktiviere Leuchten beim Ablaufen"
L.enableExpireGlowDesc = "Zeigt ein Leuchten um das Symbol wenn die Abklingzeit abgelaufen ist."
L.glowColor = "Leuchtfarbe"
L.glowType = "Leuchttyp"
L.glowTypeDesc = "Ändert den Leuchttyp der um das Symbol angezeigt wird."
L.nameplateTextSettings = "Texteinstellungen"
L.fixate_test = "Fixierung Test" -- Text that displays to test on the frame
L.glowAt = "Leuchten beginnen (Sekunden)"
L.glowAt_desc = "Legt fest, bei welcher verbleibenden Abklingzeit in Sekunden das Leuchten beginnt."
L.offsetX = "X-Versatz"
L.offsetY = "Y-Versatz"
L.headerIconSizeTarget = "Symbolgröße des aktuellen Ziels"
L.headerIconSizeOthers = "Symbolgröße aller anderen Ziele"
L.headerIconPositionTarget = "Symbolposition des aktuellen Ziels"
L.headerIconPositionOthers = "Symbolposition der anderen Ziele"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "Pixel-Leuchten"
L.autocastGlow = "Autozauber-Leuchten"
L.buttonGlow = "Button-Leuchten"
L.procGlow = "Proc-Leuchten"
L.speed = "Geschwindigkeit"
L.animation_speed_desc = "Die Geschwindigkeit der Leuchtanimation."
L.lines = "Linien"
L.lines_glow_desc = "Die Anzahl der Linien in der Leuchtanimation."
L.intensity = "Intensität"
L.intensity_glow_desc = "Die Intensität des Leuchteffektes, höher bedeutet mehr Funken."
L.length = "Länge"
L.length_glow_desc = "Die Länge der Linien in der Leuchtanimation."
L.thickness = "Dicke"
L.thickness_glow_desc = "Die Dicke der Linien in der Leuchtanimation."
L.scale = "Maßstab"
L.scale_glow_desc = "Der Maßstab der Funken in der Animation."
L.startAnimation = "Startanimation"
L.startAnimation_glow_desc = "Dieses Leuchten hat eine Startanimation, dies aktiviert/deaktiviert diese Animation."

L.nameplateOptInHeaderOff = "\n\n\n\nBoss-Mod Namensplaketten 'Opt-in' Modus: Durch Aktivierung dieser Option werden die Namensplaketten ALLER Bossmodule deaktiviert.\n\nEs ist nötig in jedem Modul händisch die gewünschten Namensplaketten zu aktivieren.\n\n"
L.nameplateOptInHeaderOn = "\n\n\n\nBoss-Mod Namensplaketten 'Opt-in' Modus ist |cFF33FF99AKTIV|r. Um Boss-Mod Namensplaketten zu sehen, muss in den Einstellungen einer spezifischen Bossfähigkeit die '|cFF33FF99Namensplaketten|r' Option aktiviert werden.\n\n"
L.nameplateOptInTitle = "Boss-Mod Namensplaketten 'Opt-in' Modus"
L.nameplateOptInWarning = "|cffff4411WARNUNG!|r\n\nDurch Aktivierung des 'Opt-in' Modus werden die Namensplaketten ALLER Bossmodule deaktiviert. Zur Aktivierung müssen händisch in jeder gewünschten Bossfähigkeit die Namensplaketten aktiviert werden.\n\nDas UI wird jetzt neu geladen, bist Du sicher?"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "Eigene Näherungsanzeige"
L.proximityTitle = "%d m / %d Spieler"
L.proximity_name = "Nähe"
L.soundDelay = "Soundverzögerung"
L.soundDelayDesc = "Gibt an, wie lange BigWigs zwischen den Soundwiederholungen wartet, wenn jemand zu nahe steht."

L.close = "Schließen"
L.closeProximityDesc = "Schließt die Anzeige naher Spieler.\n\nFalls Du die Anzeige für alle Bosse deaktivieren willst, musst Du die Option 'Nähe' seperat in den jeweiligen Bossmodulen ausschalten."
L.lock = "Fixieren"
L.lockDesc = "Fixiert die Anzeige und verhindert weiteres Verschieben und Anpassen der Größe."
L.title = "Titel"
L.titleDesc = "Zeigt oder versteckt den Titel der Anzeige."
L.background = "Hintergrund"
L.backgroundDesc = "Zeigt oder versteckt den Hintergrund der Anzeige."
L.toggleSound = "Sound an/aus"
L.toggleSoundDesc = "Schaltet den Sound ein oder aus, der gespielt wird, wenn Du zu nahe an einem anderen Spieler stehst."
L.soundButton = "Sound-Button"
L.soundButtonDesc = "Zeigt oder versteckt den Sound-Button."
L.closeButton = "Schließen-Button"
L.closeButtonDesc = "Zeigt oder versteckt den Schließen-Button."
L.showHide = "Zeigen/Verstecken"
L.abilityName = "Fähigkeitsname"
L.abilityNameDesc = "Zeigt oder versteckt den Fähigkeitsnamen über dem Fenster."
L.tooltip = "Tooltip"
L.tooltipDesc = "Zeigt oder versteckt den Zaubertooltip, wenn die Näheanzeige direkt an eine Bossfähigkeit gebunden ist."

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "Countdowntyp"
L.combatLog = "Automatische Kampfaufzeichnung"
L.combatLogDesc = "Startet automatisch die Aufzeichnung des Kampfes, wenn ein Pull-Timer gestartet wurde und beendet die Aufzeichnung, wenn der Bosskampf endet."

L.pull = "Pull"
L.engageSoundTitle = "Spiele  einen Sound ab, sobald ein Bosskampf beginnt"
L.pullStartedSoundTitle = "Spiele einen Sound ab, sobald ein Pull-Timer gestartet wurde"
L.pullStartedMessageTitle = "Eine Nachricht anzeigen, sobald ein Pull-Timer gestartet wurde"
L.pullFinishedSoundTitle = "Spiele einen Sound ab, sobald ein Pull-Timer abgelaufen ist"
L.pullStartedBy = "Pull-Timer gestartet von %s."
L.pullStopped = "Pull-Timer von %s abgebrochen."
L.pullStoppedCombat = "Pull-Timer wurde abgebrochen, weil Du einen Kampf begonnen hast."
L.pullIn = "Pull in %d Sek."
L.sendPull = "Sendet einen Pull-Timer an die Gruppe."
L.wrongPullFormat = "Ungültiger Pull-Timer. Ein korrektes Beispiel ist: /pull 5"
L.countdownBegins = "Countdown starten"
L.countdownBegins_desc = "Verbleibende Zeit des Pulltimers (in Sekunden) wählen, wenn der Countdown beginnt."
L.pullExplainer = "\n|cFF33FF99/pull|r startet einen normalen Pulltimer.\n|cFF33FF99/pull 7|r startet einen 7-sekündigen Pulltimer, es kann jede Zahl verwendet werden.\nAlternativ kann unten auch eine Tastenbelegung festgelegt werden.\n\n"
L.pullKeybindingDesc = "Tastenbelegung für den Start eines Pulltimers wählen."

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "Symbole"
L.raidIconsDescription = "Einige Begegnungen schließen Elemente wie 'Bombenfähigkeiten' ein, die einen bestimmten Spieler zum Ziel haben, ihn verfolgen oder er ist in sonst einer Art und Weise interessant. Hier kannst du bestimmen, welche Schlachtzugs-Symbole benutzt werden sollen, um die Spieler zu markieren.\n\nFalls nur ein Symbol benötigt wird, wird nur das erste benutzt. Ein Symbol wird niemals für zwei verschiedene Fähigkeiten innerhalb einer Begegnung benutzt.\n\n|cffff4411Beachte, dass ein manuell markierter Spieler von BigWigs nicht ummarkiert wird.|r"
L.primary = "Erstes Symbol"
L.primaryDesc = "Das erste Schlachtzugssymbol, das verwendet wird."
L.secondary = "Zweites Symbol"
L.secondaryDesc = "Das zweite Schlachtzugssymbol, das verwendet wird."

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "Sounds"
L.soundsDesc = "BigWigs nutzt den 'Haupt'-Soundkanal um die Sounds wiederzugeben. Wenn die Sounds zu leise oder zu laut sind, kann dies in den WoW Soundoptionen mit dem Schieberegler 'Gesamtlautstärke' angepasst werden.\n\nFolgend können global die verschiedenen Sounds für spezifische Aktionen konfiguriert, oder zum Deaktivieren auf 'None' gesetzt werden. Wenn der Sound einer spezifischen Bossfähigkeit geändert werden soll, kann dies in den Einstellungen der Bossbegegnung eingestellt werden.\n\n"
L.oldSounds = "Alte Sounds"

L.Alarm = "Alarm"
L.Info = "Info"
L.Alert = "Alarmruf"
L.Long = "Lang"
L.Warning = "Warnung"
L.onyou = "Ein Zauber, Stärkungs- oder Schwächungszauber ist auf Dir"
L.underyou = "Du musst aus einem Zauber unter Dir herauslaufen"
L.privateaura = "Immer wenn eine 'Private Aura' auf Dir ist"

L.customSoundDesc = "Den speziell gewählten Sound anstatt des vom Modul bereitgestellten abspielen."
L.resetSoundDesc = "Setzt die obigen Sounds auf ihren Standard zurück."
L.resetAllCustomSound = "Wenn Du Sounds für Bossbegegnungen geändert hast, werden diese ALLE über diese Schaltfläche zurückgesetzt, sodass stattdessen die hier gewählten genutzt werden."
L.soundResetPrint = "Das Modul '|cFF436EEE%s|r' nutzt einen benutzerdefinierten Sound namens '|cFF436EEE%s|r' welcher nicht mehr existiert. Zurücksetzen auf Standard erfolgt."

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "Boss-Statistiken"
L.bossStatsDescription = "Aufzeichnung verschiedener Boss-bezogener Statistiken wie die Anzahl der Siege, die Anzahl der Niederlagen, das Datum des ersten Sieges und der schnellste Sieg. Diese Statistiken können, falls vorhanden, in der Konfiguration der einzelnen Bosse eingesehen werden. Andernfalls werden diese ausgeblendet."
L.createTimeBar = "Bestzeittimer anzeigen"
L.bestTimeBar = "Bestzeit"
L.healthPrint = "Gesundheit: %s."
L.healthFormat = "%s (%.1f%%)"
L.chatMessages = "Chatnachrichten"
L.newFastestVictoryOption = "Neuer schnellster Sieg"
L.victoryOption = "Du warst erfolgreich"
L.defeatOption = "Du wurdest besiegt"
L.bossHealthOption = "Bossgesundheit"
L.bossVictoryPrint = "Du hast '%s' nach %s besiegt." -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "Du wurdest von '%s' nach %s besiegt." -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "Neuer schnellster Sieg: (-%s)" -- New fastest victory: (-COMBAT_DURATION)

-----------------------------------------------------------------------
-- Timeline.lua
--

L.timeline = "Zeitlinie"
L.blizzTimelineSettings = "Blizzard Zeitlinie Einstellungen"
L.blizzTimelineSettingsNote = "|cffff4411Diese Optionen spiegeln lediglich die Blizzard Einstellungen und sind zum Komfort hier aufgeführt.|r"
L.enableBlizzTimeline = "Blizz Zeitlinie aktivieren"
L.enableBlizzTimelineDesc = "Diese Option zeigt alle Boss Timer in der Blizzard Zeitlinie."
L.show_bars = "Zeige Leisten von"
L.bigwigsEnhancedTimers = "Erweiterte BigWigs Timer als BigWigs Leisten anzeigen |cFF33FF99(empfohlen)|r"
L.blizzBasicAsBars = "Blizzard Standardtimer als BigWigs Leisten anzeigen"
L.blizzBasicAsBlizzTimeline = "Blizzard Standardtimer in der Blizzard Zeitlinie anzeigen"
L.developerMode = "Entwicklermodus"
L.enhancedModeWarning = "WARNUNG!\n\nDie Deaktivierung des erweiterten Modus deaktiviert viele BigWigs Funktionen, inklusive:\n\nLeistenfarben, Zauberumbenennung, Timer, angepasster Sound/Stimme, Countdowns, Leisten an/aus, Extra Nachrichten, etc."
L.blizzTimelineEnhancedWarning = "WARNUNG!\n\nDie Blizzard Zeitlinie unterstützt nicht die erweiterten BigWigs Funktionen. Es werden KEINE umbenannten Zauber angezeigt und die Timer sind ungenau.\n\nSoll diese trotzdem aktiviert werden?"

-----------------------------------------------------------------------
-- Victory.lua
--

L.Victory = "Sieg"
L.victoryHeader = "Konfiguriert die Aktionen, die nach einem erfolgreichen Bosskampf stattfinden."
L.victorySound = "Spiele einen Sieges-Sound"
L.victoryMessages = "Nachrichten nach Sieg über einen Boss zeigen"
L.victoryMessageBigWigs = "Die Mitteilung von BigWigs anzeigen"
L.victoryMessageBigWigsDesc = "Die Mitteilung von BigWigs ist eine einfache \"Boss wurde besiegt\" Mitteilung."
L.victoryMessageBlizzard = "Die Blizzard-Mitteilung anzeigen"
L.victoryMessageBlizzardDesc = "Die Blizzard-Mitteilung ist eine sehr große \"Boss wurde besiegt\" Animation in der Mitte deines Bildschirms."
L.defeated = "%s wurde besiegt!"

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "Niederlage"
L.wipeSoundTitle = "Spiele bei einer Niederlage einen Sound ab"
L.respawn = "Erneutes Erscheinen"
L.showRespawnBar = "Erneutes-Erscheinen-Leiste anzeigen"
L.showRespawnBarDesc = "Zeigt nach einer Niederlage eine Leiste mit der Zeit bis zum erneuten Erscheinen des Bosses an."
