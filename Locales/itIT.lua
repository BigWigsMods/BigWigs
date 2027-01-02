local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "itIT")
if not L then return end

--L.tempRenameFeat = "You can now |cFF436EEErename|r any boss ability by opening its advanced settings (>>) and clicking the renames tab."

-- API.lua
L.showAddonBar = "L'addon '|cFF436EEE%s|r' ha creato la barra '%s'."
L.requestAddonProfile = "L' addon '|cFF436EEE%s|r' ha realizzato una copia della stringa da esportare per il tuo profilo chiamata |cFF33FF99'%s'|r."
L.shortMinutesAndSeconds = "%d Min %d Sec" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d Sec" -- 28 Seconds
L.shortSubTenSeconds = "%.1f Sec" -- 3.2 Seconds
L.accept = "Accetta"
L.cancel = "Annulla"
L.confirm_profile_swap = "L' addon |cFF436EEE\"%s\"|r vuole cambiare automaticamente il tuo profilo di BigWigs in un altro profilo chiamato:\n\n|cFF33FF99\"%s\"|r\n\nSei sicuro di volerlo fare?"

-- Core.lua
L.berserk = "Infuriato"
L.berserk_desc = "Visualizza un timer e un avviso quando il boss si infurierà."
L.altpower = "Visualizza Potere Alternativo"
L.altpower_desc = "Mostra la finestra del Potere Alternativo, che mostra l'ammontare di Potere Alternativo che ogni membro del gruppo ha."
L.infobox = "Riquadro informazioni"
L.infobox_desc = "Mostra un riquadro con informazioni sul combattimento."
L.stages = "Fasi"
L.stages_desc = "Abilita le funzioni relative alle varie fasi del boss come per esempio avvisi di cambio di fase, barre della durata della fase, ecc."
L.warmup = "Pre-ingaggio"
L.warmup_desc = "Conto alla rovescia per l'inizio del combattimento con il boss."
L.proximity = "Monitor di Prossimità"
L.proximity_desc = "Visualizza il monitor di prossimità al momento opportuno durante il combattimento, con i giocatori che stanno troppo vicino a te."
L.adds = "Adds"
L.adds_desc = "Abilita le varie funzioni relative agli add che usciranno durante il boss."
L.health = "Salute"
L.health_desc = "Abilita le funzioni per visualizzare le varie informazioni che riguardano la Salute durante l'incontro col boss"
L.energy = "Energia"
L.energy_desc = "Abilita le funzioni per visualizzare informazioni sui vari livelli di energia durante l'incontro col boss."
--L.flight = "Flight Timer"
--L.flight_desc = "Show how long a flight will take."

L.already_registered = "|cffff0000ATTENZIONE:|r |cff00ff00%s|r (|cffffff00%s|r) esiste già come modulo di BigWigs, ma qualcosa sta cercando di caricarlo di nuovo. Questo solitamente significa che hai due copie di questo modulo nella cartella addons a causa di qualche aggiornamento sbagliato. È consigliabile reinstallare BigWigs cancellando tutte le cartelle BigWigs."

-- Loader / Options.lua
L.okay = "OK"
L.officialRelease = "Stai usando una versione ufficiale di BigWigs %s (%s)."
L.alphaRelease = "Stai usando una VERSIONE ALPHA di BigWigs %s (%s)."
L.sourceCheckout = "Stai usando una versione di BigWigs %s presa direttamente dal repository."
L.littlewigsOfficialRelease = "Stai usando una versione ufficiale di LittleWigs (%s)."
L.littlewigsAlphaRelease = "Stai usando una VERSIONE ALPHA di LittleWigs (%s)."
L.littlewigsSourceCheckout = "Stai usando una versione di LittleWigs presa direttamente dal repository."
L.guildRelease = "Stai utilizzando la versione %d di BigWigs creata per la tua Gilda, basata sulla versione %d dell'addon ufficiale."
L.getNewRelease = "BigWigs non è aggiornato (/bwv) ma puoi farlo semplicemente usando CurseForge Client. In alternativa puoi aggiornarlo manualmente da curseforge.com o addons.wago.io."
L.warnTwoReleases = "BigWigs è indietro di due versioni! La tua versione può avere dei bug, funzioni mancanti, o timer sbagliati. Ti consigliamo di aggiornare."
L.warnSeveralReleases = "|cffff0000BigWigs è vecchio di %d versioni!! Ti consigliamo FORTEMENTE di aggiornare per evitare problemi di sincronizzazione con gli altri giocatori!|r"
L.warnOldBase = "Stai utilizzando una versione di BigWigs per la gilda (%d), ma la tua versione base (%d) è vecchia di %d versioni. Potrebbe avere dei problemi."

L.tooltipHint = "|cffeda55fClic-Destro|r per aprire le Opzioni."
L.activeBossModules = "Moduli dei Combattimenti Attivi:"

L.oldVersionsInGroup = "Hai giocatori nel tuo gruppo con |cffff0000versioni vecchie|r di BigWigs. Puoi avere maggiori dettagli scrivendo /bwv."
L.upToDate = "Aggiornati:"
L.outOfDate = "Obsoleti:"
L.dbmUsers = "Utilizzatori DBM:"
L.noBossMod = "Nessun Boss mod:"
L.offline = "Disconnesso"

L.missingAddOnPopup = "L'addon |cFF436EEE%s|r è mancante!"
L.missingAddOnRaidWarning = "L'addon |cFF436EEE%s|r è mancante! Nessun timer sarà visualizzato in questa zona!"
L.outOfDateAddOnPopup = "L'addon |cFF436EEE%s|r non è aggiornato!"
L.outOfDateAddOnRaidWarning = "L'addon |cFF436EEE%s|r non è aggiornato! Tu hai v%d.%d.%d ma il piu recente è v%d.%d.%d!"
L.disabledAddOn = "L'addon |cFF436EEE%s|r è disattivato, i timer non saranno mostrati."
L.removeAddOn = "Per favore rimuovi '|cFF436EEE%s|r' perché è stato rimpiazzato da '|cFF436EEE%s|r'."
L.outOfDateContentPopup = "WARNING!\nHai aggiornato |cFF436EEE%s|r ma devi anche aggiornare l'addon principale|cFF436EEEBigWigs|r.\nIgnorando questo poterà a funzionalità anomala e non funzionante."
L.outOfDateContentRaidWarning = "|cFF436EEE%s|r richiede la versione %d dell' addon principale |cFF436EEEBigWigs|r per funzionare correttamente, tu hai la versione %d installata attualmente."
L.addOnLoadFailedWithReason = "BigWigs ha fallito di caricare l'addon |cFF436EEE%s|r per %q. Digli ai devs di BigWigs!"
L.addOnLoadFailedUnknownError = "BigWigs ha trovato un errore quando cercava di caricare l'addon |cFF436EEE%s|r. Digli ai devs di BigWigs!"
L.newFeatures = "Nuove funzioni di BigWigs:"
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
--L.forever = "Forever" -- WoW Forever
L.littleWigsExtras = {
	["LittleWigs_Delves"] = "Scorribande",
	["LittleWigs_CurrentSeason"] = "Stagione attuale",
}
L.dayNamesShort = {
	"DOM", -- Sunday
	"LUN", -- Monday
	"MAR", -- Tuesday
	"MER", -- Wednesday
	"GIO", -- Thursday
	"VEN", -- Friday
	"SAB", -- Saturday
}
L.dayNames = {
	"Domenica",
	"Lunedì",
	"Martedì",
    "Mercoledì",
	"Giovedì",
	"Venerdì",
	"Sabato",
}
L.monthNames = {
	"Gennaio",
	"Febbraio",
	"Marzo",
	"Aprile",
	"Maggio",
	"Giugno",
	"Luglio",
	"Agosto",
	"Settembre",
	"Ottobre",
	"Novembere",
	"Dicembre",
}
L.dateFormat = "%s %d %s %d" -- Date format: "Monday 1 January 2025"

-- Media.lua (These are the names of the sounds in the dropdown list in the "sounds" section)
L.Beware = "Attenti! (Algalon)"
L.FlagTaken = "Bandiera catturata (PvP)"
L.Destruction = "Distruzione (Kil'jaeden)"
L.RunAway = "Scappa ragazzina, scappa!!! (Lupo Cattivo)"
L.spell_on_you = "BigWigs: Abilità su di te"
L.spell_under_you = "BigWigs: Abilità sotto di te"
L.simple_no_voice = "Simple (Senza Voce)"

-- Options.lua
L.options = "Opzioni"
L.optionsKey = "ID: %s" -- L'ID che i messaggi/barre/opzioni useranno
L.raidBosses = "Boss delle Incursioni"
L.dungeonBosses = "Boss delle Spedizioni"
L.introduction = "Benvenuto in BigWigs, dove imposti i combattimenti dei boss. Allacciati le cinture, Prendi le patatine e goditi il viaggio. Non mangia i tuoi bambini, ma ti aiuta a preparare i nuovi boss in modo completo per le tue incursioni."
L.sound = "Suono"
L.minimapIcon = "Icona MiniMappa"
L.minimapToggle = "Visualizza/Nasconde l'icona di BigWigs nella minimappa."
L.compartmentMenu = "No Icona menu addon"
L.compartmentMenu_desc = "Disattivando quest'opzione farà in modo che BigWigs figurerà nella zona addon del menu. Consigliamo di lasciare quest'opzione abilitata."
L.configure = "Configura"
L.resetPositions = "Ripristina le Posizioni"
L.selectEncounter = "Seleziona il Combattimento"
--L.primary_aura_spellId = "Primary spell ID: %d"
--L.secondary_aura_spellIds = "Secondary spell ID(s): %s"
--L.auraDispelType = "Dispel type: %s"
L.auraDispel_magic = "Magia"
L.auraDispel_curse = "Maledizione"
L.auraDispel_disease = "Malattia"
L.auraDispel_poison = "Veleno"
L.auraDispel_bleed = "Sanguinamento"
--L.auraMechanic = "Mechanic: %s"
L.auraMechanic_charmed = "Ammaliato"
L.auraMechanic_disoriented = "Disorientato"
L.auraMechanic_disarmed = "Disarmato"
L.auraMechanic_distracted = "Distratto"
L.auraMechanic_fleeing = "In fuga"
L.auraMechanic_knockbacked = "Respinto"
L.auraMechanic_rooted = "Immobilizzato"
L.auraMechanic_slowed = "Rallentato"
L.auraMechanic_silenced = "Silenziato"
L.auraMechanic_asleep = "Addormentato"
L.auraMechanic_snared = "Rallentato"
L.auraMechanic_stunned = "Stordito"
L.auraMechanic_frozen = "Congelato"
L.auraMechanic_incapacitated = "Inabilitato"
L.auraMechanic_bleeding = "Sanguinante"
L.auraMechanic_healing = "In guarigione"
L.auraMechanic_polymorphed = "Metamorfato"
L.auraMechanic_banished = "Esiliato"
L.auraMechanic_shielded = "Protetto"
L.auraMechanic_shackled = "Incatenato"
L.auraMechanic_mounted = "In sella"
L.auraMechanic_infected = "Infetto"
L.auraMechanic_turned = "Intimorito"
L.auraMechanic_horrified = "Terrorizzato"
L.auraMechanic_invulnerable = "Invulnerabile"
L.auraMechanic_interrupted = "Interrotto"
L.auraMechanic_dazed = "Frastornato"
L.auraMechanic_discovery = "Scoperto"
L.auraMechanic_sapped = "Tramortito"
L.auraMechanic_enraged = "Infuriato"
L.auraMechanic_wounded = "Ferito"
L.auraMechanic_taunted = "Provocato"
--L.onApplied = "On Applied"
--L.onDose = "On Dose"
--L.onRemoved = "On Removed"
L.listAbilities = "Elenca le Abilità nella Chat"
L.parenthesesID = "%s |cffA5A5A5(ID: %s)|r"

