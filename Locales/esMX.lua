local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "esMX")
if not L then return end

L.tempRenameFeat = "Ahora puedes |cFF436EEErenombrar|r cualquier habilidad de jefe abriendo sus ajustes avanzados (>>) y haciendo clic en la pestaña de renombres."

-- API.lua
L.showAddonBar = "El addon '|cFF436EEE%s|r' creó la barra '%s'."
L.requestAddonProfile = "El addon '|cFF436EEE%s|r' acaba de hacer una copia de tu cadena de exportación para el perfil llamado |cFF33FF99'%s'|r."
L.shortMinutesAndSeconds = "%d Min %d Seg" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d Seg" -- 28 Seconds
L.shortSubTenSeconds = "%.1f Seg" -- 3.2 Seconds
L.accept = "Aceptar"
L.cancel = "Cancelar"
L.confirm_profile_swap = "El addon |cFF436EEE\"%s\"|r quiere cambiar automáticamente tu perfil de BigWigs a otro perfil llamado:\n\n|cFF33FF99\"%s\"|r\n\n¿Seguro que quieres hacer esto?"

-- Core.lua
L.berserk = "Enfurecer"
L.berserk_desc = "Muestra un contador que avisa cuando el jefe entrará en enfurecimiento."
L.altpower = "Indicador de poder alternativo"
L.altpower_desc = "Muestra la ventana de poder alternativo, que indica la cantidad de poder alternativo que tienen los miembros de tu grupo."
L.infobox = "Caja de información"
L.infobox_desc = "Muestra un marco con información relacionada con el encuentro."
L.stages = "Fases"
L.stages_desc = "Activa las funciones relacionadas con las fases del jefe como cambios de fase, barras de temporizador de duración de fase, etc."
L.warmup = "Calentamiento"
L.warmup_desc = "Tiempo hasta que el combate con el jefe comience."
L.proximity = "Pantalla de proximidad"
L.proximity_desc = "Muestra la ventana de proximidad cuando sea apropiado para este encuentro, enumerando los jugadores que están demasiado cerca de ti."
L.adds = "Esbirros"
L.adds_desc = "Activa las funciones relacionadas con los esbirros que aparecerán durante un encuentro con un jefe."
L.health = "Salud"
L.health_desc = "Activa las funciones para mostrar varios datos de salud durante un encuentro con un jefe."
L.energy = "Energía"
L.energy_desc = "Activa las funciones para mostrar varios datos de energía durante un encuentro con un jefe."
--L.flight = "Flight Timer"
--L.flight_desc = "Show how long a flight will take."

L.already_registered = "|cffff0000ATENCIÓN:|r |cff00ff00%s|r (|cffffff00%s|r) ya existe ese módulo en BigWigs, pero está intentando registrarlo de nuevo. Esto normalmente ocurre cuando tienes varias copias de este módulo en tu carpeta de addons posiblemente por una actualización fallida. Es recomendable que borres la carpeta de BigWigs y lo reinstales por completo."

-- Loader / Options.lua
L.okay = "Aceptar"
L.officialRelease = "Estás usando la versión oficial de BigWigs %s (%s)."
L.alphaRelease = "Estás usando la VERSIÓN ALFA de BigWigs %s (%s)."
L.sourceCheckout = "Estás usando la versión de BigWigs %s directamente del repositorio."
L.littlewigsOfficialRelease = "Estás usando la versión oficial de LittleWigs (%s)."
L.littlewigsAlphaRelease = "Estás usando la VERSIÓN ALFA de LittleWigs (%s)."
L.littlewigsSourceCheckout = "Estás usando la versión de LittleWigs directamente del repositorio."
L.guildRelease = "Estás usando la versión %d de BigWigs hecha para tu hermandad, basada en la versión %d del addon oficial."
L.getNewRelease = "Tu BigWigs está desactualizado (/bwv) pero puedes actualizarlo fácilmente con el cliente de CurseForge. También puedes actualizarlo manualmente desde curseforge.com o addons.wago.io."
L.warnTwoReleases = "¡Tu BigWigs está 2 versiones desactualizado! Tu versión puede tener fallos, faltarle características, o temporizadores incorrectos. Es muy recomendable que lo actualices."
L.warnSeveralReleases = "¡|cffff0000Tu BigWigs está desactualizado %d actualizaciones! Te recomendamos MUCHÍSIMO que lo actualices cuanto antes para prevenir problemas de sincronización con otros jugadores.|r"
L.warnOldBase = "Estás usando la versión de hermandad de BigWigs (%d), pero tu versión base (%d) está %d versiones desactualizada. Esto puede provocar problemas."

L.tooltipHint = "|cffeda55fClic derecho|r para acceder a las opciones."
L.activeBossModules = "Módulos de jefes activos:"

L.oldVersionsInGroup = "Hay personas en tu grupo con |cffff0000versiones antiguas|r de BigWigs. Puedes obtener más detalles con /bwv."
L.upToDate = "Actualizado:"
L.outOfDate = "Desactualizado"
L.dbmUsers = "Jugadores con DBM:"
L.noBossMod = "Sin boss mod:"
L.offline = "Desconectado"

L.missingAddOnPopup = "¡Falta el addon |cFF436EEE%s|r!"
L.missingAddOnRaidWarning = "¡Falta el addon |cFF436EEE%s|r! No se mostrarán contadores en esta zona."
L.outOfDateAddOnPopup = "¡El addon |cFF436EEE%s|r está desactualizado!"
L.outOfDateAddOnRaidWarning = "¡El addon |cFF436EEE%s|r está desactualizado! Tienes la versión v%d.%d.%d siendo que la última es v%d.%d.%d!"
L.disabledAddOn = "Tienes el addon |cFF436EEE%s|r desactivado, los contadores no se mostrarán."
L.removeAddOn = "Por favor elimina '|cFF436EEE%s|r' ya que está siendo reemplazado por '|cFF436EEE%s|r'."
L.outOfDateContentPopup = "¡CUIDADO!\nActualizaste |cFF436EEE%s|r pero también necesitas actualizar el addon principal de |cFF436EEEBigWigs|r.\nIgnorar esto significa que no funcionará correctamente."
L.outOfDateContentRaidWarning = "|cFF436EEE%s|r requiere la versión %d del addon principal de |cFF436EEEBigWigs|r para que funcione correctamente, pero tú tienes la versión %d."
L.addOnLoadFailedWithReason = "BigWigs falló al cargar el addon |cFF436EEE%s|r por la siguiente razón: %q. ¡Avisa a los desarrolladores de BigWigs!"
L.addOnLoadFailedUnknownError = "BigWigs ha encontrado un error al cargar el addon |cFF436EEE%s|r. ¡Avisa a los desarrolladores de BigWigs!"
L.newFeatures = "Nuevas características de BigWigs:"
L.parentheses = "%s (%s)"

L.expansionNames = {
	"Clásico", -- Classic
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
	["LittleWigs_Delves"] = "Abismos",
	["LittleWigs_CurrentSeason"] = "Temporada actual",
}
L.dayNamesShort = {
	"DOM", -- Sunday
	"LUN", -- Monday
	"MAR", -- Tuesday
	"MIÉ", -- Wednesday
	"JUE", -- Thursday
	"VIE", -- Friday
	"SÁB", -- Saturday
}
L.dayNames = {
	"Domingo",
	"Lunes",
	"Martes",
	"Miércoles",
	"Jueves",
	"Viernes",
	"Sábado",
}
L.monthNames = {
	"Enero",
	"Febrero",
	"Marzo",
	"Abril",
	"Mayo",
	"Junio",
	"Julio",
	"Agosto",
	"Septiembre",
	"Octubre",
	"Noviembre",
	"Diciembre",
}
L.dateFormat = "%s %d %s %d" -- Date format: "Monday 1 January 2025"

-- Media.lua (These are the names of the sounds in the dropdown list in the "sounds" section)
L.Beware = "Cuidado (Algalon)"
L.FlagTaken = "Bandera tomada (JcJ)"
L.Destruction = "Destrucción (Kil'jaeden)"
L.RunAway = "Corre pequeña (El Lobo Feroz)"
L.spell_on_you = "BigWigs: Habilidad en ti"
L.spell_under_you = "BigWigs: Habilidad debajo de ti"
L.simple_no_voice = "Simple (Sin voz)"

-- Options.lua
L.options = "Opciones"
L.optionsKey = "ID: %s" -- The ID that messages/bars/options use
L.raidBosses = "Jefes de Banda"
L.dungeonBosses = "Jefes de Calabozo"
L.introduction = "Bienvenido a BigWigs. Abróchate el cinturón y come maníes mientras disfrutas del paseo. De manera no intrusiva te ayudará a preparar ese nuevo encuentro de banda como una cena de 7 platos para tu grupo de banda."
L.sound = "Sonido"
L.minimapIcon = "Ícono del minimapa"
L.minimapToggle = "Cambia entre mostrar/ocultar el ícono en el minimapa."
L.compartmentMenu = "Sin ícono de compartimento"
L.compartmentMenu_desc = "Al desactivar esta opción, BigWigs aparecerá en el menú de compartimento de addons. Recomendamos dejar esta opción activada."
L.configure = "Configurar"
L.resetPositions = "Restablecer posiciones"
L.selectEncounter = "Seleccionar encuentro"
--L.primary_aura_spellId = "Primary spell ID: %d"
--L.secondary_aura_spellIds = "Secondary spell ID(s): %s"
--L.auraDispelType = "Dispel type: %s"
L.auraDispel_magic = "Magia"
L.auraDispel_curse = "Maldición"
L.auraDispel_disease = "Enfermedad"
L.auraDispel_poison = "Veneno"
L.auraDispel_bleed = "Sangrado"
--L.auraMechanic = "Mechanic: %s"
L.auraMechanic_charmed = "Embelesado"
L.auraMechanic_disoriented = "Desorientado"
L.auraMechanic_disarmed = "Desarmado"
L.auraMechanic_distracted = "Distraído"
L.auraMechanic_fleeing = "Huyendo"
L.auraMechanic_knockbacked = "Repelido"
L.auraMechanic_rooted = "Enraizado"
L.auraMechanic_slowed = "Pacificado"
L.auraMechanic_silenced = "Silenciado"
L.auraMechanic_asleep = "Dormido"
L.auraMechanic_snared = "Frenado"
L.auraMechanic_stunned = "Aturdido"
L.auraMechanic_frozen = "Congelado"
L.auraMechanic_incapacitated = "Incapacitado"
L.auraMechanic_bleeding = "Sangrando"
L.auraMechanic_healing = "Sanando"
L.auraMechanic_polymorphed = "Polimorfado"
L.auraMechanic_banished = "Desterrado"
L.auraMechanic_shielded = "Protegido"
L.auraMechanic_shackled = "Aprisionado"
L.auraMechanic_mounted = "Montado"
L.auraMechanic_infected = "Infectado"
L.auraMechanic_turned = "Girado"
L.auraMechanic_horrified = "Horrorizado"
L.auraMechanic_invulnerable = "Invulnerable"
L.auraMechanic_interrupted = "Interrumpido"
L.auraMechanic_dazed = "Atontado"
L.auraMechanic_discovery = "Descubriendo"
L.auraMechanic_sapped = "Aporreado"
L.auraMechanic_enraged = "Iracundo"
L.auraMechanic_wounded = "Herido"
L.auraMechanic_taunted = "Provocado"
--L.onApplied = "On Applied"
--L.onDose = "On Dose"
--L.onRemoved = "On Removed"
L.listAbilities = "Listar las habilidades en el chat"
L.parenthesesID = "%s |cffA5A5A5(ID: %s)|r"