L.dbmFaker = "Fingi di usare DBM"
L.dbmFakerDesc = "Se un'utente DBM effettua un controllo di versione per vedere chi usa DBM, ti vedranno nella lista. Utile per quelle gilde che obbligano ad usare DBM."
L.zoneMessages = "Mostra messaggi di zona"
L.zoneMessagesDesc = "Disabilitando questa opzione BigWigs non mostrerà più i messaggi per avvisare che esistono moduli con timer/barre ecc. disponibili ma che tu non hai installato. Raccomandiamo di lasciare attiva questa opzione perché è una notifica che vedrai solo quando verranno creati timer e quant'altro per una nuova zona che potresti trovare utile."
L.englishSayMessages = "Abilita solo messaggi in inglese in chat dici"
L.englishSayMessagesDesc = "Tutti i messaggi in 'dici' e 'urla' che mandi durante un boss saranno sempre in inglese. Può essere utile se ti trovi in un gruppo con lingue diverse."

L.slashDescTitle = "|cFFFED000Comandi Slash:|r"
L.slashDescPull = "|cFFFED000/pull:|r Invia un conto alla rovescia per l'ingaggio alla tua incursione."
L.slashDescBreak = "|cFFFED000/break:|r Invia un timer di pausa a tutta la tua incursione."
L.slashDescRaidBar = "|cFFFED000/raidbar:|r Invia una barra personalizzata alla tua Incursione."
L.slashDescLocalBar = "|cFFFED000/localbar:|r Crea una barra personale solo per te stesso."
L.slashDescRange = "|cFFFED000/range:|r Apri l'indicatore di prossimità."
L.slashDescVersion = "|cFFFED000/bwv:|r Esegui un controllo di versione di BigWigs."
L.slashDescConfig = "|cFFFED000/bw:|r Apri la configurazione di BigWigs."

L.gitHubDesc = "|cFF33FF99BigWigs è un software open source in hosting su GitHub. Siamo sempre alla ricerca di nuove persone per aiutarci e tutti sono benvenuti per ispezionare il nostro codice, contribuire allo sviluppo e inviare segnalazioni di bug. BigWigs è grande grazie all'aiuto della community di WoW.|r"

L.BAR = "Barre"
L.MESSAGE = "Messaggi"
L.ICON = "Icona"
L.SAY = "Parla"
L.FLASH = "Lampeggio"
L.EMPHASIZE = "Enfatizza"
L.ME_ONLY = "Solo quando su di me"
L.ME_ONLY_desc = "Quando abiliti questa opzione i messaggi per questa abilità verranno mostrati solo quando affliggono te stesso e non gli altri. Per esempio, 'Bomba: Giocatore' verrà mostrato solo se è su di te."
L.PULSE = "Pulsazione"
L.PULSE_desc = "In aggiunta al Lampeggio sullo schermo, puoi avere anche un'icona relativa a questa specifica abilità piazzata momentaneamente al centro dello schermo per aiutarti a focalizzare la tua attenzione."
L.MESSAGE_desc = "Molte abilità dei boss hanno uno o più messaggi di BigWigs sullo schermo. Se disabiliti questa opzione, nessun messaggio allegato a quest'opzione verrà visualizzato."
L.BAR_desc = "Le Barre vengono visualizzate al momento giusto in alcuni combattimenti. Se questa abilità è accompagnata da una barra che tu preferisci nascondere, disabilita questa opzione."
L.FLASH_desc = "Alcune abilità sono più importanti di altre. Se vuoi che lo schermo lampeggi quando questa abilità sta per essere lanciata o è usata, seleziona questa opzione."
L.ICON_desc = "BigWigs può evidenziare i giocatori affetti da alcune abilità con un simbolo. Questo rende più facile vederli."
L.SAY_desc = "I messaggi sul canale 'Parla' sono facili da identificare grazie ai fumetti che creano. BigWigs userà un mesaggio sul canale 'Parla' per avvisare chi sta vicino a te."
L.EMPHASIZE_desc = "Abilitando questa opzione verrà enfatizzato qualsiasi messaggio associato con questa abilità. rendendoli più grandi e visibili. Puoi impostare la dimensione e il carattere dei messaggi enfatizzati nelle opzioni principali alla voce \"Messaggi\"."
L.PROXIMITY = "Monitor di Prossimità"
L.PROXIMITY_desc = "A volte le abilità richiedono che si stia lontano o vicino. Il Monitor di prossimità è nato per questa necessità e ti mette in condizione di capire quando sei al sicuro."
L.ALTPOWER = "Visualizzazione potere alternativo"
L.ALTPOWER_desc = "Alcuni scontri usano la meccanica del potere alternativo sui membri del gruppo. La visualizzazione del potere alternativo mostra un breve riassunto su chi ha meno/più potere alternativo, che può essere utile per tattiche specifiche o per le assegnazioni."
L.TANK = "Solo Difensori"
L.TANK_desc = "Alcune abilità sono rilevanti solo per i Difensori. Se vuoi vedere questi avvertimenti anche se non è il tuo ruolo, disabilita questa opzione."
L.HEALER = "Solo Guaritori"
L.HEALER_desc = "Alcune abilità sono rilevanti solo per i Guaritori. Se vuoi vedere questi avvertimenti anche se non è il tuo ruolo, disabilita questa opzione."
L.TANK_HEALER = "Solo Difensori e Guaritori"
L.TANK_HEALER_desc = "Alcune abilità sono rilevanti solo per i Difensori e i Guaritori. Se vuoi vedere questi avvertimenti anche se non è il tuo ruolo, disabilita questa opzione."
L.DISPEL = "Solo Dissolutori"
L.DISPEL_desc = "Se vuoi vedere gli avvisi per questa abilità, anche se non puoi dissiparla, disabilita questa opzione."
L.VOICE = "Voce"
L.VOICE_desc = "Se hai un plugin vocale installato, questa opzione lo indurrà a riprodurre un file sonoro per annunciarti l'avvertimento."
L.COUNTDOWN = "Conto alla rovescia"
L.COUNTDOWN_desc = "Se abilitato, un conto alla rovescia vocale e visuale verrà aggiunto per gli ultimi 5 secondi. Immagina qualcuno che esegue un conto alla rovescia \"5... 4... 3... 2... 1...\" con numeri grandi proprio nel centro dello schermo."
L.CASTBAR_COUNTDOWN = "Conto alla rovescia (Solo barre dei lanci)"
L.CASTBAR_COUNTDOWN_desc = "Se abilitato, un avviso verbale e visivo saranno aggiunti per negli ultimi 5 secondi delle barre dei lanci."
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "Le abilità dei boss di solito riproducono dei suoni per aiutarti ad avvertirle. Se disattivi questa opzione non verrà riprodotto alcun suono."
L.CASTBAR = "Barra di lancio"
L.CASTBAR_desc = "Le barre di lancio sono mostrate su alcuni boss, per avvertirti di abilità in arrivo. Se questa abilità è accompagnata da una barra di lancio che vuoi nascondere, disattiva questa opzione."
L.SAY_COUNTDOWN = "Dici il conto alla rovescia"
L.SAY_COUNTDOWN_desc = "I fumetti delle chat sono facili da vedere. BigWigs scriverà messaggi multipli per mostrare il conto alla rovescia ai tuoi alleati vicini."
L.ME_ONLY_EMPHASIZE = "Enfatizza (solo per me)"
L.ME_ONLY_EMPHASIZE_desc = "Se attivo enfatizzerà tutti i messaggi associati a questa abilità SOLO se lanciati su di te, rendendoli più grandi e più visibili."
L.NAMEPLATE = "Barre delle unità"
L.NAMEPLATE_desc = "Se Abilitata, opzioni come icone e testi relativi a questa abilità specifica verrano visualizzate sulle tue barre delle unità. Questo rende più facile vedere quale NPC sta usando un abilità quando ci sono molteplici NPC che la usano."
L.PRIVATE = "Auree privata"
L.PRIVATE_desc = "Le auree private non possono essere tracciate normalmente, ma il suono ''su di te'' può essere impostato nella tabella dei suoni."

L.advanced_options = "Opzioni Avanzate"
L.back = "<< Indietro"

L.tank = "|cFFFF0000Messaggio solo per Difensori.|r "
L.healer = "|cFFFF0000Messaggio solo per Guaritori.|r "
L.tankhealer = "|cFFFF0000Messaggio per Difensori e Guaritori.|r "
L.dispeller = "|cFFFF0000Messaggio solo per Dissolutori Magici.|r "

L.renames = "Rinomina"
--L.noteLabel = "%s (|cFFFFFF99%s|r)"
--L.renameLabel = "%s (|cFF3366FF%s|r)"
--L.renameHeader = "Set a custom name for the ability. This text will be used instead of the spell name in all messages and bars.\n\n"
--L.spellName = "Spell Name"
--L.spellNameResetDesc = "This ability has a custom name by default, click this button to use the original name (usually a spell name)."

-- Sharing.lua
L.import = "Importa"
L.import_info = "Dopo che immetti una stringa puoi selezione quali impostazioni vuoi importate. \n Se impostazioni non sono disponibili nella stringa di importazione non saranno selezionabili."
L.import_info_active = "Scegli cosa vuoi importare e poi clicca sul pulsante importa."
L.import_info_none = "|cFFFF0000 La stringa di importo non è compatibile o non è aggiornata.|r"
L.export = "Esporta"
--L.export_core = "Export Core"
L.export_info = "Seleziona quali impostazioni vorresti esportare e condividere con gli altri.\n\n|cffff4411 Puoi solo condividere impostazioni generali e quelle non hanno nessun effetto sulle impostazioni specifiche ai boss.|r"
L.export_string = "Esporta Stringa"
L.export_string_desc = "Copia questa stringa BigWigs se vuoi condividere le tue impostazioni."
L.import_string = "Importa Stringa"
L.import_string_desc = "Incolla la stringa BigWigs che vuoi importare qua."
L.position = "Posizione"
L.settings = "Impostazioni"
L.other_settings = "Altre Impostazioni"
L.nameplate_settings_import_desc = "Importa tutte le impostazioni delle barre delle unità."
L.nameplate_settings_export_desc = "Esporta tutte le impostazioni delle barre delle unità."
L.position_import_bars_desc = "Importa la posizone (ancoraggi) delle barre."
L.position_import_messages_desc = "Importa la posizone (ancoraggi) dei messaggi."
L.position_import_countdown_desc = "Importa la posizone (ancoraggi) del conto alla rovescia."
--L.position_import_auras_desc = "Import the position (anchors) of the auras."
L.position_export_bars_desc = "Esporta la posizone (ancoraggi) delle barre."
L.position_export_messages_desc = "Esporta la posizone (ancoraggi) dei messaggi."
L.position_export_countdown_desc = "Esporta la posizone (ancoraggi) del conto alla rovescia."
--L.position_export_auras_desc = "Export the position (anchors) of the auras."
L.settings_import_bars_desc = "Importa le impostazioni generali delle barre come dimensioni, font, ecc."
L.settings_import_messages_desc = "Importa le impostazioni generali dei messaggi come dimensioni, font, ecc."
L.settings_import_countdown_desc = "Importa le impostazioni generali del conto alla rovescia come dimensioni, font, ecc."
--L.settings_import_auras_desc = "Import the general aura settings such as size, font, etc."
L.settings_export_bars_desc = "Esporta le impostazioni generali delle barre come dimensioni, font, ecc."
L.settings_export_messages_desc = "Esporta le impostazioni generali dei messaggi come dimensioni, font, ecc."
L.settings_export_countdown_desc = "Esporta le impostazioni generali del conto alla rovescia come dimensioni, font, ecc."
--L.settings_export_auras_desc = "Export the general aura settings such as size, font, etc."
L.colors_import_bars_desc = "Importa i colori delle barre."
L.colors_import_messages_desc = "Importa i colori dei messaggi."
L.color_import_countdown_desc = "Importa i colori del conto alla rovescia."
L.colors_export_bars_desc = "Esporta i colori delle barre."
L.colors_export_messages_desc = "Esporta i colori dei messaggi."
L.color_export_countdown_desc = "Esporta i colori del conto alla rovescia."
L.confirm_import = "Le impostazioni selezionate che stai per importare sovrascriverrano le importazioni nel tuo profilo attualmente selezionato:\n\n|cFF33FF99\"%s\"|r\n\nSei sicuro che vuoi farlo?"
L.confirm_import_addon = "L'addon |cFF436EEE\"%s\"|r vuole importare automaticamente nuove impostazioni BigWigs che sovrascriverrano le importazioni nel tuo profilo attualmente selezionato:\n\n|cFF33FF99\"%s\"|r\n\nSei sicuro che vuoi farlo?"
L.confirm_import_addon_new_profile = "L'addon |cFF436EEE\"%s\"|r vuole creare automaticamente un nuovo profilo BigWigs chiamato:\n\n|cFF33FF99\"%s\"|r\n\nAccettando queste modifiche creerà un nuovo profilo che diventerà quello attivo."
L.confirm_import_addon_edit_profile = "L'addon |cFF436EEE\"%s\"|r vuole modificare automaticamente uno dei tuoi profili BigWigs chiamato:\n\n|cFF33FF99\"%s\"|r\n\nAccettando queste modifiche creerà un nuovo profilo che diventerà quello attivo."
L.no_string_available = "Nessuna stringa di importa. Prima Importa una stringa."
L.no_import_message = "Nessun impostazione è stata importata."
L.import_success = "Importato: %s" -- Imported: Bar Anchors, Message Colors
L.imported_bar_positions = "Posizone barre"
L.imported_bar_settings = "Impostazioni barre"
L.imported_bar_colors = "Colori barre"
L.imported_message_positions = "Posizioni Messaggi"
L.imported_message_settings = "Impostazioni Messaggi"
L.imported_message_colors = "Colori Messaggi"
L.imported_countdown_position = "Posizione Conto alla rovescia"
L.imported_countdown_settings = "Impostazioni Conto alla rovescia"
L.imported_countdown_color = "Colori Conto alla rovescia"
L.imported_nameplate_settings = "Impostazioni barre delle unità"
L.imported_mythicplus_settings = "Impostazzioni Mythic+"
L.mythicplus_settings_import_desc = "Importare tutte le impostazzioni Mythic+."
L.mythicplus_settings_export_desc = "esportare tutte le impostazzioni Mythic+."
L.imported_battleres_settings = "impostazzioni Battle Res"
L.battleres_settings_import_desc = "Importare tutte le impostazzioni Battle Res."
L.battleres_settings_export_desc = "esportare tutte le impostazzioni Battle Res."
--L.imported_auras_positions = "Auras Position"
--L.imported_auras_settings = "Auras Settings"
--L.imported_auras_sounds = "Auras Custom Sounds"
--L.auras_custom_sounds = "Custom Sounds"
--L.auras_custom_sounds_import_desc = "Import the custom aura sounds. This replaces all of your current custom aura sounds."
--L.auras_custom_sounds_export_desc = "Export the custom aura sounds."
--L.imported_combattimer_settings = "Combat Timer Settings"
--L.combattimer_settings_import_desc = "Import all Combat Timer settings."
--L.combattimer_settings_export_desc = "Export all Combat Timer settings."
--L.imported_lfgtimer_settings = "LFG Timer Settings"
--L.lfgtimer_settings_import_desc = "Import all LFG Timer settings."
--L.lfgtimer_settings_export_desc = "Export all LFG Timer settings."
--L.confirm_export_disabled_plugin = "You have |cFF33FF99\"%s\"|r disabled.\n\nExporting it will force-disable this feature for anyone importing this string, |cffff8000even if they want to use it|r.\n\nAre you sure you want to do this?"
--L.confirm_import_disabled_plugin = "The settings you are about to import for |cFF33FF99\"%s\"|r have it disabled.\n\nImporting them will disable it for you as well.\n\nAre you sure you want to do this?"
--L.export_bosses = "Export Bosses"
--L.export_bosses_info = "The configuration of all bosses in the zones selected below will be exported."
--L.raids_section = "Raids"
--L.expansion_dungeons_section = "Expansion Dungeons"
--L.seasonal_dungeons_section = "Seasonal Dungeons"
--L.confirm_import_addon_boss_settings = "The addon |cFF436EEE\"%s\"|r wants to automatically change your BigWigs boss settings for all the bosses in the following zones:\n\n|cFFFFFF99%s|r\n\nThis will apply to the following profile:\n\n|cFF33FF99\"%s\"|r\n\nAre you sure you want to do this?"

-- InstanceSharing.lua
--L.sharing_window_title = "Share Boss Settings"
--L.sharing_flags = "General Settings"
--L.sharing_flags_desc = "Import settings which control things like 'show bar', 'play sound', 'show message' etc.\nThese cover most checkboxes in an abilities settings."
--L.sharing_export_flags_desc = "Export settings which control things like 'show bar', 'play sound', 'show message' etc.\nThese cover most checkboxes in an abilities settings."
--L.sharing_renames_desc = "Import the custom renames that are configured."
--L.sharing_export_renames_desc = "Export the custom renames that are configured."
--L.sharing_sounds_desc = "Import which sounds to play for abilities."
--L.sharing_export_sounds_desc = "Export which sounds to play for abilities."
--L.sharing_auras_desc = "Import the configured aura sounds."
--L.sharing_export_auras_desc = "Export the configured aura sounds."
--L.sharing_colors_desc = "Import the color settings for bars and messages."
--L.sharing_export_colors_desc = "Export the color settings for bars and messages."
--L.confirm_instance_import = "The selected settings you are about to import will overwrite the settings in your currently selected profile:\n\n|cFF33FF99\"%s\"|r\n\nInstance:\n|cFFBB66FF\"%s\"|r\n\nAre you sure you want to do this?"
--L.status_text_paste_import = "Paste a valid import string"
--L.exporting_instance = "Exporting |cFFBB66FF%s|r" -- Exporting Molten Core
--L.importing_instance = "Importing |cFFBB66FF%s|r" -- Importing Molten Core
--L.share = "Share"

-- Statistics
L.statistics = "Statistiche"
L.defeat = "Sconfitta"
L.defeat_desc = "Numero di volte che sei stato sconfitto da questo Boss."
L.victory = "Vittoria"
L.victory_desc = "Numero di volte che sei stato vittorioso contro questo Boss."
L.fastest = "Più Veloce"
L.fastest_desc = "La vittoria più veloce e la data in cui è successa (Anno/Mese/Giorno)"
L.first = "Primo"
L.first_desc = "La prima volta che sei stato vittorioso contro questo Boss, formattato come:\n[Numero di sconfitte prima della prima vittoria] - [Durata combattimento] - [Anno/Mese/Giorno della vittoria]"

-- Difficulty levels for statistics display on bosses
L.unknown = "Non Trovato"
L.LFR = "RDI"
L.normal = "Normale"
L.heroic = "Eroica"
L.mythic = "Mitica"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|aRDI"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|aNormale"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|aEroica"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|aMitica"
L.timewalk = "Viaggi nel tempo"
L.solotier8 = "Solo Tier 8"
L.solotier11 = "Solo Tier 11"
L.story = "Storia"
L.mplus = "Mitica+ %d"
L.SOD = "Stagione della scoperta"
L.hardcore = "Hardcore"
L.level1 = "Livello 1"
L.level2 = "Livello 2"
L.level3 = "Livello 3"
L.N10 = "Normale 10"
L.N20 = "Normale 20"
L.N25 = "Normale 25"
L.H10 = "Eroico 10"
L.H25 = "Eroico 25"
--L.titan = "Titan" -- Chinese-only "Titan Reforged" servers
--L.mythic_flex = "Mythic (Flex)" -- Mythic (Flexible 15-25 player raids)
--L.world = "World" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "Utensili"
L.toolsDesc = "BigWigs fornisce diversi utensili o \"quality of life\" caratteristiche per velocizzare e simplificare il processo delle uccisioni dei bosses."

--L.reloadUIWarning = "Changing this feature will reload your UI, showing the loading screen for a moment. Are you sure?"
--L.qualityOfLife = "Quality of Life"
--L.notYetImplemented = "Not Yet Implemented" -- When a feature hasn't been implemented yet

-----------------------------------------------------------------------
-- AutoInvite.lua
--

--L.autoInviteTitle = "Auto Invite"
--L.autoInviteDesc = "Automatically invite players to your group when they whisper you a specific keyword from the list below."
--L.yes = "Yes"
--L.no = "No"
--L.addWords = "Add Words"
--L.removeWords = "Remove Words (Click To Delete)"
--L.invalidWordWarning = "Word must be lowercase and not already in the list."
--L.groupIsFullConvertToRaid = "Group is full. Convert to raid?"
--L.whisperToPlayerMyGroupIsFull = "[BigWigs] My group is now full."
--L.keywordDetectedInvitingPlayer = "Keyword detected, inviting %s."

-----------------------------------------------------------------------
-- AutoRole.lua
--

L.autoRoleTitle = "Auto Ruolo"
L.autoRoleExplainer = "Quando ti unisci ad un gruppo, o cambii le tue spec mentre sei gia in gruppo, BigWigs cambierà automaticamente il tuo ruolo nel gruppo (Tank, Healer, DPS).\n\n"

-----------------------------------------------------------------------
-- BattleRes.lua
--

--L.battleResTitle = "Battle Res"
--L.battleResDesc = "An icon that shows how many battle resurrection charges are available and the time until another charge is gained."
--L.battleResDesc2 = "\nYour |cFF33FF99Battle Resurrection History|r can be viewed in the tooltip when you mouse over the icon.\nNote: The tooltip will only show when you are out of combat.\n\n"
--L.battleResHistory = "Battle Res History:"
--L.battleResDurationText = "Duration Text"
--L.battleResChargesText = "Charges Text"
--L.battleResNoCharges = "0 charges available"
--L.battleResHasCharges = "1 or more charges available"
--L.battleResPlaySound = "Play a sound when a new charge is gained"
--L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t Icon Texture (Spell ID)"
--L.iconTextureSpellIDError = "You must type a valid spell ID to use as the icon texture."
--L.battleResModeIcon = "Mode: Icon"
--L.battleResModeText = "Mode: Text Only"
--L.battleResModeTextTooltip = "Showing a temporary background to help you move the Battle Res feature and to see where the mouseover area is."

-----------------------------------------------------------------------
-- CombatTimer.lua
--

--L.combatTimerTitle = "Combat Timer"
--L.anyCombatTimer = "Any Combat Timer"
--L.anyCombatTimerDesc = "A timer that displays how long you've been in combat for, with a tooltip to see combat history."
--L.anyCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tCombat History"
--L.bossCombatTimer = "Boss Combat Timer"
--L.bossCombatTimerDesc = "A timer that displays how long you've been in combat with a boss encounter for, with a tooltip to see boss encounter history."
--L.bossCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBoss Combat History"
--L.bossStagesTimer = "Boss Stages Timer"
--L.bossStagesTimerDesc = "A timer that resets every time a boss encounter changes stage, with a tooltip to see boss stage history. Only active on bosses with multiple stages."
--L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBoss Stages History"
L.stage = "Fase %s"