L.dbmFaker = "Fingir que estoy usando DBM"
L.dbmFakerDesc = "Si un usuario de DBM hace un chequeo de versión para ver quién está usando DBM, ellos te verán en la lista. Muy útil para hermandades que obligan a usar DBM."
L.zoneMessages = "Mostrar mensajes de la zona"
L.zoneMessagesDesc = "Al desactivar esto, dejará de mostrar mensajes cuando entres en una zona donde BigWigs tenga un módulo, pero no lo tengas instalado. Recomendamos que dejes esto activo, pues será la única notificación que recibirás si creamos módulos nuevos para una zona que encuentres útil."
L.englishSayMessages = "Mensajes de texto solo en inglés"
L.englishSayMessagesDesc = "Todos los mensajes de 'decir' y 'gritar' que envíes en el chat durante un encuentro con un jefe siempre estarán en inglés. Puede resultar útil si estás con un grupo de jugadores que mezclan idiomas."

L.slashDescTitle = "|cFFFED000Atajo de comandos:|r"
L.slashDescPull = "|cFFFED000/pull:|r Envía una cuenta regresiva de llamada al jefe a tu banda."
L.slashDescBreak = "|cFFFED000/break:|r Crea un temporizador de descanso para tu banda."
L.slashDescRaidBar = "|cFFFED000/raidbar:|r Envía una barra personalizada a tu banda."
L.slashDescLocalBar = "|cFFFED000/localbar:|r Crea una barra personal que solo puedes ver tú."
L.slashDescRange = "|cFFFED000/range:|r Abre el indicador de rango."
L.slashDescVersion = "|cFFFED000/bwv:|r Realiza un chequeo de versión de BigWigs."
L.slashDescConfig = "|cFFFED000/bw:|r Abre la configuración de BigWigs."

L.gitHubDesc = "|cFF33FF99BigWigs es de código abierto alojado en GitHub. Siempre estamos buscando gente para ayudarnos y cualquiera es bienvenido para inspeccionar nuestro código, hacer contribuciones y reportar errores. BigWigs es tan genial a día de hoy en gran parte por la gran comunidad de WoW que nos ayuda.|r"

L.BAR = "Barras"
L.MESSAGE = "Mensajes"
L.ICON = "Ícono"
L.SAY = "Decir"
L.FLASH = "Destello"
L.EMPHASIZE = "Enfatizar"
L.ME_ONLY = "En mí únicamente"
L.ME_ONLY_desc = "Cuando activas esta opción los mensajes para esta habilidad solo serán mostrados cuando te afecten. Por ejemplo, 'Bomba: Jugador' solo se mostrará si está en ti."
L.PULSE = "Pulso"
L.PULSE_desc = "Para complementar el destello de pantalla, también puedes tener un ícono relacionado con esta habilidad específica que se mostrará momentáneamente en el medio de la pantalla para tratar de atraer tu atención."
L.MESSAGE_desc = "La mayoría de las habilidades de los encuentros se presentan con uno o más mensajes que BigWigs mostrará en tu pantalla. Si desactivas esta opción, no se mostrará ningún mensaje asociado a esta opción."
L.BAR_desc = "Las barras serán mostradas en el momento apropiado. Si esta habilidad está acompañada por una barra que quieres ocultar, desactiva esta opción."
L.FLASH_desc = "Algunas habilidades son más importantes que otras. Si quieres ver un destello cuando esta habilidad sea inminente o usada, activa esta opción."
L.ICON_desc = "BigWigs puede marcar personajes afectados por habilidades con un ícono. Esto hace que sea más fácil detectarlos."
L.SAY_desc = "Las burbujas de chat son fáciles de ver. BigWigs usará un mensaje para anunciar a los jugadores cercanos sobre un efecto en ti."
L.EMPHASIZE_desc = "Activando esto enfatizará algunos mensajes asociados con esta habilidad, haciéndolos más grandes y visibles. Puedes ajustar el tamaño y la fuente de los mensajes enfatizados en las opciones principales debajo de \"Mensajes\"."
L.PROXIMITY = "Ventana de proximidad"
L.PROXIMITY_desc = "La ventana de proximidad se ajustará específicamente para esa habilidad para que sepas de un vistazo si estás a salvo o no."
L.ALTPOWER = "Indicador de poder alternativo"
L.ALTPOWER_desc = "Algunos encuentros usarán la mecánica de poder alternativo en jugadores de tu grupo. El indicador de poder alternativo proporciona un breve repaso sobre quien tiene menos/más poder alternativo, lo que puede ser útil para tácticas o asignaciones específicas."
L.TANK = "Tanques únicamente"
L.TANK_desc = "Algunas habilidades son importantes solo para tanques. Si quieres ver avisos para este tipo de habilidades independientemente de tu rol, desactiva esta opción."
L.HEALER = "Sanadores únicamente"
L.HEALER_desc = "Algunas habilidades son importantes solo para sanadores. Si quieres ver avisos para este tipo de habilidades independientemente de tu rol, desactiva esta opción."
L.TANK_HEALER = "solo Tanques y Sanadores"
L.TANK_HEALER_desc = "Algunas habilidades son importantes solo para tanques y sanadores. Si quieres ver advertencias para este tipo de habilidades independientemente de tu rol, desactiva esta opción."
L.DISPEL = "Disipables únicamente"
L.DISPEL_desc = "Si quieres ver avisos para esta habilidad incluso cuando no puedas disiparla, desactiva esta opción."
L.VOICE = "Voz"
L.VOICE_desc = "Si tienes un plugin de voz instalado, esta opción le permitirá reproducir un archivo de sonido que hable en este aviso para ti."
L.COUNTDOWN = "Cuenta regresiva"
L.COUNTDOWN_desc = "Si está activo, una cuenta regresiva vocal y visual será agregada para los últimos 5 segundos. Imagina a alguien contando hacia atrás \"5... 4... 3... 2... 1...\" con un número grande en el medio de la pantalla."
L.CASTBAR_COUNTDOWN = "Cuenta regresiva (solo barras de lanzamiento)"
L.CASTBAR_COUNTDOWN_desc = "Si está activado, se agregará una cuenta regresiva vocal y visual durante los últimos 5 segundos de las barras de lanzamiento."
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "Las habilidades de jefes suelen reproducir sonidos para ayudarte con ellas. Si desactivas esta opción, ningún sonido adjunto sonará."
L.CASTBAR = "Barras de lanzamiento"
L.CASTBAR_desc = "Las barras de lanzamiento se muestran a veces con ciertos jefes, normalmente para atraer la atención de que una habilidad crítica está en camino. Si esta habilidad está acompañada por una barra de lanzamiento que quieres ocultar, desactiva esta opción."
L.SAY_COUNTDOWN = "Decir cuenta regresiva"
L.SAY_COUNTDOWN_desc = "Las burbujas de chat son fáciles de detectar. BigWigs usará múltiples mensajes de cuenta regresiva para alertar a los que estén cerca de que una habilidad en ti está a punto de expirar."
L.ME_ONLY_EMPHASIZE = "Enfatizar (solo en mí)"
L.ME_ONLY_EMPHASIZE_desc = "Al activar esto enfatizará cualquier mensaje asociado con esta habilidad solo si se lanza sobre ti, mostrándolo más grande y visible."
L.NAMEPLATE = "Placa de nombre"
L.NAMEPLATE_desc = "Si se activa, algunas funciones, como íconos y texto relacionado con esta habilidad en concreto serán mostradas en tus placas de nombre. Esto hace mucho más fácil ver qué PNJ específicamente está lanzando la habilidad, cuando hay muchos PNJ lanzando la misma."
L.PRIVATE = "Aura privada"
L.PRIVATE_desc = "Las auras privadas no se pueden rastrear normalmente, pero el sonido \"sobre ti\" (aviso) se puede configurar en la pestaña Sonido."

L.advanced_options = "Opciones avanzadas"
L.back = "<< Volver"

L.tank = "|cFFFF0000Solo alertas para tanques.|r "
L.healer = "|cFFFF0000Solo alertas para sanadores.|r "
L.tankhealer = "|cFFFF0000Solo alertas para tanque y sanador.|r "
L.dispeller = "|cFFFF0000Alertas para disipables únicamente.|r "

L.renames = "Renombres"
L.noteLabel = "%s (|cFFFFFF99%s|r)"
L.renameLabel = "%s (|cFF3366FF%s|r)"
L.renameHeader = "Establece un nombre personalizado para la habilidad. Este texto se usará en lugar del nombre del hechizo en todos los mensajes y barras.\n\n"
L.spellName = "Nombre del hechizo"
L.spellNameResetDesc = "Esta habilidad tiene un nombre personalizado por defecto, haz clic en este botón para usar el nombre original (normalmente el nombre de un hechizo)."

-- Sharing.lua
L.import = "Importar"
L.import_info = "Después de ingresar la cadena de importación, puedes seleccionar qué opciones quieres importar.\nSi no hay opciones disponibles en la cadena de importación estas no podrán ser seleccionadas."
L.import_info_active = "Elige qué partes te gustaría importar y luego presiona el botón de importación."
L.import_info_none = "|cFFFF0000La cadena de importación está incorrecta o vencida (fuera de fecha).|r"
L.export = "Exportar"
L.export_core = "Exportar Núcleo"
L.export_info = "Selecciona qué opciones te gustaría exportar y compartir con los demás.\n\n|cffff4411Solo puedes compartir opciones generales, que no afectarán opciones de jefes.|r"
L.export_string = "Cadena de exportación"
L.export_string_desc = "Copia esta cadena de exportación de BigWigs si quieres compartir tus opciones."
L.import_string = "Cadena de importación"
L.import_string_desc = "Pega la cadena de importación de BigWigs que quieras importar aquí."
L.position = "Posición"
L.settings = "Opciones"
L.other_settings = "Otras opciones"
L.nameplate_settings_import_desc = "Importa todas las opciones de las placas de nombre."
L.nameplate_settings_export_desc = "Exporta todas las opciones de las placas de nombre."
L.position_import_bars_desc = "Importa la posición (anclajes) de las barras."
L.position_import_messages_desc = "Importa la posición (anclajes) de los mensajes."
L.position_import_countdown_desc = "Importa la posición (anclajes) de los contadores."
--L.position_import_auras_desc = "Import the position (anchors) of the auras."
L.position_export_bars_desc = "Exporta la posición (anclajes) de las barras."
L.position_export_messages_desc = "Exporta la posición (anclajes) de los mensajes."
L.position_export_countdown_desc = "Exporta la posición (anclajes) de los contadores."
--L.position_export_auras_desc = "Export the position (anchors) of the auras."
L.settings_import_bars_desc = "Importar las opciones generales, como tamaño, fuente, etc."
L.settings_import_messages_desc = "Importa las opciones generales de los mensajes, como tamaño, fuente, etc."
L.settings_import_countdown_desc = "Importa las opciones generales de los contadores, como tamaño, voz, fuente, etc."
--L.settings_import_auras_desc = "Import the general aura settings such as size, font, etc."
L.settings_export_bars_desc = "Exporta las opciones generales de las barras, como tamaño, fuente, etc."
L.settings_export_messages_desc = "Exporta las opciones generales de los mensajes, como tamaño, fuente, etc."
L.settings_export_countdown_desc = "Exporta las opciones generales de los contadores, como voz, tamaño, fuente, etc."
--L.settings_export_auras_desc = "Export the general aura settings such as size, font, etc."
L.colors_import_bars_desc = "Importa el color de las barras."
L.colors_import_messages_desc = "Importa el color de los mensajes."
L.color_import_countdown_desc = "Importa el color de los contadores."
L.colors_export_bars_desc = "Exporta el color de las barras."
L.colors_export_messages_desc = "Exporta el color de los mensajes."
L.color_export_countdown_desc = "Exporta el color de los contadores."
L.confirm_import = "Las opciones que seleccionaste para importar, reescribirán las opciones seleccionadas del perfil actual:\n\n|cFF33FF99\"%s\"|r\n\n¿Estás seguro que quieres hacer esto?"
L.confirm_import_addon = "El addon |cFF436EEE\"%s\"|r quiere importar de manera automática nuevas opciones para BigWigs que sobrescribirán las actuales del perfil:\n\n|cFF33FF99\"%s\"|r\n\n¿Estás seguro que quieres hacer esto?"
L.confirm_import_addon_new_profile = "El addon |cFF436EEE\"%s\"|r quiere de manera automática crear un nuevo perfil:\n\n|cFF33FF99\"%s\"|r\n\nAceptar esto, también creará un nuevo perfil."
L.confirm_import_addon_edit_profile = "El addon |cFF436EEE\"%s\"|r edita uno de tus perfiles:\n\n|cFF33FF99\"%s\"|r\n\nAceptar estos cambios hará que también cambies a este mismo."
L.no_string_available = "No hay cadena de importación para importar. Necesitas una cadena primero."
L.no_import_message = "No se importaron opciones."
L.import_success = "Importado: %s" -- Imported: Bar Anchors, Message Colors
L.imported_bar_positions = "Posiciones de barra"
L.imported_bar_settings = "Opciones de barra"
L.imported_bar_colors = "Colores de barra"
L.imported_message_positions = "Posiciones de los mensajes"
L.imported_message_settings = "Opciones de los mensajes"
L.imported_message_colors = "Colores de los mensajes"
L.imported_countdown_position = "Posiciones de los contadores"
L.imported_countdown_settings = "Opciones de los contadores"
L.imported_countdown_color = "Color de los contadores"
L.imported_nameplate_settings = "Opciones de las placas de nombre"
L.imported_mythicplus_settings = "Configuraciones de Mítica+"
L.mythicplus_settings_import_desc = "Importa todas las configuraciones de Mítica+"
L.mythicplus_settings_export_desc = "Exporta todas las configuraciones de Mítica+"
L.imported_battleres_settings = "Configuración de Resurrección en combate"
L.battleres_settings_import_desc = "Importa toda la configuración de Resurrección en combate."
L.battleres_settings_export_desc = "Exporta toda la configuración de Resurrección en combate."
--L.imported_auras_positions = "Auras Position"
--L.imported_auras_settings = "Auras Settings"
--L.imported_auras_sounds = "Auras Custom Sounds"
--L.auras_custom_sounds = "Custom Sounds"
--L.auras_custom_sounds_import_desc = "Import the custom aura sounds. This replaces all of your current custom aura sounds."
--L.auras_custom_sounds_export_desc = "Export the custom aura sounds."
L.imported_combattimer_settings = "Configuración de Temporizador de combate"
L.combattimer_settings_import_desc = "Importa toda la configuración de Temporizador de combate"
L.combattimer_settings_export_desc = "Exporta toda la configuración de Temporizador de combate"
--L.imported_lfgtimer_settings = "LFG Timer Settings"
--L.lfgtimer_settings_import_desc = "Import all LFG Timer settings."
--L.lfgtimer_settings_export_desc = "Export all LFG Timer settings."
--L.confirm_export_disabled_plugin = "You have |cFF33FF99\"%s\"|r disabled.\n\nExporting it will force-disable this feature for anyone importing this string, |cffff8000even if they want to use it|r.\n\nAre you sure you want to do this?"
--L.confirm_import_disabled_plugin = "The settings you are about to import for |cFF33FF99\"%s\"|r have it disabled.\n\nImporting them will disable it for you as well.\n\nAre you sure you want to do this?"
L.export_bosses = "Exportar jefes"
L.export_bosses_info = "Se exportará la configuración de todos los jefes de las zonas seleccionadas a continuación."
L.raids_section = "Bandas"
L.expansion_dungeons_section = "Mazmorras de la expansión"
L.seasonal_dungeons_section = "Mazmorras de la temporada"
L.confirm_import_addon_boss_settings = "El addon |cFF436EEE\"%s\"|r quiere cambiar automáticamente tu configuración de jefes de BigWigs para todos los jefes de las siguientes zonas:\n\n|cFFFFFF99%s|r\n\nEsto se aplicará al siguiente perfil:\n\n|cFF33FF99\"%s\"|r\n\n¿Estás seguro de que quieres hacer esto?"

-- InstanceSharing.lua
L.sharing_window_title = "Compartir configuración del jefe"
L.sharing_flags = "Configuración general"
L.sharing_flags_desc = "Importa configuraciones que controlan cosas como 'mostrar barra', 'reproducir sonido', 'mostrar mensaje', etc.\nCubren la mayoría de las casillas en la configuración de habilidades."
L.sharing_export_flags_desc = "Exporta configuraciones que controlan cosas como 'mostrar barra', 'reproducir sonido', 'mostrar mensaje', etc.\nCubren la mayoría de las casillas en la configuración de habilidades."
L.sharing_renames_desc = "Importa los renombres personalizados configurados."
L.sharing_export_renames_desc = "Exporta los renombres personalizados configurados."
L.sharing_sounds_desc = "Importa qué sonidos reproducir para las habilidades."
L.sharing_export_sounds_desc = "Exporta qué sonidos reproducir para las habilidades."
--L.sharing_auras_desc = "Import the configured aura sounds."
--L.sharing_export_auras_desc = "Export the configured aura sounds."
L.sharing_colors_desc = "Importa la configuración de colores para barras y mensajes."
L.sharing_export_colors_desc = "Exporta la configuración de colores para barras y mensajes."
L.confirm_instance_import = "La configuración seleccionada que estás a punto de importar sobrescribirá la configuración de tu perfil actualmente seleccionado:\n\n|cFF33FF99\"%s\"|r\n\nInstancia:\n|cFFBB66FF\"%s\"|r\n\n¿Seguro que quieres hacer esto?"
L.status_text_paste_import = "Pega una cadena de importación válida"
L.exporting_instance = "Exportando |cFFBB66FF%s|r" -- Exporting Molten Core
L.importing_instance = "Importando |cFFBB66FF%s|r" -- Importing Molten Core
L.share = "Compartir"

-- Statistics
L.statistics = "Estadísticas"
L.defeat = "Derrota"
L.defeat_desc = "El total de veces que este jefe te ha derrotado."
L.victory = "Victoria"
L.victory_desc = "El total de veces que has resultado victorioso contra este jefe."
L.fastest = "Más rápida"
L.fastest_desc = "La victoria más rápida y ocurrió el (Año/Mes/Día)"
L.first = "Primera"
L.first_desc = "La primera victoria ante este jefe, formateada como:\n[Número de derrotas antes de la primera victoria] - [Duración de combate] - [Año/Mes/Día de la victoria.]"

-- Difficulty levels for statistics display on bosses
L.unknown = "Desconocido"
L.LFR = "BdB" --"Buscador de Banda"
L.normal = "Normal"
L.heroic = "Heroico"
L.mythic = "Mítico"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|aBdB"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|aNormal"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|aHeroico"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|aMítico"
L.timewalk = "Cronoviaje"
L.solotier8 = "Solitario Tier 8"
L.solotier11 = "Solitario Tier 11"
L.story = "Historia"
L.mplus = "Mítica+ %d"
L.SOD = "Temporada de descubrimiento"
L.hardcore = "Hardcore"
L.level1 = "Nivel 1"
L.level2 = "Nivel 2"
L.level3 = "Nivel 3"
L.N10 = "Normal 10"
L.N20 = "Normal 20"
L.N25 = "Normal 25"
L.H10 = "Heroico 10"
L.H25 = "Heroico 25"
L.titan = "Titan" -- Chinese-only "Titan Reforged" servers
L.mythic_flex = "Mítico (Flexible)" -- Mythic (Flexible 15-25 player raids)
--L.world = "World" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "Herramientas"
L.toolsDesc = "BigWigs ofrece varias herramientas o características de \"calidad de vida\" para acelerar y simplificar el proceso de enfrentarte a los jefes."

L.reloadUIWarning = "Cambiar esta función recargará tu interfaz, mostrando la pantalla de carga por un momento. ¿Estás seguro?"
L.qualityOfLife = "Calidad de vida"
L.notYetImplemented = "Aún no implementado" -- When a feature hasn't been implemented yet

-----------------------------------------------------------------------
-- AutoInvite.lua
--

L.autoInviteTitle = "Autoinvitar"
L.autoInviteDesc = "Invita automáticamente a jugadores a tu grupo cuando te susurran una palabra clave específica de la lista de abajo."
L.yes = "Sí"
L.no = "No"
L.addWords = "Agregar palabras"
L.removeWords = "Eliminar palabras (haz clic para borrar)"
L.invalidWordWarning = "La palabra debe estar en minúsculas y no estar ya en la lista."
L.groupIsFullConvertToRaid = "El grupo está lleno. ¿Convertir a banda?"
L.whisperToPlayerMyGroupIsFull = "[BigWigs] Mi grupo está completo."
L.keywordDetectedInvitingPlayer = "Palabra clave detectada, invitando a %s."

-----------------------------------------------------------------------
-- AutoRole.lua
--

L.autoRoleTitle = "Auto Rol"
L.autoRoleExplainer = "Cuando te unas a un grupo o cambies tu especialización de talentos mientras estés en un grupo, BigWigs ajustará automáticamente tu rol de grupo (Tanque, Sanador, Daño) como corresponda.\n\n"

-----------------------------------------------------------------------
-- BattleRes.lua
--

L.battleResTitle = "Res en Combate"
L.battleResDesc = "Un ícono que muestra cuántas cargas de resurrección en combate están disponibles y el tiempo hasta que se obtenga otra carga."
L.battleResDesc2 = "\nTu |cFF33FF99Historial de resurrecciones en combate|r se puede ver en el tooltip al pasar el cursor sobre el ícono.\nNota: El tooltip solo se mostrará cuando no estés en combate.\n\n"
L.battleResHistory = "Historial de resurrecciones en combate:"
L.battleResDurationText = "Texto de duración"
L.battleResChargesText = "Texto de cargas"
L.battleResNoCharges = "0 cargas disponibles"
L.battleResHasCharges = "1 o más cargas disponibles"
L.battleResPlaySound = "Reproducir un sonido cuando se obtenga una nueva carga"
L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t Textura del ícono (ID de hechizo)"
L.iconTextureSpellIDError = "Debes escribir un ID de hechizo válido para usarlo como textura del ícono."
L.battleResModeIcon = "Modo: Ícono"
L.battleResModeText = "Modo: Solo texto"
L.battleResModeTextTooltip = "Mostrando un fondo temporal para ayudarte a mover la función de resurrección en combate y ver dónde está el área de interacción del mouse."

-----------------------------------------------------------------------
-- CombatTimer.lua
--

L.combatTimerTitle = "Temporizador de combate"
L.anyCombatTimer = "Cualquier temporizador de combate"
L.anyCombatTimerDesc = "Un temporizador que muestra cuánto tiempo has estado en combate, con un tooltip para ver el historial de combate."
L.anyCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tHistorial de combate"
L.bossCombatTimer = "Temporizador de combate contra jefe"
L.bossCombatTimerDesc = "Un temporizador que muestra cuánto tiempo has estado en combate con un jefe, con un tooltip para ver el historial del encuentro."
L.bossCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tHistorial de combate contra jefes"
L.bossStagesTimer = "Temporizador de fases del jefe"
L.bossStagesTimerDesc = "Un temporizador que se reinicia cada vez que un jefe cambia de fase, con un tooltip para ver el historial de fases. Solo está activo en jefes con múltiples fases."
L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tHistorial de fases del jefe"
L.stage = "Fase %s"