--L.backgroundColor = "Background Color"
--L.inactive = "Inactive"
--L.whenInactive = "When Inactive"
--L.doNothing = "Do Nothing"
--L.hide = "Hide"
--L.colorFade = "Color/Fade"
--L.inProgress = "In Progress"
--L.textFormat = "Text Format"
--L.tooltipHistoryMaxLines = "History: Max Lines"
--L.tooltipHistoryMaxLinesDesc = "Choose how many lines of history the tooltip should display."
--L.tooltipHistoryResetConditions = "History: Reset Conditions"
--L.tooltipHistoryResetConditionsDesc = "Choose any conditions for when the tooltip history should reset."
--L.enteringRaid = "Entering a raid"
--L.enteringDungeon = "Entering a dungeon"
--L.startingMythicKeystone = "Starting a Mythic+"
--L.historyTimeFormat = "History: Time Format"
--L.twelveHour = "12 Hour"
--L.twentyFourHour = "24 Hour"
--L.hideTooltipInCombat = "Hide Tooltip in Combat"
--L.customText = "Custom Text (Must Contain %s)"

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

--L.keys = "Keys"

--L.keystoneTitle = "BigWigs Keystones"
--L.keystoneHeaderParty = "Party"
--L.keystoneRefreshParty = "Refresh Party"
--L.keystoneHeaderGuild = "Guild"
--L.keystoneRefreshGuild = "Refresh Guild"
--L.keystoneLevelTooltip = "Keystone level: |cFFFFFFFF%s|r"
--L.keystoneMapTooltip = "Dungeon: |cFFFFFFFF%s|r"
--L.keystoneRatingTooltip = "Mythic+ rating: |cFFFFFFFF%d|r"
--L.keystoneHiddenTooltip = "The player has chosen to hide this information."
--L.keystoneTabOnline = "Online"
--L.keystoneTabAlts = "Alts"
--L.keystoneTabTeleports = "Teleports"
--L.keystoneHeaderMyCharacters = "My Characters"
--L.keystoneTeleportNotLearned = "The teleport spell '|cFFFFFFFF%s|r' is |cFFFF4411not learned|r yet."
--L.keystoneTeleportOnCooldown = "The teleport spell '|cFFFFFFFF%s|r' is currently |cFFFF4411on cooldown|r for %d |4hour:hours; and %d |4minute:minutes;."
--L.keystoneTeleportReady = "The teleport spell '|cFFFFFFFF%s|r' is |cFF33FF99ready|r, click to cast it."
--L.keystoneTeleportInCombat = "You cannot teleport here whilst you are in combat."
--L.keystoneTabHistory = "History"
--L.keystoneHeaderThisWeek = "This Week"
--L.keystoneHeaderOlder = "Older"
--L.keystoneScoreGainedTooltip = "Score Gained: |cFFFFFFFF+%d|r\nDungeon Score: |cFFFFFFFF%d|r"
--L.keystoneCompletedTooltip = "Completed in time: |cFFFFFFFF%d min %d sec|r\nTime Limit: |cFFFFFFFF%d min %d sec|r"
--L.keystoneFailedTooltip = "Failed to complete in time: |cFFFFFFFF%d min %d sec|r\nTime Limit: |cFFFFFFFF%d min %d sec|r"
--L.keystoneExplainer = "A collection of various tools to improve the Mythic+ experience."
--L.keystoneAutoSlot = "Auto insert keystone"
--L.keystoneAutoSlotDesc = "Automatically insert your keystone into the slot when opening the keystone holder."
--L.keystoneAutoSlotMessage = "Automatically inserted %s into the keystone slot."
--L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t Keystone Auto Inserted"
--L.keystoneModuleName = "Mythic+"
--L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
--L.keystoneStartMessage = "%s +%d begins now!" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
--L.keystoneCountdownExplainer = "When you start a Mythic+ dungeon a countdown will play. Choose what voice you'd like to hear and when you want the countdown to start.\n\n"
--L.keystoneCountdownBeginsDesc = "Choose how much time should be remaining on the Mythic+ start timer when the countdown will begin to play."
--L.keystoneCountdownBeginsSound = "Play a sound when the Mythic+ countdown starts"
--L.keystoneCountdownEndsSound = "Play a sound when the Mythic+ countdown ends"
--L.keystoneViewerTitle = "Keystone Viewer"
--L.keystoneHideGuildTitle = "Hide my keystone from my guild members"
--L.keystoneHideGuildDesc = "|cffff4411Not recommended.|r This feature will prevent your guild members seeing what keystone you have. Anyone in your group will still be able to see it."
--L.keystoneHideGuildWarning = "Disabling the ability for your guild members to see your keystone is |cffff4411not recommended|r.\n\nAre you sure you want to do this?"
--L.keystoneAutoShowEndOfRun = "Show when the Mythic+ is over"
--L.keystoneAutoShowEndOfRunDesc = "Automatically show the keystone viewer when when the Mythic+ dungeon is over.\n\n|cFF33FF99This can help you see what new keystones your party has received.|r"
--L.keystoneViewerExplainer = "You can open the keystone viewer using the |cFF33FF99/key|r command or by clicking the button below.\n\n"
--L.keystoneViewerOpen = "Open the keystone viewer"
--L.keystoneViewerKeybindingExplainer = "\n\nYou can also set a keybinding to open the keystone viewer:\n\n"
--L.keystoneViewerKeybindingDesc = "Choose a keybinding to open the keystone viewer."
--L.keystoneClickToWhisper = "Click to open a whisper dialog"
--L.keystoneClickToTeleportNow = "\nClick to teleport here"
--L.keystoneClickToTeleportCooldown = "\nCannot teleport, spell on cooldown"
--L.keystoneClickToTeleportNotLearned = "\nCannot teleport, spell not learned"
--L.keystoneHistoryRuns = "%d Total"
--L.keystoneHistoryRunsThisWeekTooltip = "Total amount of dungeons this week: |cFFFFFFFF%d|r"
--L.keystoneHistoryRunsOlderTooltip = "Total amount of dungeons before this week: |cFFFFFFFF%d|r"
--L.keystoneHistoryScore = "+%d Score"
--L.keystoneHistoryScoreThisWeekTooltip = "Total score gained this week: |cFFFFFFFF+%d|r"
--L.keystoneHistoryScoreOlderTooltip = "Total score gained before this week: |cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
--L.keystoneTeleportTip = "Click the dungeon name below to |cFF33FF99TELEPORT|r directly to the dungeon entrance."
--L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|aThis is a timerunning character." -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
--L.keystoneSlashKeys = "Also register the |cFF33FF99/keys|r slash command"
--L.keystoneSlashKeystone = "Also register the |cFF33FF99/keystone|r slash command"
--L.unavailableWhilstInCombat = "Unavailable whilst in combat"

-- It doesn't really matter what you call it as long as it's recognizable and limited to ~6 characters
--L.keystoneShortName_TheRookery = "ROOK"
--L.keystoneShortName_DarkflameCleft = "DFC"
--L.keystoneShortName_PrioryOfTheSacredFlame = "PRIORY"
--L.keystoneShortName_CinderbrewMeadery = "BREW"
--L.keystoneShortName_OperationFloodgate = "FLOOD"
--L.keystoneShortName_TheaterOfPain = "TOP"
--L.keystoneShortName_TheMotherlode = "ML"
--L.keystoneShortName_OperationMechagonWorkshop = "WORK"
--L.keystoneShortName_EcoDomeAldani = "ECODOME"
--L.keystoneShortName_HallsOfAtonement = "HOA"
--L.keystoneShortName_AraKaraCityOfEchoes = "ARAK"
--L.keystoneShortName_TazaveshSoleahsGambit = "GAMBIT"
--L.keystoneShortName_TazaveshStreetsOfWonder = "STREET"
--L.keystoneShortName_TheDawnbreaker = "DAWN"
--L.keystoneShortName_BlackRookHold = "BRH"
--L.keystoneShortName_CourtOfStars = "COS"
--L.keystoneShortName_DarkheartThicket = "DHT"
--L.keystoneShortName_EyeOfAzshara = "EOA"
--L.keystoneShortName_HallsOfValor = "HOV"
--L.keystoneShortName_MawOfSouls = "MOS"
--L.keystoneShortName_NeltharionsLair = "NL"
--L.keystoneShortName_TheArcway = "ARCWAY"
--L.keystoneShortName_VaultOfTheWardens = "VOTW"
--L.keystoneShortName_ReturnToKarazhanLower = "LKARA"
--L.keystoneShortName_ReturnToKarazhanUpper = "UKARA"
--L.keystoneShortName_CathedralOfEternalNight = "COEN"
--L.keystoneShortName_SeatOfTheTriumvirate = "SEAT"
--L.keystoneShortName_WindrunnerSpire = "SPIRE"
--L.keystoneShortName_MagistersTerrace = "MT"
--L.keystoneShortName_MaisaraCaverns = "CAVERN"
--L.keystoneShortName_NexusPointXenas = "XENAS"
--L.keystoneShortName_AlgetharAcademy = "AA"
--L.keystoneShortName_Skyreach = "SKY"
--L.keystoneShortName_PitOfSaron = "PIT"
--L.keystoneShortName_KingsRest = "KINGS"
--L.keystoneShortName_TempleOfSethraliss = "TEMPLE"
--L.keystoneShortName_RubyLifePools = "POOLS"
--L.keystoneShortName_TheBlindingVale = "VALE"
--L.keystoneShortName_VoidscarArena = "ARENA"
--L.keystoneShortName_DenOfNalorakk = "DEN"
--L.keystoneShortName_MurderRow = "MURDER"
--L.keystoneShortName_AltarOfFangs = "ALTAR"

-- These short names are for the bar that shows during the Mythic+ countdown
-- Use the real dungeon names but make them shorter to fit on the bar better
--L.keystoneShortName_TheRookery_Bar = "Rookery"
--L.keystoneShortName_DarkflameCleft_Bar = "Darkflame"
--L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "Priory"
--L.keystoneShortName_CinderbrewMeadery_Bar = "Cinderbrew"
--L.keystoneShortName_OperationFloodgate_Bar = "Floodgate"
--L.keystoneShortName_TheaterOfPain_Bar = "Theater"
--L.keystoneShortName_TheMotherlode_Bar = "Motherlode"
--L.keystoneShortName_OperationMechagonWorkshop_Bar = "Workshop"
--L.keystoneShortName_EcoDomeAldani_Bar = "Eco-Dome"
--L.keystoneShortName_HallsOfAtonement_Bar = "Halls"
--L.keystoneShortName_AraKaraCityOfEchoes_Bar = "Ara-Kara"
--L.keystoneShortName_TazaveshSoleahsGambit_Bar = "Gambit"
--L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "Streets"
--L.keystoneShortName_TheDawnbreaker_Bar = "Dawnbreaker"
--L.keystoneShortName_BlackRookHold_Bar = "Black Rook"
--L.keystoneShortName_CourtOfStars_Bar = "Court"
--L.keystoneShortName_DarkheartThicket_Bar = "Darkheart"
--L.keystoneShortName_EyeOfAzshara_Bar = "Eye"
--L.keystoneShortName_HallsOfValor_Bar = "Halls"
--L.keystoneShortName_MawOfSouls_Bar = "Maw"
--L.keystoneShortName_NeltharionsLair_Bar = "Lair"
--L.keystoneShortName_TheArcway_Bar = "Arcway"
--L.keystoneShortName_VaultOfTheWardens_Bar = "Vault"
--L.keystoneShortName_ReturnToKarazhanLower_Bar = "Lower Kara"
--L.keystoneShortName_ReturnToKarazhanUpper_Bar = "Upper Kara"
--L.keystoneShortName_CathedralOfEternalNight_Bar = "Cathedral"
--L.keystoneShortName_SeatOfTheTriumvirate_Bar = "Seat"
--L.keystoneShortName_WindrunnerSpire_Bar = "Spire"
--L.keystoneShortName_MagistersTerrace_Bar = "Terrace"
--L.keystoneShortName_MaisaraCaverns_Bar = "Caverns"
--L.keystoneShortName_NexusPointXenas_Bar = "Xenas"
--L.keystoneShortName_AlgetharAcademy_Bar = "Academy"
--L.keystoneShortName_Skyreach_Bar = "Skyreach"
--L.keystoneShortName_PitOfSaron_Bar = "Pit"
--L.keystoneShortName_KingsRest_Bar = "Kings"
--L.keystoneShortName_TempleOfSethraliss_Bar = "Temple"
--L.keystoneShortName_RubyLifePools_Bar = "Pools"
--L.keystoneShortName_TheBlindingVale_Bar = "Vale"
--L.keystoneShortName_VoidscarArena_Bar = "Arena"
--L.keystoneShortName_DenOfNalorakk_Bar = "Den"
--L.keystoneShortName_MurderRow_Bar = "Murder"
--L.keystoneShortName_AltarOfFangs_Bar = "Altar"