L.backgroundColor = "Color de fondo"
L.inactive = "Inactivo"
L.whenInactive = "Cuando está inactivo"
L.doNothing = "No hacer nada"
L.hide = "Ocultar"
L.colorFade = "Color/Difuminado"
L.inProgress = "En progreso"
L.textFormat = "Formato de texto"
L.tooltipHistoryMaxLines = "Historial: Máximo de líneas"
L.tooltipHistoryMaxLinesDesc = "Elige cuántas líneas de historial debe mostrar el tooltip."
L.tooltipHistoryResetConditions = "Historial: Condiciones de reinicio"
L.tooltipHistoryResetConditionsDesc = "Elige las condiciones para cuando el historial del tooltip debe reiniciarse."
L.enteringRaid = "Entrando en una banda"
L.enteringDungeon = "Entrando en un calabozo"
L.startingMythicKeystone = "Iniciando una piedra angular mítica"
L.historyTimeFormat = "Historial: Formato de hora"
L.twelveHour = "12 horas"
L.twentyFourHour = "24 horas"
L.hideTooltipInCombat = "Ocultar tooltip en combate"
L.customText = "Texto personalizado (Debe contener %s)"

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

L.keys = "Piedras"

L.keystoneTitle = "BigWigs Piedras angulares"
L.keystoneHeaderParty = "Grupo"
L.keystoneRefreshParty = "Actualizar Grupo"
L.keystoneHeaderGuild = "Hermandad"
L.keystoneRefreshGuild = "Actualizar Hermandad"
L.keystoneLevelTooltip = "Nivel de Piedra: |cFFFFFFFF%s|r"
L.keystoneMapTooltip = "Calabozo: |cFFFFFFFF%s|r"
L.keystoneRatingTooltip = "Puntuación Mítica+: |cFFFFFFFF%d|r"
L.keystoneHiddenTooltip = "El jugador ha escogido ocultar esta información."
L.keystoneTabOnline = "En línea"
L.keystoneTabAlts = "Alters"
L.keystoneTabTeleports = "Teletransportes"
L.keystoneHeaderMyCharacters = "Mis Personajes"
L.keystoneTeleportNotLearned = "El hechizo de teleportación '|cFFFFFFFF%s|r' no ha sido |cFFFF4411aprendido|r todavía."
L.keystoneTeleportOnCooldown = "El hechizo de teleportación '|cFFFFFFFF%s|r' actualmente está |cFFFF4411en enfriamiento|r por %d |4hora:horas; y %d |4minuto:minutos;."
L.keystoneTeleportReady = "El hechizo de teleportación '|cFFFFFFFF%s|r' está |cFF33FF99listo|r, haz click para lanzarlo."
L.keystoneTeleportInCombat = "No puedes teletransportarte aquí mientras estás en combate."
L.keystoneTabHistory = "Historial"
L.keystoneHeaderThisWeek = "Esta semana"
L.keystoneHeaderOlder = "Más viejo"
L.keystoneScoreGainedTooltip = "Puntaje obtenido: |cFFFFFFFF+%d|r\nPuntaje de calabozo: |cFFFFFFFF%d|r"
L.keystoneCompletedTooltip = "Completadas en tiempo: |cFFFFFFFF%d min %d seg|r\nLímite de tiempo: |cFFFFFFFF%d min %d seg|r"
L.keystoneFailedTooltip = "No completadas en tiempo: |cFFFFFFFF%d min %d seg|r\nLímite de tiempo: |cFFFFFFFF%d min %d seg|r"
L.keystoneExplainer = "Una colección de varias herramientas para mejorar la experiencia de Mítica+."
L.keystoneAutoSlot = "Colocar piedra angular automáticamente"
L.keystoneAutoSlotDesc = "Coloca tu piedra automáticamente en la ranura cuando abras la fuente de poder."
L.keystoneAutoSlotMessage = "%s automáticamente colocada en la fuente de poder."
L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t Piedra angular insertada automáticamente"
L.keystoneModuleName = "Mítica+"
L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
L.keystoneStartMessage = "¡%s +%d comienza ahora!" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
L.keystoneCountdownExplainer = "Cuando comiences un calabozo de Mítica+ comenzará una cuenta regresiva. Selecciona qué voz quieres escuchar y cuando quieres que la cuenta comience.\n\n"
L.keystoneCountdownBeginsDesc = "Elige cuánto tiempo debe quedar en el temporizador de inicio de Mítica+ cuando comience la cuenta regresiva."
L.keystoneCountdownBeginsSound = "Reproduce un sonido cuando la cuenta regresiva de la Mítica+ comience"
L.keystoneCountdownEndsSound = "Reproduce un sonido cuando la cuenta regresiva de la Mítica+ termine"
L.keystoneViewerTitle = "Visualizador de Piedras Angulares"
L.keystoneHideGuildTitle = "Ocultar mi piedra angular de los miembros de mi hermandad"
L.keystoneHideGuildDesc = "|cffff4411No recomendado.|r Esta característica impedirá que los miembros de tu hermandad vean qué piedra angular tienes. La gente en tu grupo aún podrá verla."
L.keystoneHideGuildWarning = "Desactivar la habilidad para que los miembros de tu hermandad vean tu piedra angular |cffff4411no es recomendado|r.\n\n¿Estás seguro de querer hacer esto?"
L.keystoneAutoShowEndOfRun = "Mostrar cuando termina la Mítica+"
L.keystoneAutoShowEndOfRunDesc = "Muestra automáticamente el visualizador de piedras angulares cuando el calabozo de Mítica+ termine.\n\n|cFF33FF99Esto puede ayudarte a ver qué nuevas piedras ha recibido tu grupo.|r"
L.keystoneViewerExplainer = "Puedes abrir el visualizador de piedras angulares utilizando el comando |cFF33FF99/key|r o presionando el botón de abajo.\n\n"
L.keystoneViewerOpen = "Abre el visualizador de piedras angulares"
L.keystoneViewerKeybindingExplainer = "\n\nTambién puedes asignar una tecla para abrir el visualizador de piedras angulares:\n\n"
L.keystoneViewerKeybindingDesc = "Escoge una tecla para abrir el visualizador de piedras angulares."
L.keystoneClickToWhisper = "Presiona para abrir un diálogo de susurro"
L.keystoneClickToTeleportNow = "\nPresiona aquí para teletransportarte"
L.keystoneClickToTeleportCooldown = "\nNo es posible teletransportarse, hechizo en enfriamiento"
L.keystoneClickToTeleportNotLearned = "\nNo es posible teletransportarse, hechizo no aprendido"
L.keystoneHistoryRuns = "%d Total"
L.keystoneHistoryRunsThisWeekTooltip = "Cantidad total de calabozos esta semana: |cFFFFFFFF%d|r"
L.keystoneHistoryRunsOlderTooltip = "Cantidad total de calabozos antes de esta semana: |cFFFFFFFF%d|r"
L.keystoneHistoryScore = "+%d Puntaje"
L.keystoneHistoryScoreThisWeekTooltip = "Puntaje total obtenido esta semana: |cFFFFFFFF+%d|r"
L.keystoneHistoryScoreOlderTooltip = "Puntaje total obtenido antes de esta semana: |cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
L.keystoneTeleportTip = "Haz clic en el nombre del calabozo abajo para |cFF33FF99TELETRANSPORTARTE|r directamente a la puerta del calabozo."
L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|aEste es un personaje cronoaventurero." -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
L.keystoneSlashKeys = "También registra el comando |cFF33FF99/keys|r"
L.keystoneSlashKeystone = "También registra el comando |cFF33FF99/keystone|r"
L.unavailableWhilstInCombat = "No disponible en combate"

-- It doesn't really matter what you call it as long as it's recognizable and limited to ~6 characters
L.keystoneShortName_TheRookery = "CORV"
L.keystoneShortName_DarkflameCleft = "GRIETA"
L.keystoneShortName_PrioryOfTheSacredFlame = "PRIO"
L.keystoneShortName_CinderbrewMeadery = "HIDRO"
L.keystoneShortName_OperationFloodgate = "COMP"
L.keystoneShortName_TheaterOfPain = "TEATRO"
L.keystoneShortName_TheMotherlode = "FILON"
L.keystoneShortName_OperationMechagonWorkshop = "TALLER"
L.keystoneShortName_EcoDomeAldani = "ECODOMO"
L.keystoneShortName_HallsOfAtonement = "SALONES"
L.keystoneShortName_AraKaraCityOfEchoes = "ARAK"
L.keystoneShortName_TazaveshSoleahsGambit = "GAMBIT"
L.keystoneShortName_TazaveshStreetsOfWonder = "CALLES"
L.keystoneShortName_TheDawnbreaker = "DAWN"
L.keystoneShortName_BlackRookHold = "TCN"
L.keystoneShortName_CourtOfStars = "CDE"
L.keystoneShortName_DarkheartThicket = "CORA"
L.keystoneShortName_EyeOfAzshara = "OJO"
L.keystoneShortName_HallsOfValor = "VALOR"
L.keystoneShortName_MawOfSouls = "FAUCE"
L.keystoneShortName_NeltharionsLair = "GUARDA"
L.keystoneShortName_TheArcway = "ARCO"
L.keystoneShortName_VaultOfTheWardens = "BOC"
L.keystoneShortName_ReturnToKarazhanLower = "KARA-B"
L.keystoneShortName_ReturnToKarazhanUpper = "KARA-A"
L.keystoneShortName_CathedralOfEternalNight = "CNO"
L.keystoneShortName_SeatOfTheTriumvirate = "TRONO"
L.keystoneShortName_WindrunnerSpire = "AGUJA"
L.keystoneShortName_MagistersTerrace = "BANCAL"
L.keystoneShortName_MaisaraCaverns = "CAVERNA"
L.keystoneShortName_NexusPointXenas = "NEXO"
L.keystoneShortName_AlgetharAcademy = "AA"
L.keystoneShortName_Skyreach = "TRECHO"
L.keystoneShortName_PitOfSaron = "FOSO"
L.keystoneShortName_KingsRest = "REPOSO"
L.keystoneShortName_TempleOfSethraliss = "TEMPLO"
L.keystoneShortName_RubyLifePools = "ESTAN"
L.keystoneShortName_TheBlindingVale = "VALLE"
L.keystoneShortName_VoidscarArena = "ARENA"
L.keystoneShortName_DenOfNalorakk = "GUARDA"
L.keystoneShortName_MurderRow = "CALLE"
L.keystoneShortName_AltarOfFangs = "ALTAR"

-- These short names are for the bar that shows during the Mythic+ countdown
-- Use the real dungeon names but make them shorter to fit on the bar better
L.keystoneShortName_TheRookery_Bar = "Corvento"
L.keystoneShortName_DarkflameCleft_Bar = "Grieta"
L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "Priorato"
L.keystoneShortName_CinderbrewMeadery_Bar = "Hidromieleria"
L.keystoneShortName_OperationFloodgate_Bar = "Compuerta"
L.keystoneShortName_TheaterOfPain_Bar = "Teatro"
L.keystoneShortName_TheMotherlode_Bar = "El FIlón"
L.keystoneShortName_OperationMechagonWorkshop_Bar = "Taller"
L.keystoneShortName_EcoDomeAldani_Bar = "Ecodomo"
L.keystoneShortName_HallsOfAtonement_Bar = "Salones"
L.keystoneShortName_AraKaraCityOfEchoes_Bar = "Ara-Kara"
L.keystoneShortName_TazaveshSoleahsGambit_Bar = "Gambito"
L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "Calles"
L.keystoneShortName_TheDawnbreaker_Bar = "Rompealbas"
L.keystoneShortName_BlackRookHold_Bar = "Torre Oscura"
L.keystoneShortName_CourtOfStars_Bar = "Corte"
L.keystoneShortName_DarkheartThicket_Bar = "Matorral"
L.keystoneShortName_EyeOfAzshara_Bar = "Ojo"
L.keystoneShortName_HallsOfValor_Bar = "Salones"
L.keystoneShortName_MawOfSouls_Bar = "Tártaro"
L.keystoneShortName_NeltharionsLair_Bar = "Guarida"
L.keystoneShortName_TheArcway_Bar = "Arco"
L.keystoneShortName_VaultOfTheWardens_Bar = "Celadoras"
L.keystoneShortName_ReturnToKarazhanLower_Bar = "Kara inferior"
L.keystoneShortName_ReturnToKarazhanUpper_Bar = "Kara superior"
L.keystoneShortName_CathedralOfEternalNight_Bar = "Catedral"
L.keystoneShortName_SeatOfTheTriumvirate_Bar = "Trono"
L.keystoneShortName_WindrunnerSpire_Bar = "Aguja"
L.keystoneShortName_MagistersTerrace_Bar = "Bancal"
L.keystoneShortName_MaisaraCaverns_Bar = "Cavernas"
L.keystoneShortName_NexusPointXenas_Bar = "Xenas"
L.keystoneShortName_AlgetharAcademy_Bar = "Academia"
L.keystoneShortName_Skyreach_Bar = "Trecho"
L.keystoneShortName_PitOfSaron_Bar = "Foso"
L.keystoneShortName_KingsRest_Bar = "Descanso"
L.keystoneShortName_TempleOfSethraliss_Bar = "Sethraliss"
L.keystoneShortName_RubyLifePools_Bar = "Ruby"
L.keystoneShortName_TheBlindingVale_Bar = "Valle"
L.keystoneShortName_VoidscarArena_Bar = "Arena"
L.keystoneShortName_DenOfNalorakk_Bar = "Nalorakk"
L.keystoneShortName_MurderRow_Bar = "Frontal"
L.keystoneShortName_AltarOfFangs_Bar = "Altar"

-- Instance Keys "Who has a key?"
L.instanceKeysTitle = "¿Quién tiene una llave?"
L.instanceKeysDesc = "Cuando entres a un calabozo mítico, los jugadores que tienen una piedra angular para ese calabozo se mostrarán como una lista.\n\n"
L.instanceKeysTest8 = "|cFF00FF98Monje:|r +8"
L.instanceKeysTest10 = "|cFFFF7C0ADruida:|r +10"
L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d (%s)" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
L.instanceKeysShowAll = "Siempre mostrar a todos los jugadores"
L.instanceKeysShowAllDesc = "Al activar esta opción se mostrará siempre a todos los jugadores en la lista, incluso cuando su piedra angular no pertenezca al calabozo en el que te encuentras."
L.instanceKeysOtherDungeonColor = "Otro color de calabozo"
L.instanceKeysOtherDungeonColorDesc = "Escoge el color de la fuente para los jugadores que tienen piedras angulares que no pertenecen al calabozo en el que te encuentras."
L.instanceKeysEndOfRunDesc = "Por defecto, la lista solo se mostrará cuando entres a un calabozo mítico. Activar esta opción también mostrará la lista cuando la Mítica+ termine."
L.instanceKeysHideTitle = "Ocultar título"
L.instanceKeysHideTitleDesc = "Oculta el título \"¿Quién tiene una llave?\"."

-- Challenges UI Decoration
L.partyRatingHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tCalificación del grupo"
L.dungeonScoreString = "|c%s%03d|r |cFFFFFFFF+%02d|r |cFF%s%02d:%02d|r |c%s(%s)|r"
L.dungeonScoreNoDataString = "|cFFFFFFFFSin datos|r |c%s(%s)|r"
L.dungeonTeleportHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tTeletransporte"

-- Progress %
L.progressPercent = "Progreso %"
L.progressPercentDesc = "Herramientas para ayudarte a calcular cuánto progreso de Piedra angular mítica obtendrás por cada PNJ que mates."
L.progressPercentTooltip = "Mostrar el % de progreso en los tooltips al pasar el cursor sobre PNJs enemigos"
L.progressPercentTooltipText = {
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgreso: %s%%",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgreso: %s%% (%d)",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tProgreso: %s%% (%d/%d)",
}
L.progressPercentNameplate = "Mostrar % de progreso en placas de nombre de PNJ enemigos"
L.progressCurrentPull = "Pull actual"
L.progressCurrentPullDesc = "Muestra el progreso total que obtendrás del grupo actual de PNJ con los que estás en combate.\n\n¡AÚN NO FUNCIONAL!"
L.settingsForCurrentTarget = "Ajustes para tu objetivo actual"
L.settingsForOtherTargets = "Ajustes para otros objetivos"

-----------------------------------------------------------------------
-- LFGTimer.lua
--

L.lfgTimerTitle = "Temporizador de BG"
L.lfgTimerExplainer = "Cada vez que aparezca la ventana emergente de la cola de Buscar Grupo, BigWigs creará una barra de temporizador que indica cuánto tiempo tienes para aceptar la cola.\n\n"
--L.soundChannel = "Sound Channel"
L.masterVolume = "Volumen general"
L.dialog = "Diálogo"

-----------------------------------------------------------------------
-- PLUGINS
-----------------------------------------------------------------------

L.general = "General"
L.advanced = "Avanzado"
L.comma = ", "
L.reset = "Restablecer"
L.resetDesc = "Restablece las configuraciones superiores a sus valores predeterminados."
L.resetAll = "Restablecer todo"
--L.resetAllDesc = "Reset all the settings related to '%s' including any anchor positioning."
L.startTest = "Iniciar prueba"
L.stopTest = "Detener prueba"
L.always = "Siempre"
L.never = "Nunca"

L.positionX = "Posición X"
L.positionY = "Posición Y"
L.positionExact = "Posicionamiento exacto"
L.positionDesc = "Escribe en el recuadro o mueve el deslizador si necesitas un posicionamiento exacto desde el ancla."
L.copyCustomAnchorWidth = "Copiar ancho del ancla personalizada"
L.copyCustomAnchorWidthDesc = "Sobrescribe tu configuración de ancho con el ancho del ancla personalizada."
L.width = "Anchura"
L.height = "Altura"
L.size = "Tamaño"
L.sizeDesc = "Normalmente se ajusta el tamaño arrastrando el ancla. Si necesitas un tamaño exacto puedes usar este deslizador o escribir el valor en el recuadro."
L.fontSizeDesc = "Ajusta el tamaño de la fuente utilizando el control deslizante o escribe el valor en la casilla que tiene un máximo de 200."
L.disabled = "Desactivado"
L.disableDesc = "Está a punto de desactivar la función '%s' que |cffff4411no se recomienda|r.\n\n¿Estás seguro de que quieres hacer esto?"
L.keybinding = "Atajo de teclado"
L.dragToResize = "Arrastra para ajustar el tamaño"
L.cannotMoveInCombat = "No puedes mover esto mientras estás en combate."

-- Anchor Points
L.UP = "Arriba"
L.DOWN = "Abajo"
L.TOP = "Superior"
L.RIGHT = "Derecha"
L.BOTTOM = "Inferior"
L.LEFT = "Izquierda"
L.TOPRIGHT = "Superior Derecho"
L.TOPLEFT = "Superior Izquierdo"
L.BOTTOMRIGHT = "Inferior Derecho"
L.BOTTOMLEFT = "Inferior Izquierdo"
L.CENTER = "Centro"
--L.CENTER_HORIZONTAL = "Center-Horizontal"
--L.CENTER_VERTICAL = "Center-Vertical"
L.customAnchorPoint = "Avanzado: Punto de anclaje personalizado"
L.sourcePoint = "Punto de Origen"
L.destinationPoint = "Punto de destino"
L.drawStrata = "Estratos"
L.medium = "Medio"
L.low = "Bajo"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "PoderAlternativo"
L.altPowerDesc = "La pantalla de Poder Alternativo solo aparecerá para los jefes que apliquen Poder Alternativo a los jugadores, lo cual es extremadamente raro. La pantalla mide la cantidad de Poder Alternativo que tienes tú y tu grupo, mostrándolo en una lista. Para mover la pantalla, por favor usa el botón de prueba de abajo."
L.toggleDisplayPrint = "La pantalla mostrará la próxima vez. Para desactivarlo completamente para este encuentro, debes desactivarlo en las opciones del encuentro."
L.disabledDisplayDesc = "Desactiva la pantalla para todos los módulos que la utilicen."
L.test = "Prueba"
L.altPowerTestDesc = "Muestra la pantalla de Poder Alternativo, permitiéndote moverlo, y simulando los cambios de poder que verías en un encuentro con un jefe."
L.yourPowerBar = "Tu barra de poder"
L.barColor = "Color de la barra"
L.barTextColor = "Color del texto de la barra"
L.additionalWidth = "Anchura adicional"
L.additionalHeight = "Altura adicional"
L.additionalSizeDesc = "Aumenta el tamaño de la pantalla estándar ajustando este deslizador, o escribe el valor en la casilla que tiene un máximo de 100."
L.yourPowerTest = "Tu poder: %d" -- Your Power: 42
L.yourAltPower = "Tu %s: %d" -- e.g. Your Corruption: 42
L.player = "Jugador %d" -- Player 7
L.disableAltPowerDesc = "Desactiva la pantalla de Poder Alternativo, nunca se mostrará para ningún encuentro con el jefe."

-----------------------------------------------------------------------
-- Auras.lua
--

--L.auras = "Auras" -- Buffs/Debuffs
--L.aurasDesc = "BigWigs can help you keep track of when boss debuffs are applied to you by displaying them as icons.\n|cFF33FF99This can help you by displaying critical debuffs separately from your normal debuffs.|r\n\n"
--L.onlyActiveDuringBosses = "Only active during bosses"
--L.onlyActiveDuringBossesDesc = "Enabling this option means you will only ever see debuffs during a boss encounter, and not during trash fights."
--L.onlyActiveInRaids = "Only active in raids"
--L.onlyActiveInRaidsDesc = "Enabling this option means you will only ever see debuffs in raids, and not in dungeons or other zones."

L.createTestAura = "Crear aura de prueba"
L.showDispelType = "Mostrar indicador de tipo de disipación"
--L.showDispelTypeDesc = "Show an icon on the aura if it has a dispel type."
--L.dispelType = "Dispel Type Indicator"
L.iconSize = "Tamaño del ícono"
L.iconSpacing = "Espaciado de íconos"
L.showCooldown = "Mostrar espiral de tiempo de enfriamiento"
L.showCooldownText = "Mostrar texto de enfriamiento"
--L.cooldownDecimalsThreshold = "Decimals Threshold"
--L.cooldownDecimalsThresholdDesc = "At which threshold in seconds should decimal points be shown."
L.cooldownTextScale = "Escala del texto de enfriamiento"
L.growthDirection = "Dirección de crecimiento de íconos"
L.aurasOnYou = "Auras sobre ti"
L.aurasOnYouDesc = "Personaliza los íconos para las auras que se te aplican.\n\n"
L.aurasOnAnother = "Auras sobre otro"
L.aurasOnAnotherDesc = "Elige un jugador específico y luego personaliza los íconos para las auras que se le aplican.\n\n"
L.chooseAPlayer = "Elige un jugador"
L.theOtherTank = "Encontrar automáticamente un tanque"
--L.theOtherTankDesc = "Show boss debuffs on the first tank in your group that isn't you. (Current: %s)"
L.onlyWhenYouAreTank = "Mostrar solo cuando tú también eres tanque"
L.playerInYourGroup = "Un jugador de tu grupo"
--L.tankIndicator = "Tank Indicator"
L.maxIcons = "Máximo de íconos"
L.maxIconsDesc = "La cantidad máxima de íconos que se mostrarán."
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
L.remove = "Quitar"
--L.throttle = "Throttle"
--L.throttleDesc = "How regularly this sound is allowed to play (in seconds) between each time the aura is triggered. If set to 0, the sound will play every time the aura triggers."
--L.auraSoundTankDesc = "Detects auras on the first player in your group with the \"tank\" role that isn't you. (Actual: %s)"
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

L.autoReply = "Respuesta automática"
L.autoReplyDesc = "Automáticamente responde a los que te susurran cuando estás ocupado durante un encuentro."
L.responseType = "Tipo de respuesta"
L.autoReplyFinalReply = "También susurra cuando acabas el combate"
L.guildAndFriends = "Hermandad y amigos"
L.everyoneElse = "Todos los demás"