-- Instance Keys "Who has a key?"
--L.instanceKeysTitle = "Who has a key?"
--L.instanceKeysDesc = "When you enter a Mythic dungeon, the players that have a keystone for that dungeon will be displayed as a list.\n\n"
--L.instanceKeysTest8 = "|cFF00FF98Monk:|r +8"
--L.instanceKeysTest10 = "|cFFFF7C0ADruid:|r +10"
--L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
--L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d (%s)" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
--L.instanceKeysShowAll = "Always show all players"
--L.instanceKeysShowAllDesc = "Enabling this option will show all players in the list, even if their keystone doesn't belong to the dungeon you are in."
--L.instanceKeysOtherDungeonColor = "Other dungeon color"
--L.instanceKeysOtherDungeonColorDesc = "Choose the font color for players that have keystones that don't belong to the dungeon you are in."
--L.instanceKeysEndOfRunDesc = "By default the list will only show when you enter a mythic dungeon. Enabling this option will also show the list when the Mythic+ is over."
--L.instanceKeysHideTitle = "Hide title"
--L.instanceKeysHideTitleDesc = "Hide the \"Who has a key?\" title."

-- Challenges UI Decoration
--L.partyRatingHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tParty Rating"
L.dungeonScoreString = "|c%s%03d|r |cFFFFFFFF+%02d|r |cFF%s%02d:%02d|r |c%s(%s)|r"
--L.dungeonScoreNoDataString = "|cFFFFFFFFNo data|r |c%s(%s)|r"
L.dungeonTeleportHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tTeletrasporto"

-- Progress %
--L.progressPercent = "Progress %"
--L.progressPercentDesc = "Tools to help you calculate how much Mythic+ progress you will gain from each NPC you kill."
--L.progressPercentTooltip = "Show progress % in tooltips when mousing over enemy NPCs"
--L.progressPercentTooltipText = {
--	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgress: %s%%",
--	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgress: %s%% (%d)",
--	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgress: %s%% (%d/%d)",
--}
--L.progressPercentNameplate = "Show progress % on nameplates of enemy NPCs"
--L.progressCurrentPull = "Current Pull"
--L.progressCurrentPullDesc = "Show total progress you will gain from the current group of NPCs you are in combat with.\n\nNOT YET FUNCTIONAL!"
--L.settingsForCurrentTarget = "Settings for your current target"
--L.settingsForOtherTargets = "Settings for all other targets"

-----------------------------------------------------------------------
-- LFGTimer.lua
--

L.lfgTimerTitle = "LFG Timer"
L.lfgTimerExplainer = "Whenever the LFG queue popup appears, BigWigs will create a timer bar telling you how long you have to accept the queue.\n\n"
--L.soundChannel = "Sound Channel"
L.masterVolume = "Volume principale"
L.dialog = "Dialoghi"

-----------------------------------------------------------------------
-- PLUGINS
-----------------------------------------------------------------------

L.general = "Generale"
L.advanced = "Advanzate"
L.comma = ", "
L.reset = "Reimposta"
--L.resetDesc = "Reset the above settings to their default values."
L.resetAll = "Reimposta tutto"
--L.resetAllDesc = "Reset all the settings related to '%s' including any anchor positioning."
--L.startTest = "Start Test"
--L.stopTest = "Stop Test"
--L.always = "Always"
--L.never = "Never"

L.positionX = "Posizione X"
L.positionY = "Posizione Y"
L.positionExact = "Posizionamento Esatto"
L.positionDesc = "Scrivi nel riquadro o sposta l'indicatore se devi posizionare esattamente la barra dell'ancoraggio."
--L.copyCustomAnchorWidth = "Copy Custom Anchor Width"
--L.copyCustomAnchorWidthDesc = "Overwrite your width setting with the width of the custom anchor."
L.width = "Larghezza"
L.height = "Altezza"
--L.size = "Size"
L.sizeDesc = "In genere regoli la dimesione trascinando l'ancora. Se hai necessità di una dimensione specifica puoi usare la barra slide o digitare i valori nella casella."
L.fontSizeDesc = "Regola la dimensione del carattere usando la barra slide o digitando i valori nella casella che ha un valore molto maggiore di 200."
L.disabled = "Disabilitato"
L.disableDesc = "Stai per disabilitare la funzionalità '%s' che |cffff4411non è consigliata|r.\n\nSei sicuro di questo?"
--L.keybinding = "Keybinding"
--L.dragToResize = "Drag to resize"
--L.cannotMoveInCombat = "You cannot move this whilst you're in combat."

-- Anchor Points
L.UP = "Su"
L.DOWN = "Giù"
L.TOP = "Sopra"
L.RIGHT = "Destra"
L.BOTTOM = "Sotto"
L.LEFT = "Sinistra"
L.TOPRIGHT = "In alto a destra"
L.TOPLEFT = "In alto a sinistra"
L.BOTTOMRIGHT = "In basso a destra"
L.BOTTOMLEFT = "In basso a sinistra"
L.CENTER = "Centro"
--L.CENTER_HORIZONTAL = "Center-Horizontal"
--L.CENTER_VERTICAL = "Center-Vertical"
L.customAnchorPoint = "Avanzato: Punto di ancoraggio personalizzato"
L.sourcePoint = "Punto di origine"
L.destinationPoint = "Punto di Destinazione"
--L.drawStrata = "Strata"
--L.medium = "Medium"
--L.low = "Low"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "Potere Alternativo"
L.altPowerDesc = "Il Potere Alternativo verrà mostrato solo per quei boss che applicano Potere Alternativo ai giocatori, cosa estremamente rara. Il display misura l'ammontare di 'Potere Alternativo' tuo e del tuo gruppo, mostrandolo in una lista. Per muovere il riquadro, usa il pulsante di test qui sotto."
L.toggleDisplayPrint = "Mostra il monitor per la prossima volta. Per disabilitarlo completamente in questo scontro, devi deselezionarlo dalle opzioni dello scontro specifico."
L.disabledDisplayDesc = "Disattiva il monitor per tutti gli scontri che lo usano."
L.test = "Test"
L.altPowerTestDesc = "Mostra il display 'Potere Alternativo', permettendoti di muoverlo, e simulando i cambiamenti di potere che potresti vedere durante lo scontro con il boss."
L.yourPowerBar = "La tua Barra Potere"
L.barColor = "Colore Barra"
L.barTextColor = "Colore Testo Barra"
L.additionalWidth = "Profondità Addizionale"
L.additionalHeight = "Altezza Addizionale"
L.additionalSizeDesc = "Regola la dimensione del display predefinito usando la barra slide o digitando i valori nella casella che ha un valore molto maggiore di 100."
L.yourPowerTest = "Tuo Potere: %d" -- Tuo Potere: 42
L.yourAltPower = "Tuo %s: %d" -- esempio: Tua Corruzione: 42
L.player = "Giocatore %d" -- Giocatore 7
L.disableAltPowerDesc = "Disabilita totalmente il display del Potere Alternativo, non verrà mai mostrato in nessuno scontro contro i boss."

-----------------------------------------------------------------------
-- Auras.lua
--

--L.auras = "Auras" -- Buffs/Debuffs
--L.aurasDesc = "BigWigs can help you keep track of when boss debuffs are applied to you by displaying them as icons.\n|cFF33FF99This can help you by displaying critical debuffs separately from your normal debuffs.|r\n\n"
--L.onlyActiveDuringBosses = "Only active during bosses"
--L.onlyActiveDuringBossesDesc = "Enabling this option means you will only ever see debuffs during a boss encounter, and not during trash fights."
--L.onlyActiveInRaids = "Only active in raids"
--L.onlyActiveInRaidsDesc = "Enabling this option means you will only ever see debuffs in raids, and not in dungeons or other zones."

--L.createTestAura = "Create Test Aura"
--L.showDispelType = "Show Dispel Type Indicator"
--L.showDispelTypeDesc = "Show an icon on the aura if it has a dispel type."
--L.dispelType = "Dispel Type Indicator"
--L.iconSize = "Icon Size"
--L.iconSpacing = "Icon Spacing"
--L.showCooldown = "Show Cooldown Spiral"
--L.showCooldownText = "Show Cooldown Text"
--L.cooldownDecimalsThreshold = "Decimals Threshold"
--L.cooldownDecimalsThresholdDesc = "At which threshold in seconds should decimal points be shown."
--L.cooldownTextScale = "Cooldown Text Scale"
--L.growthDirection = "Icon Growth Direction"
--L.aurasOnYou = "Auras On You"
--L.aurasOnYouDesc = "Customize the icons for auras that apply to you.\n\n"
--L.aurasOnAnother = "Auras On Another"
--L.aurasOnAnotherDesc = "Choose a specific player and then customize the icons for auras that apply to them.\n\n"
--L.chooseAPlayer = "Choose a player"
--L.theOtherTank = "Automatically find a tank"
--L.theOtherTankDesc = "Show boss debuffs on the first tank in your group that isn't you. (Current: %s)"
--L.onlyWhenYouAreTank = "Only show when you are also a tank"
--L.playerInYourGroup = "A player in your group"
--L.tankIndicator = "Tank Indicator"
--L.maxIcons = "Max Icons"
--L.maxIconsDesc = "The maximum amount of icons to be displayed."
--L.aurasHelpTip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBigWigs: You can now see your boss debuffs as icons, or even the boss debuffs of another player (e.g. a tank)."

--L.aurasTestAnchorText = "Player\nAuras"
--L.aurasTestTankAnchorText = "Tank\nAuras"

--L.auraSounds = "Aura Sounds"
--L.addAuraSpell = "Add Spell"
--L.addAuraSpellDesc = "You can add spells you currently know by name, but it is always best to use the spell ID from logs."
--L.invalidSpell = "Invalid spell"
--L.bossDebuffsOnYou = "Boss Debuffs On You"
--L.bossDebuffsOnTank = "Boss Debuffs On Tank"
--L.showCountText = "Show Stacks"
--L.cooldownText = "Cooldown Duration"
--L.countText = "Applications"
--L.target = "Target"
--L.myself = "Myself"
--L.trigger = "Trigger"
L.remove = "Rimuovi"
--L.throttle = "Throttle"
--L.throttleDesc = "How regularly this sound is allowed to play (in seconds) between each time the aura is triggered. If set to 0, the sound will play every time the aura triggers."
--L.auraSoundTankDesc = "Detects auras on the first player in your group with the \"tank\" role that isn't you. (Attuale: %s)"
--L.onlyPlayWhenYouAreTank = "Only play when you are also a tank"
--L.onlyPlayWhenYouAreTankDesc = "Enabling this option means the sound will only play if both you and the target have the \"tank\" role."
--L.boss = "Boss"
--L.auraSoundBossDesc = "Detects auras on any unit shown on your boss frames during an encounter."
--L.enemy = "Enemy"
--L.auraSoundEnemyDesc = "Detects auras on visible nameplates (enemy nameplates must be enabled). Cannot distinguish between friendly and hostile nameplates."
--L.confirmRemoveAuraSound = "Are you sure you want to remove the aura sound for |cfffed000%s|r (%d)?"