L.autoReplyBasic = "Estoy ocupado en un encuentro contra un jefe."
L.autoReplyNormal = "Estoy ocupado luchando contra '%s'."
L.autoReplyAdvanced = "Estoy ocupado luchando contra '%s' (%s) y %d/%d personas están vivas."
L.autoReplyExtreme = "Estoy ocupado luchando contra '%s' (%s) y %d/%d personas están vivas: %s"

L.autoReplyLeftCombatBasic = "Ya no estoy en combate con ningún jefe."
L.autoReplyLeftCombatNormalWin = "Gané contra '%s'."
L.autoReplyLeftCombatNormalWipe = "Perdí contra '%s'."
L.autoReplyLeftCombatAdvancedWin = "Gané contra '%s' con %d/%d personas vivas."
L.autoReplyLeftCombatAdvancedWipe = "Perdí contra '%s' en: %s"

-----------------------------------------------------------------------
-- Bars.lua
--

L.bars = "Barras"
L.style = "Estilo"
L.bigWigsBarStyleName_Default = "Predeterminado"
L.bigWigsBarStyleName_Blizzard = "Blizzard"
L.testBarsBtn = "Crear barra de prueba"
L.testBarsBtn_desc = "Crea barras para que las pruebes con los ajustes actuales"

L.toggleAnchorsBtnShow = "Mostrar anclajes móviles"
L.toggleAnchorsBtnHide = "Ocultar anclajes móviles"
L.toggleAnchorsBtnHide_desc = "Oculta todos los anclajes móviles, bloqueando todo en su lugar."
L.toggleBarsAnchorsBtnShow_desc = "Muestra todos los anclajes móviles, permitiendo mover las barras."

L.emphasizeAt = "Enfatiza en... (segundos)"
L.growingUpwards = "Crecer hacia arriba"
L.growingUpwardsDesc = "Alterna el crecimiento hacia arriba o abajo desde el punto de anclaje."
L.texture = "Textura"
L.emphasize = L.EMPHASIZE

L.enable = "Activar"
L.move = "Mover"
--L.moveDesc = "Moves bars that are close to expiring to the expiring bars anchor. If this option is off, expiring bars will simply change size and color."
--L.moveAt = "Move at... (seconds)"
--L.normalBars = "Normal Bars"
--L.expiringBars = "Expiring Bars"
--L.expiringBarsDesc = "When a normal bar is close to expiring, it automatically becomes an expiring bar. Expiring bars can move to a separate anchor and change size and color to draw your attention."
L.align = "Alinear"
L.alignText = "Alinear el texto"
L.alignTime = "Alinear el tiempo"
L.time = "Tiempo"
L.timeDesc = "Muestra u oculta el tiempo que queda en las barras."
L.textDesc = "Muestra u oculta el texto que aparece en las barras."
L.icon = "Ícono"
L.iconDesc = "Muestra u oculta los íconos de la barra."
L.iconPosition = "Posición del ícono"
L.iconPositionDesc = "Elige en qué lugar de la barra debe posicionarse el ícono."
L.iconTooltip = "Información sobre el ícono"
L.iconTooltipDesc = "Muestra un tooltip al pasar el cursor sobre el ícono con información sobre la habilidad del jefe."
--L.detachedIcon = "Detached Icon"
--L.iconOffset = "Icon Offset"
--L.iconWidthOffset = "Icon Width Offset"
--L.barHeightOffset = "Bar Height Offset"
L.font = "Fuente"
L.restart = "Restablecer"
--L.restartDesc = "Restarts expiring bars so they start from a full bar again."
L.fill = "Llenar"
L.fillDesc = "Llena las barras en lugar de vaciarlas."
L.spacing = "Espaciado"
L.spacingDesc = "Cambia el espacio entre cada barra."
L.visibleBarLimit = "Límite de barras visibles"
L.visibleBarLimitDesc = "Establece la cantidad máxima de barras que son visibles al mismo tiempo."
--L.backgroundEmptyOnly = "Empty Area Only"
--L.backgroundEmptyOnlyDesc = "Only show the background in the empty part of the bar, preventing it from showing through a transparent bar color."

L.localTimer = "Local"
L.timerFinished = "%s: Temporizador [%s] finalizado."
L.customBarStarted = "Barra personalizada '%s' iniciada por %s el jugador %s."
L.sendCustomBar = "Enviando barra personalizada '%s' para los usuarios de BigWigs y DBM."

L.requiresLeadOrAssist = "Esta función requiere ser el líder de banda o ayudante"
L.encounterRestricted = "Esta función no puede ser usada durante un encuentro."
L.wrongCustomBarFormat = "Formato incorrecto. Un ejemplo correcto es: /raidbar 20 text"
L.wrongTime = "Tiempo especificado inválido. <time> puede ser un número en segundos, un par M:S , o Mm. Por ejemplo 5, 1:20 o 2m."

L.wrongBreakFormat = "Debe ser entre 1 y 60 minutos. Un ejemplo correcto es: /break 5"
L.sendBreak = "Enviando un temporizador de descanso a los usuarios de BigWigs y DBM."
L.breakStarted = "Temporizador de descanso iniciado por %s el usuario %s."
L.breakStopped = "Temporizador de descanso cancelado por %s."
L.breakBar = "Tiempo de descanso"
L.breakMinutes = "¡El descanso termina en %d |4minuto:minutos;!"
L.breakSeconds = "¡El descanso termina en %d |4segundo:segundos;!"
L.breakFinished = "¡El descanso ha terminado!"

L.indicatorTitle = "Indicadores de hechizos"
L.indicatorType_Deadly = "Letal"
L.indicatorType_Bleed = "Sangrado"
L.indicatorType_Magic = "Mágica"
L.indicatorType_Dispels = "Disipación"
L.indicatorType_Tank = "Tanque"
L.indicatorType_Healer = "Sanador"
L.indicatorType_Damager = "Daño"

L.spellIndicatorsPosition = "Posición de los indicadores de hechizos"
L.spellIndicatorsPositionDesc = "Elige en qué parte de la barra deben colocarse los indicadores de hechizos."
L.spellIndicatorsOffset = "Desplazamiento de los indicadores de hechizos"
L.spellIndicatorSize = "Tamaño de los indicadores de hechizos"
L.spellIndicatorSizeDropdown_Large1 = "Grande (1 indicador)"
L.spellIndicatorSizeDropdown_Large2 = "Grande (2 indicadores)"
L.spellIndicatorSizeDropdown_Large3 = "Grande (3 indicadores)"
L.spellIndicatorSizeDropdown_Small4 = "Pequeño (4 indicadores)"
L.spellIndicatorSizeDropdown_Small2 = "Pequeño (2 indicadores)"

-----------------------------------------------------------------------
-- BossBlock.lua
--

L.bossBlock = "Bloque de jefe"
L.bossBlockDesc = "Configura las diferentes cosas que puedes bloquear durante un encuentro con el jefe.\n\n"
L.bossBlockAudioDesc = "Configura qué sonido silenciar durante un encuentro con un jefe.\n\nCualquier opción aquí que está |cff808080grisada|r ha sido desactivada en las opciones de sonido de WoW.\n\n"
L.movieBlocked = "Ya has visto esta cinemática antes, saltándola."
L.blockEmotes = "Bloquear emociones de la pantalla central"
L.blockEmotesDesc = "Algunos jefes muestran emociones para ciertas habilidades, estos mensajes son demasiado largos y descriptivos. Intentamos acortarlos, y ajustarlos para que no interfieran con el juego, y que no te digan específicamente qué tienes que hacer.\n\nTen en cuenta: Las emociones de Jefe seguirán siendo visibles en el chat si deseas leerlos."
L.blockMovies = "Bloquear las cinemáticas repetidas"
L.blockMoviesDesc = "Las cinemáticas de encuentros con el jefe solo se podrán ver una vez (para que puedas ver cada una) y luego serán bloqueadas."
L.blockFollowerMission = "Bloquea las ventanas emergentes de los seguidores"
L.blockFollowerMissionDesc = "Las ventanas emergentes de las misiones de seguidores muestran algunas cosas, principalmente cuando una misión es completada.\n\nEstas ventanas emergentes pueden cubrir partes críticas de tu UI durante un encuentro con un jefe, así que recomendamos bloquearlos."
L.blockGuildChallenge = "Bloquea las ventanas emergentes de logros de hermandad"
L.blockGuildChallengeDesc = "Las ventanas emergentes de logros de hermandad muestran algunas cosas, principalmente cuando un grupo en tu hermandad completa un calabozo heroico o un calabozo en modo desafío.\n\nEstas ventanas emergentes pueden cubrir partes críticas de tu UI durante un encuentro con un jefe, así que recomendamos bloquearlos."
L.blockSpellErrors = "Bloquear mensajes de hechizos fallidos"
L.blockSpellErrorsDesc = "Mensajes tales como \"El hechizo no está listo aún\" que usualmente es mostrado en la parte de arriba de la pantalla serán bloqueados."
L.blockZoneChanges = "Bloquear mensajes de cambio de zona"
L.blockZoneChangesDesc = "Los mensajes que se muestran en la parte del medio superior de la pantalla cuando cambias de zona, como '|cFF33FF99Ventormenta|r' u '|cFF33FF99Orgrimmar|r', se bloquearán."
L.audio = "Audio"
L.music = "Música"
L.ambience = "Sonido ambiental"
L.sfx = "Efectos de sonido"
L.errorSpeech = "Sonidos de error"
L.disableMusic = "Silenciar la música (recomendado)"
L.disableAmbience = "Silenciar sonidos ambientales (recomendado)"
L.disableSfx = "Silenciar efectos de sonido (no recomendado)"
L.disableErrorSpeech = "Silenciar sonidos de error (recomendado)"
L.disableAudioDesc = "La opción '%s' en las opciones de sonido de WoW será desactivada, luego se volverá a habilitar cuando el encuentro con el jefe termina. Esto puede ayudarte a enfocarte en los sonidos de alerta de BigWigs."
L.blockTooltipQuests = "Bloquea la ventana de información de los objetivos de misiones"
L.blockTooltipQuestsDesc = "Cuando necesitas matar a un jefe para una misión, normalmente se mostrará como '0/1 completado' en la ventana de información cuando pasas tu mouse sobre el jefe. Esto se esconderá durante el combate con ese jefe para evitar que la ventana de información crezca mucho."
L.blockObjectiveTracker = "Ocultar el seguimiento de misión"
L.blockObjectiveTrackerDesc = "El seguimiento de misión se ocultará durante encuentros de jefes para limpiar el espacio en pantalla.\n\nEsto no sucederá si estás en una mítica + o estás haciendo seguimiento de un logro."

L.blockTalkingHead = "Ocultar la ventana emergente de diálogo 'Cabeza Parlante' del PNJ"
L.blockTalkingHeadDesc = "La 'Cabeza Parlante' es un cuadro de diálogo emergente que tiene una cabeza de PNJ y un texto de chat de PNJ en la parte media-baja de tu pantalla que |cffff4411en ocasiones|r muestra cuando un PNJ está hablando.\n\nPuedes elegir los diferentes tipos de instancias en las que esto debe ser bloqueado para que no se muestre.\n\n|cFF33FF99Ten en cuenta:|r\n 1) Esta característica permitirá que la voz del PNJ se continúe reproduciendo para que puedas seguir escuchándola.\n 2) Por seguridad, solo se bloquearán cabezas parlantes específicas. Cualquier cosa especial o única, como una búsqueda única, no se bloqueará."
L.blockTalkingHeadDungeons = "Calabozos Normales y Heroicos"
L.blockTalkingHeadMythics = "Calabozos Míticos y Míticos+"
L.blockTalkingHeadRaids = "Bandas"
L.blockTalkingHeadTimewalking = "Cronoviaje (Calabozos y Bandas)"
L.blockTalkingHeadScenarios = "Escenarios"
L.blockTalkingHeadDelves = "Abismos"

L.redirectPopups = "Redirigir carteles emergentes a mensajes de BigWigs"
L.redirectPopupsDesc = "Carteles emergentes en medio de la pantalla, tales como: '|cFF33FF99Espacio del gran bóveda desbloqueado|r' El cartel será mostrado como mensaje de BigWigs. Estos carteles pueden ser bastante grandes, durar mucho tiempo y bloquear la posibilidad de hacer clic en ellos."
L.redirectPopupsColor = "Color del mensaje redirigido"
L.blockDungeonPopups = "Bloquear carteles emergentes de calabozos"
L.blockDungeonPopupsDesc = "Los carteles emergentes que se muestran al entrar a un calabozo a veces pueden contener texto muy largo. Al activar esta función los bloqueará completamente."
L.itemLevel = "Nivel de objeto %d"
L.newRespawnPoint = "Nuevo punto de reaparición"
L.playerLevel = "Nivel %d"

L.userNotifySfx = "Bloque de jefe desactivó los efectos de sonido, lo que obligó a volver a activarlos."
L.userNotifyMusic = "Bloque de jefe desactivó la música, lo que obligó a volver a activarla."
L.userNotifyAmbience = "Bloque de jefe desactivó el ambiente, lo que obligó a volver a activarlo."
L.userNotifyErrorSpeech = "Bloque de jefe desactivó el aviso de error, lo que obligó a volver a activarlo."

L.subzone_grand_bazaar = "Gran Bazar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "Puerto de Zandalar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "Transepto del Este" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "Colores"

L.text = "Texto"
L.textShadow = "Sombra de texto"
L.expiring_normal = "Normal"
--L.expiring = "Expiring"
L.emphasized = "Enfatizado"

L.resetColorsDesc = "Restablece los colores anteriores a sus valores predeterminados."
L.resetAllColorsDesc = "Si has personalizado los colores de cualquier encuentro con el jefe, este botón los restablecerá TODOS para que se usen los colores definidos aquí."

L.red = "Rojo"
L.redDesc = "Avisos generales del encuentro."
L.blue = "Azul"
L.blueDesc = "Avisos por cosas que te afectan directamente, como un efecto maléfico que se te aplica."
L.orange = "Naranja"
L.yellow = "Amarillo"
L.green = "Verde"
L.greenDesc = "Avisos para las cosas buenas que pasan, como que te quiten un efecto maléfico."
L.cyan = "Cian"
L.cyanDesc = "Avisos para cambios de estado del encuentro, como el avance a la siguiente fase."
L.purple = "Morado"
L.purpleDesc = "Avisos sobre las habilidades específicas de los tanques, como las acumulaciones de efectos negativos en un tanque."

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "Cuenta regresiva de texto"
L.textCountdownDesc = "Muestra un contador visual durante una cuenta regresiva."
L.countdownColor = "Color de la cuenta regresiva"
L.countdownVoice = "Voz de la cuenta regresiva"
L.countdownTest = "Probar cuenta regresiva"
L.countdownAt = "Cuenta regresiva en... (segundos)"
L.countdownAt_desc = "Elige cuánto tiempo le queda a la habilidad del jefe (en segundos) cuando la cuenta regresiva comience."
L.countdown = "Cuenta regresiva"
L.countdownDesc = "La característica de la cuenta regresiva implica una cuenta regresiva de audio hablado y una cuenta regresiva de texto visual. Rara vez está activada de forma predeterminada, pero puedes activarla para cualquier habilidad del jefe al mirar la configuración específica del encuentro con el jefe."
L.countdownAudioHeader = "Cuenta regresiva de audio hablada"
L.countdownTextHeader = "Cuenta regresiva de texto"
L.resetCountdownDesc = "Restablece todos los ajustes anteriores de la cuenta regresiva a sus valores predeterminados."
L.resetAllCountdownDesc = "Si has seleccionado voces de cuenta regresiva personalizadas para cualquier configuración de encuentro con el jefe, este botón restablecerá TODAS ellas, así como todos los ajustes de cuenta regresiva anteriores a sus valores predeterminados."

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "Caja de información"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "Dirige la salida de este complemento a través de la pantalla de mensajes de BigWigs. Esta pantalla soporta íconos, colores y puede mostrar hasta 4 mensajes en la pantalla a la vez. Los mensajes recién insertados crecerán en tamaño y se reducirán de nuevo rápidamente para notificar al usuario."
L.emphasizedSinkDescription = "Dirige la salida de este complemento a través de la pantalla de mensajes de BigWigs enfatizada. Esta pantalla admite texto y colores, y solo puede mostrar un mensaje a la vez."
L.toggleMessagesAnchorsBtnShow_desc = "Muestra todos los anclajes móviles, permitiendo mover los mensajes."

L.testMessagesBtn = "Crear un mensaje de prueba"
L.testMessagesBtn_desc = "Crea un mensaje para probar tus opciones actuales."

L.bwEmphasized = "BigWigs enfatizado"
L.messages = "Mensajes"
L.emphasizedMessages = "Mensajes enfatizados"
L.emphasizedDesc = "El punto de un mensaje enfatizado es conseguir su atención siendo un mensaje grande en el medio de su pantalla. Rara vez está activado de forma predeterminada, pero puedes activarlo para cualquier habilidad del jefe cuando mires la configuración específica del encuentro con el jefe."
L.uppercase = "MAYÚSCULAS"
L.uppercaseDesc = "Todos los mensajes enfatizados se convertirán en MAYÚSCULAS."

L.useIcons = "Usar íconos"
L.useIconsDesc = "Muestra íconos al lado de los mensajes."
L.classColors = "Colores de clase"
L.classColorsDesc = "Los mensajes a veces contienen nombres de jugadores. Al activar esta opción, esos nombres serán coloreados con los colores de la clase."
L.chatFrameMessages = "Mensajes del marco de chat"
L.chatFrameMessagesDesc = "Todos los mensajes de salida de BigWigs a la ventana de chat por defecto en adición a los ajustes mostrados"
--L.chatFrameChoice = "Choose Chat Frame"
--L.chatFrame = "Chat Frame %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "Tamaño de la fuente"
L.none = "Ninguno"
L.thin = "Delgado"
L.thick = "Grueso"
L.outline = "Contorno"
L.monochrome = "Monocromo"
L.monochromeDesc = "Cambia a modo monocromático, eliminando cualquier suavizado de los bordes de la fuente."
L.fontColor = "Color de la fuente"
L.slugRendering = "Renderizado de slug"
L.slugRenderingDesc = "Las fuentes se renderizan usando la biblioteca slug. Esto a veces puede hacer que las fuentes se vean más nítidas en tamaños grandes, pero puede cambiar el tamaño del contorno. |cFF33FF99Consulta sluglibrary.com para más información.|r"

L.displayTime = "Mostrar tiempo"
L.displayTimeDesc = "Cuánto tiempo mostrará un mensaje, en segundos."
L.fadeTime = "Tiempo de desvanecimiento"
L.fadeTimeDesc = "Cuánto tiempo tardará en desaparecer un mensaje, en segundos."

L.messagesOptInHeaderOff = "Mensajes de alerta de jefes modo 'opcional': Activar esta opción desactivará los mensajes en TODOS los módulos de jefes.\n\nTendrás que activar cada módulo que desees, de manera manual.\n\n"
L.messagesOptInHeaderOn = "Mensajes de alerta de jefes modo 'opcional' ha sido |cFF33FF99ACTIVADO|r. Para ver los mensajes de alerta del jefe, ve a la configuración de una habilidad específica del jefe y enciende la '|cFF33FF99Mensajes|r'.\n\n"
L.messagesOptInTitle = "Mensajes de alerta de jefes modo 'opcional'"
L.messagesOptInWarning = "|cffff4411ADVERTENCIA!|r\n\nActivar el modo 'opcional' desactivará los mensaje de TODOS los módulos de jefes. Tendrás que activar cada mensaje que desees de manera manual.\n\nTu interfaz será recargada ¿Estás seguro?"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "Placas de nombre"
L.testNameplateIconBtn = "Mostrar ícono de prueba"
L.testNameplateIconBtn_desc = "Crea un ícono para probar las opciones actuales en la placa de nombre de tu objetivo."
L.testNameplateTextBtn = "Mostrar texto de prueba"
L.testNameplateTextBtn_desc = "Crea un texto de prueba para probar las opciones actuales en la placa de nombre de tu objetivo."
L.stopTestNameplateBtn = "Detener pruebas"
L.stopTestNameplateBtn_desc = "Detiene la prueba de íconos y textos en tus barras de nombre."
L.noNameplateTestTarget = "Necesitas de un objetivo hostil, atacable  para probar la funcionalidad de la placa de nombre."
L.anchoring = "Anclaje"
L.growStartPosition = "Posición inicial de crecimiento"
L.growStartPositionDesc = "La posición inicial del primer ícono."
L.growDirection = "Dirección de crecimiento"
L.growDirectionDesc = "La dirección en la que los íconos saldrán, a partir de la posición inicial."
L.iconSpacingDesc = "Cambia el espacio entre cada ícono."
L.nameplateIconSettings = "Opciones de ícono"
L.keepAspectRatio = "Mantener ratio de aspecto"
L.keepAspectRatioDesc = "Mantiene un ratio de aspecto de 1:1 en vez de estirarlo para que cubra el tamaño del cuadro."
L.iconColor = "Color de ícono"
L.iconColorDesc = "Cambia el color de la textura del ícono."
L.desaturate = "Desaturar"
L.desaturateDesc = "Desatura la textura del ícono."
L.zoom = "Zoom"
L.zoomDesc = "Zoom en la textura del ícono."
L.showBorder = "Mostrar un borde"
L.showBorderDesc = "Muestra un borde alrededor del ícono."
--L.border = "Border"
L.borderColor = "Color del borde"
L.borderSize = "Tamaño del borde"
L.borderOffset = "Desplazamiento del borde"
L.borderName = "Nombre del borde"
--L.borderDispelColor = "Color border by dispel type"
L.showNumbers = "Mostrar números"
L.showNumbersDesc = "Mostrar números en el ícono."
L.cooldown = "Enfriamiento"
L.cooldownEmphasizeHeader = "Por defecto, Enfatizar está desactivado (0 segundos). Configurandolo a 1 segundo o más, activará Enfatizar. Esto permitirá elegir un color y tamaño de fuente diferente para esos números."
L.showCooldownSwipe = "Mostrar deslizador"
L.showCooldownSwipeDesc = "Muestra un deslizador en el ícono cuando el enfriamiento está activo."
L.showCooldownEdge = "Mostrar borde"
L.showCooldownEdgeDesc = "Muestra un borde en el enfriamiento cuando este está activo."
L.inverse = "Invertir"
L.inverseSwipeDesc = "Invierte las animaciones de enfriamiento."
L.glow = "Brillo"
L.enableExpireGlow = "Activar brillo de expiración"
L.enableExpireGlowDesc = "Muestra un brillo alrededor del ícono cuando el enfriamiento ha expirado."
L.glowColor = "Color de brillo"
L.glowType = "Tipo de brillo"
L.glowTypeDesc = "Cambia el tipo de brillo que se muestra alrededor del ícono."
L.nameplateTextSettings = "Opciones de texto"
L.fixate_test = "Texto fijado" -- Text that displays to test on the frame
L.glowAt = "Comienza el brillo (segundos)"
L.glowAt_desc = "Elige cuantos segundos de enfriamiento deberian quedar cuando el brillo empieza."
L.offsetX = "Desplazamiento del eje X"
L.offsetY = "Desplazamiento del eje Y"
L.headerIconSizeTarget = "Tamaño del ícono de tu objetivo actual"
L.headerIconSizeOthers = "Tamaño del ícono de otros objetivos"
L.headerIconPositionTarget = "Posición del ícono de tu objetivo actual"
L.headerIconPositionOthers = "Posición del ícono de otros objetivos"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "Brillo de píxel"
L.autocastGlow = "Brillo de autolanzamiento"
L.buttonGlow = "Brillo de botón"
L.procGlow = "Brillo de proc"
L.speed = "Velocidad"
L.animation_speed_desc = "La velocidad con la que la animación del brillo ocurre."
L.lines = "Líneas"
L.lines_glow_desc = "Número de líneas en la animación de brillo."
L.intensity = "Intensidad"
L.intensity_glow_desc = "La intensidad del efecto de brillo, mayor significa mas chispas."
L.length = "Largo"
L.length_glow_desc = "El largo de las líneas en la animación del brillo."
L.thickness = "Grosor"
L.thickness_glow_desc = "El grosor de las líneas en la animación de brillo."
L.scale = "Escala"
L.scale_glow_desc = "La escala del brillo en la animación."
L.startAnimation = "Comenzar animación"
L.startAnimation_glow_desc = "Este brillo tiene una animación de inicio, esto activara/desactivara dicha animación."