-----------------------------------------------------------------------
-- AutoReply.lua
--

L.autoReply = "Risposta automatica"
L.autoReplyDesc = "Risponde automaticamente ai sussuri durante il combattimento con un boss."
L.responseType = "Tipo di risposta"
L.autoReplyFinalReply = "Sussurra anche quando esci dal combattimento"
L.guildAndFriends = "Gilda e Amici"
L.everyoneElse = "Tutti gli altri"

L.autoReplyBasic = "Sono occupato in un combattimento con un boss."
L.autoReplyNormal = "Sono occupato in un combattimento con '%s'."
L.autoReplyAdvanced = "Sono occupato in un combattimento con '%s' (%s) e %d/%d persone sono vive."
L.autoReplyExtreme = "Sono occupato in un combattimento con '%s' (%s) e %d/%d persone sono vive: %s"

L.autoReplyLeftCombatBasic = "Non sono più in combattimento con un boss."
L.autoReplyLeftCombatNormalWin = "Ho sconfitto '%s'."
L.autoReplyLeftCombatNormalWipe = "Sono stato sconfitto da '%s'."
L.autoReplyLeftCombatAdvancedWin = "Ho sconfitto '%s' con %d/%d persone vive."
L.autoReplyLeftCombatAdvancedWipe = "Sono stato sconfitto da '%s' al: %s"

-----------------------------------------------------------------------
-- Bars.lua
--

L.bars = "Barre"
L.style = "Stile"
L.bigWigsBarStyleName_Default = "Predefinito"
--L.bigWigsBarStyleName_Blizzard = "Blizzard"
L.testBarsBtn = "Crea Barra Test"
L.testBarsBtn_desc = "Crea una barra test per provare le tue impostazioni attuali."

L.toggleAnchorsBtnShow = "Mostra Ancoraggi"
L.toggleAnchorsBtnHide = "Nascondi Ancoraggi"
L.toggleAnchorsBtnHide_desc = "Nasconde tutti i punti di ancoraggio. bloccando tutto sul posto."
L.toggleBarsAnchorsBtnShow_desc = "Mostra tutti i punti di ancoraggio, permettendoti di muovere le barre."

L.emphasizeAt = "Enfatizza a... (secondi)"
L.growingUpwards = "Cresci verso l'altro"
L.growingUpwardsDesc = "Attiva o disattiva il riempimento crescente o decrescente rispetto al punto di ancoraggio."
L.texture = "Texture"
L.emphasize = L.EMPHASIZE

L.enable = "Attiva"
L.move = "Muovi"
--L.moveDesc = "Moves bars that are close to expiring to the expiring bars anchor. If this option is off, expiring bars will simply change size and color."
--L.moveAt = "Move at... (seconds)"
--L.normalBars = "Normal Bars"
--L.expiringBars = "Expiring Bars"
--L.expiringBarsDesc = "When a normal bar is close to expiring, it automatically becomes an expiring bar. Expiring bars can move to a separate anchor and change size and color to draw your attention."
L.align = "Allineamento"
L.alignText = "Allinea il Testo"
L.alignTime = "Allinea il Tempo"
L.time = "Tempo Rimasto"
L.timeDesc = "Visualizza o nasconde il tempo rimasto sulle barre."
L.textDesc = "Mostra o nascondi il testo delle barre."
L.icon = "Icona"
L.iconDesc = "Visualizza o nasconde le icone delle Barre."
L.iconPosition = "Posizione Icona"
L.iconPositionDesc = "Scegli dove l'icona deve essere posizionata sulla barra."
--L.iconTooltip = "Icon Tooltip"
--L.iconTooltipDesc = "Show a tooltip when you mouse over the icon with information about the boss ability."
--L.detachedIcon = "Detached Icon"
--L.iconOffset = "Icon Offset"
--L.iconWidthOffset = "Icon Width Offset"
--L.barHeightOffset = "Bar Height Offset"
L.font = "Carattere"
L.restart = "Riavvia"
--L.restartDesc = "Restarts expiring bars so they start from a full bar again."
L.fill = "Riempi"
L.fillDesc = "Riempi le barre invece di svuotarle man mano che passano i secondi."
L.spacing = "Spaziatura"
L.spacingDesc = "Cambia la distanza tra le barre."
L.visibleBarLimit = "Limite barre visibili"
L.visibleBarLimitDesc = "Scegli il numero massimo di barre che devono essere visibili contemporaneamente."
--L.backgroundEmptyOnly = "Empty Area Only"
--L.backgroundEmptyOnlyDesc = "Only show the background in the empty part of the bar, preventing it from showing through a transparent bar color."

L.localTimer = "Locale"
L.timerFinished = "%s: Timer [%s] Terminato."
L.customBarStarted = "Barra personalizzata '%s' creata da utente %s - %s."
L.sendCustomBar = "Invio barra personalizzata '%s' agli utenti di BigWigs e DBM."

L.requiresLeadOrAssist = "Questa funzione richiede Capo Incursione o Assistente Incursione."
L.encounterRestricted = "Questa funzione non può essere usata durante uno scontro con un boss."
L.wrongCustomBarFormat = "Formato non corretto. Un'esempio corretto è: /raidbar 20 testo"
L.wrongTime = "Specificato tempo non valido. <time> può essere sia un numero in secondi, una coppia M:S , o Mm. Per esempio 5, 1:20 or 2m."

L.wrongBreakFormat = "Deve essere tra 1 e 60 minuti. Un'esempio corretto è /break 5"
L.sendBreak = "Invia un timer di pausa a tutti gli utenti BigWigs e DBM."
L.breakStarted = "Pausa annunciata da %s utente %s."
L.breakStopped = "Tempo di pausa cancellato da %s."
L.breakBar = "Tempo di pausa"
L.breakMinutes = "La Pausa finisce tra %d |4minuto:minuti!"
L.breakSeconds = "La Pausa finisce tra %d |4secondo:secondi!"
L.breakFinished = "Il tempo di pausa è finito"

--L.indicatorTitle = "Spell Indicators"
L.indicatorType_Deadly = "Letale"
L.indicatorType_Bleed = "Sanguinamento"
L.indicatorType_Magic = "Magia"
L.indicatorType_Dispels = "Dissolvenze"
L.indicatorType_Tank = "Difensore"
L.indicatorType_Healer = "Guaritore"
--L.indicatorType_Damager = "Damager"

--L.spellIndicatorsPosition = "Spell Indicators Position"
--L.spellIndicatorsPositionDesc = "Choose where on the bar the spell indicators should be positioned."
--L.spellIndicatorsOffset = "Spell Indicators Offset"
--L.spellIndicatorSize = "Spell Indicator Size"
--L.spellIndicatorSizeDropdown_Large1 = "Large (1 indicator)"
--L.spellIndicatorSizeDropdown_Large2 = "Large (2 indicators)"
--L.spellIndicatorSizeDropdown_Large3 = "Large (3 indicators)"
--L.spellIndicatorSizeDropdown_Small4 = "Small (4 indicators)"
--L.spellIndicatorSizeDropdown_Small2 = "Small (2 indicators)"

-----------------------------------------------------------------------
-- BossBlock.lua
--

L.bossBlock = "Blocco Boss"
L.bossBlockDesc = "Configura le varie opzioni che puoi bloccare durante gli scontri con i boss.\n\n"
L.bossBlockAudioDesc = "Configura quali audio silenziare durante uno scontro.\n\nQualsiasi opzione che è |cff808080colorata in grigio|r è stata disabilitata nel pannello opzioni suono di WoW.\n\n"
L.movieBlocked = "Hai già visto questo video, lo salto."
L.blockEmotes = "Blocca gli emote a metà schermo"
L.blockEmotesDesc = "Alcuni boss mostrano delle emote per determinate abilità; questi messaggi sono sia troppo lunghi che troppo descrittivi. Cerchiamo di produrre messaggi più compatti e puliti che non interferiscono con lo svolgimento del gioco, e non dicono specificatamente cosa fare.\n\nNota bene: gli emote dei Boss sono sempre visibili nella chat se vuoi leggerli."
L.blockMovies = "Blocca filmati già visti"
L.blockMoviesDesc = "I filmati dei boss (ove presenti) verranno fatti vedere solo la prima volta che si attivano per visualizzarli; dalle volte successive questi video verranno cancellati automaticamente."
L.blockFollowerMission = "Blocca i popup della Guarnigione" -- Rename to follower mission
L.blockFollowerMissionDesc = "I popup della Guarnigione appaiono per certe attività, ma principalmente quando un seguace completa una missione.\n\nQuesti popup possono coprire parti critiche o importanti della tua UI durante il combattimento contro un boss, raccomandiamo quindi di bloccarli."
L.blockGuildChallenge = "Blocca i popup delle sfide di Gilda"
L.blockGuildChallengeDesc = "I popup delle Sfide di Gilda vengono mostrati per vari avvisi, principalmente quando la tua gilda completa una spedizione eroica o una spedizione in modalità sfida.\n\nQuesti popup possono coprire parti critiche o importanti della tua UI durante il combattimento contro un boss, raccomandiamo quindi di bloccarli."
L.blockSpellErrors = "Blocca i messaggi di errore degli incantesimi"
L.blockSpellErrorsDesc = "Messaggi tipo \"Questo incantesimo non è ancora pronto\" che in genere vengono mostrati in alto nello schermo verranno bloccati."
L.blockZoneChanges = "Messaggi di cambio blocco zona"
L.blockZoneChangesDesc = "I messaggi mostrati al centro in alto dello schermo quando ti muovi in una nuova zona come '|cFF33FF99Roccavento|r' o '|cFF33FF99Orgrimmar|r' saranno bloccati."
L.audio = "Audio"
L.music = "Musica"
L.ambience = "Audio ambientale"
L.sfx = "Effetti audio"
L.errorSpeech = "Messaggi d'errore"
L.disableMusic = "Togli la musica (raccomandato)"
L.disableAmbience = "Togli i suoni ambientali (raccomandato)"
L.disableSfx = "Togli gli effetti sonori (non raccomandato)"
L.disableErrorSpeech = "Togli Messaggi d'Errore (raccomandato)"
L.disableAudioDesc = "L'opzione '%s' nel pannello delle opzioni del suono di WoW's verrà disabilitata, per riabilitarla quando lo scontro con il boss si è concluso. Questo ti aiuta a focalizzarti sui suoni di avviso di BigWigs."
L.blockTooltipQuests = "Blocca tooltip obbiettivi missione"
L.blockTooltipQuestsDesc = "Quando devi uccidere un boss per una missione, vedrai qualcosa come '0/1 completato' nel tooltip quando porti il mouse sopra il boss. Questa opzione lo disabilita durante il combattimento, evitando che il tooltip diventi troppo grande."
L.blockObjectiveTracker = "Nascondi registro missioni"
L.blockObjectiveTrackerDesc = "Il registro delle missioni verrà nascosto durante lo scontro con il boss per liberare spazio sullo schermo.\n\nNON FUNZIONA se ti trovi in una Mitica+ o se stai tracciando un'impresa."