L.nameplateOptInHeaderOff = "\n\n\n\nPlacas de nombre de jefes modo 'opcional': Activar esta opción desactivará todas las placas de nombre de TODOS los módulos de jefe.\n\nTendrás que activar manualmente cada placa de nombre que desees.\n\n"
L.nameplateOptInHeaderOn = "\n\n\n\nPlacas de nombre de jefes modo 'opcional' ha sido |cFF33FF99ACTIVADO|r. Para ver las placas de nombre de jefes, ve a la configuración de una habilidad específica del jefe y enciende la opción de '|cFF33FF99placa de nombre|r'.\n\n"
L.nameplateOptInTitle = "Placas de nombre de jefes modo 'opcional'"
L.nameplateOptInWarning = "|cffff4411ADVERTENCIA!|r\n\nActivar el modo 'opcional' desactivará las placas de nombres de TODOS los módulos de jefe. Tendrás que activar cada mensaje que desees de manera manual.\n\nTu interfaz será recargada ¿Estás seguro?"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "Indicador de rango personalizado"
L.proximityTitle = "%d m / %d |4jugador:jugadores;" -- yd = yards (short)
L.proximity_name = "Proximidad"
L.soundDelay = "Retraso de sonido"
L.soundDelayDesc = "Especifica el tiempo que BigWigs debería esperar entre cada repetición de sonido cuando alguien está demasiado cerca de ti."

L.close = "Cerrar"
L.closeProximityDesc = "Cierra la ventana de proximidad.\n\nPara desactivarla completamente para un encuentro, debes ir a las opciones para ese jefe y desactivar la opción de 'Proximidad'."
L.lock = "Bloquear"
L.lockDesc = "Bloquea la ventana en el lugar en el que está, evitando que esta sea movida o redimensionada."
L.title = "Título"
L.titleDesc = "Muestra u oculta el título."
L.background = "Fondo"
L.backgroundDesc = "Muestra u oculta el fondo."
L.toggleSound = "Cambiar sonido"
L.toggleSoundDesc = "Cambia si la ventana de proximidad debe sonar o no cuando estás demasiado cerca de otro jugador."
L.soundButton = "Botón de sonido"
L.soundButtonDesc = "Muestra u oculta el botón de sonido."
L.closeButton = "Botón cerrar"
L.closeButtonDesc = "Muestra u oculta el botón cerrar."
L.showHide = "Mostrar/ocultar"
L.abilityName = "Nombre de habilidad"
L.abilityNameDesc = "Muestra u oculta el nombre de la habilidad sobre la ventana."
L.tooltip = "Tooltip"
L.tooltipDesc = "Muestra u oculta la descripción del hechizo si la ventana de proximidad está ligada a una habilidad del jefe."

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "Tipo de cuenta regresiva"
L.combatLog = "Registro automático de combate"
L.combatLogDesc = "Automáticamente comienza a registrar el combate cuando se inicia el temporizador de llamada de jefe y lo termina cuando acaba el encuentro."

L.pull = "Llamada de jefe"
L.engageSoundTitle = "Reproduce un sonido cuando un encuentro con el jefe haya comenzado"
L.pullStartedSoundTitle = "Reproduce un sonido cuando el temporizador de llamada de jefe se comienza"
L.pullStartedMessageTitle = "Muestra un mensaje cuando se inicie el temporizador de llamada"
L.pullFinishedSoundTitle = "Reproduce un sonido cuando el temporizador de llamada de jefe se termina"
L.pullStartedBy = "%s Lanzó una llamada."
L.pullStopped = "Temporizador de llamada de jefe cancelado por %s."
L.pullStoppedCombat = "Temporizador de llamada de jefe cancelado porque tú entraste en combate"
L.pullIn = "Llamada de jefe en %d seg"
L.sendPull = "Mandar una llamada para tu grupo."
L.wrongPullFormat = "Contador inválido para la llamada. Usa algo como: /pull 5"
L.countdownBegins = "Comenzar cuenta regresiva"
L.countdownBegins_desc = "Elige cuánto tiempo restante debe quedar en la llamada de jefe (en segundos) cuando la cuenta regresiva comience."
L.pullExplainer = "\n|cFF33FF99/pull|r empezará una cuenta atrás normal.\n|cFF33FF99/pull 7|r empezará una cuenta regresiva de 7 segundos, puedes utilizar cualquier número.\nO bien puedes asignar un atajo debajo.\n\n"
L.pullKeybindingDesc = "Elige un atajo para empezar una cuenta atrás."

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "Íconos"
L.raidIconsDescription = "Algunos encuentros pueden incluir elementos como habilidades de tipo bomba dirigidas a un jugador específico, un jugador perseguido, o un jugador específico puede ser de interés. Aquí puedes personalizar los íconos de banda que deben utilizarse para marcar a estos jugadores.\n\nSi un encuentro solo tiene una habilidad por la que vale la pena marcar, solo se utilizará el primer ícono. Un ícono nunca se usará para dos habilidades diferentes en el mismo encuentro, y cualquier habilidad dada siempre usará el mismo ícono la próxima vez.\n\n|cffff4411Ten en cuenta que si un jugador ya ha sido marcado manualmente, BigWigs nunca cambiará su ícono.|r"
L.primary = "Primario"
L.primaryDesc = "El primer ícono de banda que un encuentro debería usar. "
L.secondary = "Secundario"
L.secondaryDesc = "El segundo ícono de banda que un encuentro debería usar."

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "Sonidos"
L.soundsDesc = "BigWigs utiliza el canal de sonido 'General' para reproducir todos sus sonidos. Si encuentras que los sonidos son demasiado silenciosos o demasiado fuertes, abre la configuración de sonido de WoW y ajusta el deslizador de 'Volumen general' a un nivel que te guste.\n\nA continuación puedes configurar globalmente los diferentes sonidos que se reproducen para acciones específicas, o ponerlos en 'Ninguno' para desactivarlos. Si solo quieres cambiar un sonido para una habilidad específica del jefe, puedes hacerlo en la configuración del encuentro con el jefe.\n\n"
L.oldSounds = "Sonidos viejos"

L.Alarm = "Alarma"
L.Info = "Información"
L.Alert = "Alerta"
L.Long = "Largo"
L.Warning = "Aviso"
L.onyou = "Un hechizo, efecto o perjuicio está en ti"
L.underyou = "Debes moverte fuera del hechizo que está debajo de ti"
L.privateaura = "Cuando un 'Aura Privada' está sobre ti"

L.customSoundDesc = "Reproduce el sonido personalizado seleccionado en lugar del suministrado por el módulo."
L.resetSoundDesc = "Restablece los sonidos anteriores a sus valores predeterminados."
L.resetAllCustomSound = "Si has personalizado los sonidos para cualquier encuentro con el jefe, este botón los restablecerá TODOS para que se usen los sonidos definidos aquí."
L.soundResetPrint = "El módulo '|cFF436EEE%s|r' usa un sonido personalizado llamado '|cFF436EEE%s|r' que ya no existe. Restableciendo al valor predeterminado."

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "Estadísticas del jefe"
L.bossStatsDescription = "Registro de varias estadísticas relacionadas con los jefes como la cantidad de veces que has salido victorioso, la cantidad de veces que has sido derrotado, la fecha de la primera victoria y la victoria más rápida. Estas estadísticas se pueden ver en la ventana de configuración de cada jefe, pero permanecerán ocultas en los jefes que no tengan todavía registro de estadísticas."
L.createTimeBar = "Mostrar la barra 'Mejor tiempo'"
L.bestTimeBar = "Mejor tiempo"
L.healthPrint = "Vida: %s."
L.healthFormat = "%s (%.1f%%)"
L.chatMessages = "Mensajes de chat"
L.newFastestVictoryOption = "Nueva victoria más rápida"
L.victoryOption = "Fuiste victorioso"
L.defeatOption = "Fuiste derrotado"
L.bossHealthOption = "Vida del jefe"
L.bossVictoryPrint = "Fuiste victorioso ante '%s' después de %s." -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "Fuiste derrotado por '%s' después de %s." -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "Nueva victoria más rápida: (-%s)" -- New fastest victory: (-COMBAT_DURATION)

-----------------------------------------------------------------------
-- Timeline.lua
--

L.timeline = "Línea temporal"
L.blizzTimelineSettings = "Ajustes de la línea temporal de Blizzard"
L.blizzTimelineSettingsNote = "|cffff4411Estas opciones solo controlan los ajustes de Blizzard y están aquí como comodidad.|r"
L.enableBlizzTimeline = "Activar línea temporal de Blizzard"
L.enableBlizzTimelineDesc = "Esto mostrará todos los temporizadores de encuentros de jefes en la línea temporal de Blizzard."
L.show_bars = "Mostrar barras de"
L.bigwigsEnhancedTimers = "Temporizadores mejorados de BigWigs mostrados como barras de BigWigs |cFF33FF99(recomendado)|r"
L.blizzBasicAsBars = "Temporizadores básicos de Blizzard mostrados como barras de BigWigs"
L.blizzBasicAsBlizzTimeline = "Temporizadores básicos de Blizzard mostrados en la línea temporal de Blizzard"
L.developerMode = "Modo desarrollador"
L.enhancedModeWarning = "¡ADVERTENCIA!\n\nDesactivar el modo mejorado deshabilitará muchas funciones de BigWigs, incluyendo:\n\nColores de barras, renombres de hechizos, contadores, sonido/voz personalizado, cuentas regresivas, activación/desactivación de barras, mensajes adicionales, etc."
L.blizzTimelineEnhancedWarning = "¡ADVERTENCIA!\n\nLa línea temporal de Blizzard no admite funciones mejoradas de BigWigs. NO verás hechizos renombrados y verás temporizadores inexactos.\n\n¿Seguro que quieres activarlo?"

-----------------------------------------------------------------------
-- Victory.lua
--

L.Victory = "Victoria"
L.victoryHeader = "Configura las acciones que deben tomarse después de derrotar un encuentro con el jefe."
L.victorySound = "Reproduce un sonido de victoria"
L.victoryMessages = "Muestra los mensajes de derrota del jefe"
L.victoryMessageBigWigs = "Mostrar el mensaje de BigWigs"
L.victoryMessageBigWigsDesc = "El mensaje de BigWigs es un simple mensaje de \"el jefe ha sido derrotado\""
L.victoryMessageBlizzard = "Mostrar el mensaje de Blizzard"
L.victoryMessageBlizzardDesc = "El mensaje de Blizzard es una gran animación de \"el jefe ha sido derrotado\" en el centro de tu pantalla."
L.defeated = "%s ha sido derrotado"

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "Derrota"
L.wipeSoundTitle = "Reproduce un sonido cuando tú mueres por un jefe"
L.respawn = "Reaparición"
L.showRespawnBar = "Mostrar la barra de reaparición"
L.showRespawnBarDesc = "Muestra una barra después de que mueres por un jefe mostrando el tiempo hasta que el jefe reaparezca."