L.blockTalkingHead = "Nascondi popup PNG 'Testa Parlante'"
L.blockTalkingHeadDesc = "La 'Testa Palante' è una finestra popup di dialogo composta dalla testa di un PNG e una finestra di testo nella parte inferiore dello schermo che |cffff4411a volte|r mostra quando un PNG sta parlando.\n\nPuoi scegliere in quale tipo di istanza bloccare la sua comparsa.\n\n|cFF33FF99Nota importante:|r\n 1) Questa funzionalità permetterà sempre al PNG di parlare.\n 2) Solo alcune teste parlanti verranno bloccate. Qualsiasi cosa speciale o unica, come una quest non ripetibile, non verrà bloccata."
L.blockTalkingHeadDungeons = "Spedizioni Normali & Eroiche"
L.blockTalkingHeadMythics = "Spedizioni Mitiche & Mitiche+"
L.blockTalkingHeadRaids = "Incursioni"
L.blockTalkingHeadTimewalking = "Viaggi nel Tempo (Spedizioni & Incursioni)"
L.blockTalkingHeadScenarios = "Scenari"
L.blockTalkingHeadDelves = "Scorribande"

L.redirectPopups = "Reindirizza i banner popup nelle su bigwigs"
L.redirectPopupsDesc = "I banner popup in mezzo al tuo schermo per esempio '|cFF33FF99slot della Gran Banca sbloccato|r' verrano invece visualizzati come messaggi BigWigs. Questi banner possono essere abbastanza grandi, durare molto, e bloccare la possibilità di cliccarci attraverso."
L.redirectPopupsColor = "Colore dei messaggi reindirizzati"
L.blockDungeonPopups = "Blocca i banner popup dei dungeon"
L.blockDungeonPopupsDesc = "I banner popup mostrati quando entri in un dungeon a volte possono contenere messaggi molto lunghi. Abilitando questa impostazione li bloccherà completamente."
L.itemLevel = "Livello oggetto: %d"
--L.newRespawnPoint = "New Respawn Point"
L.playerLevel = "Livello %d"

L.userNotifySfx = "Gli Effetti sonori sono disabilitati dal Blocco Boss, li riattivo forzatamente."
L.userNotifyMusic = "La Musica è stata disabilitata dal Blocco Boss, la riattivo forzatamente."
L.userNotifyAmbience = "Gli Effetti Ambientali sono disabilitati dal Blocco Boss, li riattivo forzatamente."
L.userNotifyErrorSpeech = "I messaggi di Errore sono disabilitati dal Blocco Boss, li riattivo forzatamente."

L.subzone_grand_bazaar = "Gran Bazar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "Porto di Zandalar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "Transetto Orientale" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "Colori"

L.text = "Testo"
L.textShadow = "Ombra Testo"
L.expiring_normal = "Normale"
--L.expiring = "Expiring"
L.emphasized = "Enfatizzato"

L.resetColorsDesc = "Reimposta i colori qui sopra ai parametri originali."
L.resetAllColorsDesc = "Se hai modificato qualsiasi parametro dei combattimenti, questo pulsante riporterà TUTTO alle impostazioni originali."

L.red = "Rosso"
L.redDesc = "Avvisi generali di combattimento."
L.blue = "Blu"
L.blueDesc = "Avvisi per effetti diretti, come una magia su di te."
L.orange = "Arancione"
L.yellow = "Giallo"
L.green = "Verde"
L.greenDesc = "Avvisi per effetti benefici, come una magia rimossa da te."
L.cyan = "Azzurro"
L.cyanDesc = "Avvisi per modifiche di stato come un cambio di fase."
L.purple = "Viola"
L.purpleDesc = "Avvisi per abilità specifiche da difensore come un maleficio sul tank."

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "Testo conto alla rovescia"
L.textCountdownDesc = "Mostra un conteggio visuale durante il conto alla rovescia."
L.countdownColor = "Colore conto alla rovescia"
L.countdownVoice = "Voce contro alla rovescia"
L.countdownTest = "Test conto alla rovescia"
L.countdownAt = "Conto alla rovescia in... (secondi)"
L.countdownAt_desc = "Scegli quanto tempo dovrebbe rimanere su un'abilità di un boss (in secondi) quando inizia il conto alla rovescia."
L.countdown = "Conto alla rovescia"
L.countdownDesc = "La funzionalità Conto alla rovescia prevede un conteggio scritto e un messaggio audio. Raramente è abilitata come opzione predefinita, ma puoi abilitarla per qualsiasi abilità del boss nelle opzioni specifiche di quel boss."
L.countdownAudioHeader = "Conto alla Rovescia Audio"
L.countdownTextHeader = "Conto alla Rovescia Visivo"
L.resetCountdownDesc = "Reimposta tutte le impostazioni dei Conti alla Rovescia alle loro opzioni predefinite."
L.resetAllCountdownDesc = "Se hai scelto delle voci personalizzate in qualsiasi impostazione dei boss, questo pulsante le cancellerà TUTTE così come tutte le altre modifiche riportandole ai valori predefiniti."

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "InfoBox"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "Indirizza l'uscita dei messaggi sul visualizzatore di Messaggi Normali di BigWigs. Questa visualizzazione supporta icone, colori e può visualizzare fino a 4 messaggi sullo schermo. I messaggi più recenti cresceranno in dimensioni per avvertire l'utente."
L.emphasizedSinkDescription = "Indirizza l'uscita dei messaggi attraverso il visualizzatore di Messaggi ENFATIZZATI di BigWigs. Questo metodo supporta testi, colori e può visualizzare un solo messaggio per volta."
L.toggleMessagesAnchorsBtnShow_desc = "Mostra tutti i punti di ancoraggio, permettendoti di muovere i messaggi."

L.testMessagesBtn = "Create Messaggio di Prova"
L.testMessagesBtn_desc = "Crea un messaggio per testare le tue impostazioni di visualizzazione attuali."

L.bwEmphasized = "BigWigs Enfatizzato"
L.messages = "Messaggi"
L.emphasizedMessages = "Messaggi Enfatizzati"
L.emphasizedDesc = "Lo scopo dei messaggi enfatizzati è richiamare la tua attenzione con un messaggio a grandezza maggiore rispetto al solito. Raramente è abilitata come opzione predefinita, ma puoi abilitarla per qualsiasi abilità del boss nelle opzioni specifiche di quel boss."
L.uppercase = "TUTTO MAIUSCOLO"
L.uppercaseDesc = "Tutti i messaggi enfatizzati verranno convertiti in MAIUSCOLO."

L.useIcons = "Usa Icone"
L.useIconsDesc = "Mostra le icone accanto ai messaggi."
L.classColors = "Colore delle Classi"
L.classColorsDesc = "I messaggi possono contenere i nomi dei giocatori. Attivando questa opzione verranno colorati con il colore della classe."
L.chatFrameMessages = "Messaggi Riquadro Chat"
L.chatFrameMessagesDesc = "Invia tutti i messaggi di BigWigs alla chat oltre che nei settaggi di visualizzazione."
--L.chatFrameChoice = "Choose Chat Frame"
--L.chatFrame = "Chat Frame %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "Dimensione Carattere"
L.none = "Nessuno"
L.thin = "Fine"
L.thick = "Spesso"
L.outline = "Sottolineato"
L.monochrome = "Monocromatico"
L.monochromeDesc = "Abilita il flag monocromatico, rimuovendo ogni effetto di smussatura degli angoli dei caratteri."
L.fontColor = "Colore carattere"
--L.slugRendering = "Slug Rendering"
--L.slugRenderingDesc = "Fonts are rendered using the slug library. This can sometimes make fonts look sharper at large sizes, but can change the size of the outline. |cFF33FF99See sluglibrary.com for more info.|r"

L.displayTime = "Tempo di Visualizzazione"
L.displayTimeDesc = "Per quanto tempo deve essere visualizzato il messaggio, in secondi."
L.fadeTime = "Tempo di Scomparsa"
L.fadeTimeDesc = "Dopo quanti secondi il messaggio deve scomparire, in secondi."

--L.messagesOptInHeaderOff = "Boss mod messages 'opt-in' mode: Enabling this option will turn off messages across ALL of your boss modules.\n\nYou will need to go through each one and manually turn on the messages you want.\n\n"
--L.messagesOptInHeaderOn = "Boss mod messages 'opt-in' mode is |cFF33FF99ACTIVE|r. To see boss mod messages, go into the settings of a specific boss ability and turn on the '|cFF33FF99Messages|r' option.\n\n"
--L.messagesOptInTitle = "Boss mod messages 'opt-in' mode"
--L.messagesOptInWarning = "|cffff4411WARNING!|r\n\nEnabling 'opt-in' mode will turn off messages across ALL of your boss modules. You will need to go through each one and manually turn on the messages you want.\n\nYour UI will now reload, are you sure?"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "Barre delle unità"
L.testNameplateIconBtn = "Mostra Icona di Prova"
L.testNameplateIconBtn_desc = "Crea un icona di prova per testare le tue impostazioni di visualizzazione attuali sulla barra dell' unità bersaglio."
L.testNameplateTextBtn = "Mostra Testo di Prova"
L.testNameplateTextBtn_desc = "Crea un testo di prova per visualizzare le tue impostazioni di visualizzazione attuali sulla barra dell'unità bersaglio."
L.stopTestNameplateBtn = "Ferma I test"
L.stopTestNameplateBtn_desc = "Ferma le icone e testi di prova sulle tue barre delle unità."
L.noNameplateTestTarget = "Devi avere un bersaglio ostile che è attaccabile per testare questa funzionalità delle barre delle unità"
L.anchoring = "Ancoraggio"
L.growStartPosition = "Cresci dalla posizione iniziale"
L.growStartPositionDesc = "Posizione di partenza della prima icona."
L.growDirection = "Direzione di Crescità"
L.growDirectionDesc = "La direzione in cui le icone cresceranno dalla posizione iniziale."
L.iconSpacingDesc = "Modifica lo spazio fra ogni icona."
L.nameplateIconSettings = "Impostaizoni Icone"
L.keepAspectRatio = "Mantieni le proporzioni"
L.keepAspectRatioDesc = "Mantieni le proporzioni dell'icona a 1:1 invece di espanderla per riempire l'area del riquardo."
L.iconColor = "Colore Icona"
L.iconColorDesc = "Cambia il colore della grafica dell'icona."
L.desaturate = "Desatura"
L.desaturateDesc = "Desatura la grafica dell'icona."
L.zoom = "Zoom"
L.zoomDesc = "Zoom della grafica dell' icona."
L.showBorder = "Mostra Contorno"
L.showBorderDesc = "Mostra un contorno intorno all'icona."
--L.border = "Border"
L.borderColor = "Colore del contorno"
L.borderSize = "Dimensione del contorno"
--L.borderOffset = "Border Offset"
--L.borderName = "Border Name"
--L.borderDispelColor = "Color border by dispel type"
L.showNumbers = "Mostra numeri"
L.showNumbersDesc = "Mostra numeri sull'icona."
L.cooldown = "Recupero"
--L.cooldownEmphasizeHeader = "By default, Emphasize is disabled (0 seconds). Setting it to 1 second or higher will enable Emphasize. This will allow you to set a different font color and font size for those numbers."
L.showCooldownSwipe = "Mostra Linea"
L.showCooldownSwipeDesc = "Mostra una linea sull'icona quando il recupero è in corso."
L.showCooldownEdge = "Mostra orlo"
L.showCooldownEdgeDesc = "Mostra un orlo sull'icona quando il recupero è in corso."
L.inverse = "Invertito"
L.inverseSwipeDesc = "Inverti le animazioni di recupero."
L.glow = "Splendore"
L.enableExpireGlow = "Abilità splendore allo scadere"
L.enableExpireGlowDesc = "Mostra uno splendore intorno all' icona quando il recupero è terminato."
L.glowColor = "Colore Splendore"
L.glowType = "Tipo di Splendore"
L.glowTypeDesc = "Cambia il tipo di splendore che viene mostrato intorno all' icona."
L.nameplateTextSettings = "Impostazioni testo"
L.fixate_test = "Fissato Prova" -- Text that displays to test on the frame
L.glowAt = "Inizia Spendlore (secondi)"
L.glowAt_desc = "Scegli quanti secondi di recupero rimanenti dovrebbero esserci quando lo splendore inizia a vedersi."
--L.offsetX = "Offset X"
--L.offsetY = "Offset Y"
--L.headerIconSizeTarget = "Icon size of your current target"
--L.headerIconSizeOthers = "Icon size of all other targets"
--L.headerIconPositionTarget = "Icon position of your current target"
--L.headerIconPositionOthers = "Icon position of all other targets"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "Spendlore Pixel"
L.autocastGlow = "Splendore cast automatico"
L.buttonGlow = "Splendore bottone"
L.procGlow = "Splendore proc"
L.speed = "Velocità"
L.animation_speed_desc = "La velocità con cui l'animazione dello splendore viene visualizzata."
L.lines = "Linee"
L.lines_glow_desc = "Il numoer di linee nell'animazione dello splendore."
L.intensity = "Intensità"
L.intensity_glow_desc = "L'intensità dell'effeto dello splendore, più alto vuol dire più scintille."
L.length = "Lunghezza"
L.length_glow_desc = "La lunghezza delle linee nell'animazione splendore."
L.thickness = "Spessore"
L.thickness_glow_desc = "Lo spessore delle linee nell'animazione dello splendore."
L.scale = "Scala"
L.scale_glow_desc = "La Scala delle scintille presenti nell'animazione."
L.startAnimation = "Inizia Animazione"
L.startAnimation_glow_desc = "Questo Splendore ha un animazione iniziale, questo abilità/disabilità questa animazione."

--L.nameplateOptInHeaderOff = "\n\n\n\nBoss mod nameplates 'opt-in' mode: Enabling this option will turn off nameplates across ALL of your boss modules.\n\nYou will need to go through each one and manually turn on the nameplates you want.\n\n"
--L.nameplateOptInHeaderOn = "\n\n\n\nBoss mod nameplates 'opt-in' mode is |cFF33FF99ACTIVE|r. To see boss mod nameplates, go into the settings of a specific boss ability and turn on the '|cFF33FF99Nameplates|r' option.\n\n"
--L.nameplateOptInTitle = "Boss mod nameplates 'opt-in' mode"
--L.nameplateOptInWarning = "|cffff4411WARNING!|r\n\nEnabling 'opt-in' mode will turn off nameplates across ALL of your boss modules. You will need to go through each one and manually turn on the nameplates you want.\n\nYour UI will now reload, are you sure?"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "Indicatore di Distanza Personalizzato"
L.proximityTitle = "%d m / %d |4giocatore:giocatori;" -- yd = yards (short)
L.proximity_name = "Prossimità"
L.soundDelay = "Ritardo del Suono"
L.soundDelayDesc = "Specifica per quanto tempo BigWigs dovrebbe aspettare per ripetere il suono quando qualcuno è vicino a te."

L.close = "Chiudi"
L.closeProximityDesc = "Chiude il Monitor di Prossimità.\n\nPer disabilitarlo completamente per tutti gli incontri, devi andare nelle impostazioni dei singoli combattimenti e disabilitare l'opzione 'Prossimità."
L.lock = "Blocca"
L.lockDesc = "Blocca il Monitor, impedendo che venga spostato e ridimensionato."
L.title = "Titolo"
L.titleDesc = "Visualizza o nasconde il titolo."
L.background = "Sfondo"
L.backgroundDesc = "Visualizza o nasconde il titolo."
L.toggleSound = "Abilita Suono"
L.toggleSoundDesc = "Abilita quando il monitor di prossimità deve emettere un suono se sei troppo vicino ad altri giocatori."
L.soundButton = "Pulsante del Suono"
L.soundButtonDesc = "Visualizza o nasconde il pulsante del Suono."
L.closeButton = "Pulsante di Chiusura"
L.closeButtonDesc = "Visualizza o nasconde il pulsante di Chiusura."
L.showHide = "Visulizza/Nascondi"
L.abilityName = "Nome dell'Abilità"
L.abilityNameDesc = "Visualizza o nasconde il nome dell'abilità sopra la finestra."
L.tooltip = "ToolTip"
L.tooltipDesc = "Visualizza o nasconde il tooltip dell'abilità nel display di prossimità ed è strettamente legato all'abilità del boss."

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "Tipo di conto alla rovescia"
L.combatLog = "Registro di combattimento automatico"
L.combatLogDesc = "Inizia a registrare il combattimento automaticamente quando parte un pull timer e lo interrompe quando termina lo scontro."

L.pull = "Ingaggio"
L.engageSoundTitle = "Riproduci un suono quando inizia il combattimento con un boss"
L.pullStartedSoundTitle = "Riproduci un suono quando comincia il timer di ingaggio"
--L.pullStartedMessageTitle = "Show a message when the pull timer is started"
L.pullFinishedSoundTitle = "Riproduci un suono quando termina il timer di ingaggio"
L.pullStartedBy = "Time di ingaggio iniziato da %s."
L.pullStopped = "Timer ingaggio cancellato da %s."
L.pullStoppedCombat = "Timer ingaggio cancellato perchè è iniziato il combattimento."
L.pullIn = "Ingaggio tra %d sec"
L.sendPull = "Manda un timer di ingaggio al tuo gruppo."
L.wrongPullFormat = "Formato di timer di ingaggio non valido. Un formato corretto è: /pull 5"
L.countdownBegins = "Inizia Conto alla Rovescia"
L.countdownBegins_desc = "Scegli quanto tempo dovrebbe rimanere al timer di Ingaggio (in secondi) quando inizia il conto alla rovescia."
--L.pullExplainer = "\n|cFF33FF99/pull|r will start a normal pull timer.\n|cFF33FF99/pull 7|r will start a 7 second pull timer, you can use any number.\nAlternatively, you can also set a keybinding below.\n\n"
--L.pullKeybindingDesc = "Choose a keybinding for starting a pull timer."

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "Icone"
L.raidIconsDescription = "Alcuni combattimenti possono includere elementi come bombe su giocatori specifici, un giocatore inseguito da qualcosa, o un giocatore che può essere fondamentale seguire. Qui puoi personalizzare quali Simboli devono essere applicati sui giocatori\n\nSe uno scontro ha una sola abilità che deve essere marchiata, verrà usata solo la prima icona. Un'icona non verrà mai usata due volte per due abilità differenti nello stesso scontro, e tutte queste abilità useranno la stessa icona negli scontri successivi.\n\n|cffff4411Da segnalare che se un giocatore è stato marchiato manualmente, BigWigs non cambierà mai quell'icona.|r"
L.primary = "Primario"
L.primaryDesc = "Il primo Simbolo che l'automazione del combattimento dovrebbe usare."
L.secondary = "Secondario"
L.secondaryDesc = "Il secondo Simbolo che l'automazione del combattimento dovrebbe usare."

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "Suoni"
L.soundsDesc = "BigWigs usa il canale audio 'Master' per riprodurre tutti i suoni. Se il suono risulta troppo debole o alto, apri le impostazioni audio di WoW e aggiusta il 'Volume principale' ad un livello soddisfacente per te.\n\nSotto puoi configurare globalmente i vari suoni riprodotti per specifiche azioni, o impostare 'Nessuno' per disabilitarli. Se vuoi solo cambiare un suono per un'abilità specifica di un boss, puoi farlo dal pannello opzioni per quel boss.\n\n"
L.oldSounds = "Vecchi Suoni"

L.Alarm = "Allarme"
L.Info = "Informazioni"
L.Alert = "Avvertimento"
L.Long = "Lungo"
L.Warning = "Avviso"
L.onyou = "Un'Incantesimo, un potenziamento o un depotenziamento su di te"
L.underyou = "Devi muoverti fuori dall'incantesimo sotto di te"
L.privateaura = "Quando una 'Aura Privata' è su di te"

L.customSoundDesc = "Riproduci il suono personalizzato scelto invece che quelli proposti dal modulo."
L.resetSoundDesc = "Reimposta i suoni precedenti ai loro valori predefiniti."
L.resetAllCustomSound = "Se hai personalizzzato i suoni per qualsiasi boss, questo pulsante reimposterà TUTTI i suoni predefiniti e quindi verranno usati i suoni definiti qui."
--L.soundResetPrint = "The module '|cFF436EEE%s|r' uses a custom sound called '|cFF436EEE%s|r' that no longer exists. Resetting to default."

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "Statistiche del Boss"
--L.bossStatsDescription = "Recording of various boss-related statistics such as the amount of times you were victorious, the amount of times you were defeated, date of first victory, and the fastest victory. Queste statistiche possono essere viste nella finestra di configurazione di ogni singolo boss, ma saranno nascoste per quei boss di cui non c'é nessuna informazione statistica."
L.createTimeBar = "Mostra la barra 'Miglior Tempo'"
L.bestTimeBar = "Migliore"
L.healthPrint = "Salute: %s."
L.healthFormat = "%s (%.1f%%)"
L.chatMessages = "Messaggi Riquadro Chat"
L.newFastestVictoryOption = "Nuova vittoria più veloce"
L.victoryOption = "Sei stato vittorioso"
L.defeatOption = "Sei stato Sconfitto"
L.bossHealthOption = "Salute Boss"
L.bossVictoryPrint = "Sei stato vittorioso contro '%s' dopo %s." -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "Sei stato sconfitto da '%s' dopo %s." -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "Nuova vittoria più veloce: (-%s)" -- New fastest victory: (-COMBAT_DURATION)

-----------------------------------------------------------------------
-- Timeline.lua
--

--L.timeline = "Timeline"
--L.blizzTimelineSettings = "Blizzard Timeline Settings"
--L.blizzTimelineSettingsNote = "|cffff4411These options just control the Blizzard settings and are here as a convenience.|r"
--L.enableBlizzTimeline = "Enable Blizz timeline"
--L.enableBlizzTimelineDesc = "This will show all boss encounter timers on the Blizzard timeline."
--L.show_bars = "Show Bars From"
--L.bigwigsEnhancedTimers = "BigWigs enhanced timers displayed as BigWigs bars |cFF33FF99(recommended)|r"
--L.blizzBasicAsBars = "Blizzard basic timers displayed as BigWigs bars"
--L.blizzBasicAsBlizzTimeline = "Blizzard basic timers displayed on the Blizzard timeline"
--L.developerMode = "Developer Mode"
--L.enhancedModeWarning = "WARNING!\n\nDisabling enhanced mode will disable many BigWigs features, including:\n\nBar colors, spell renames, counters, custom sound/voice, countdowns, bars on/off, extra messages, etc."
--L.blizzTimelineEnhancedWarning = "WARNING!\n\nThe Blizzard timeline doesn't support BigWigs enhanced features. You will NOT get renamed spells and you will see inaccurate timers.\n\nAre you sure you want to enable it?"

-----------------------------------------------------------------------
-- Victory.lua
--

L.Victory = "Vittoria"
L.victoryHeader = "Configura le azioni da eseguire quando sconfiggi un boss."
L.victorySound = "Riproduci un suono quando hai vinto"
L.victoryMessages = "Mostra i messaggi alla sconfitta di un boss"
L.victoryMessageBigWigs = "Mostra il messaggio BigWigs"
L.victoryMessageBigWigsDesc = "Il messaggio BigWigs è un semplice \"Il boss è stato sconfitto\"."
L.victoryMessageBlizzard = "Mostra il messaggio Blizzard"
L.victoryMessageBlizzardDesc = "Il messaggio Blizzard è un'animazione molto grande \"Il boss è stato sconfitto\" al centro dello schermo."
L.defeated = "%s è stato sconfitto!"

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "Fallimento"
L.wipeSoundTitle = "Riproduci un suono dopo un tentativo fallito"
L.respawn = "Rinascita"
L.showRespawnBar = "Mostra barra di rinascita"
L.showRespawnBarDesc = "Mostra una barra dopo un fallimento dal boss che mostra il tempo rimanente prima che il boss ricompaia."
