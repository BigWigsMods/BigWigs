local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "esES")
if not L then return end

L.tempRenameFeat = "Ahora puedes |cFF436EEErenombrar|r cualquier habilidad de jefe abriendo sus ajustes avanzados (>>) y haciendo clic en la pestaña de renombres."

-- API.lua
L.showAddonBar = "El addon '|cFF436EEE%s|r' creó la barra '%s'."
L.requestAddonProfile = "El addon '|cFF436EEE%s|r' acaba de crear una copia de la cadena de exportación de tu perfil para el perfil llamado |cFF33FF99'%s'|r."
L.shortMinutesAndSeconds = "%d Min %d Seg" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d Seg" -- 28 Seconds
L.shortSubTenSeconds = "%.1f Seg" -- 3.2 Seconds
L.accept = "Aceptar"
L.cancel = "Cancelar"
L.confirm_profile_swap = "El addon |cFF436EEE\"%s\"|r quiere cambiar automáticamente tu perfil de BigWigs a otro perfil llamado:\n\n|cFF33FF99\"%s\"|r\n\n¿Seguro que quieres hacer esto?"

-- Core.lua
L.berserk = "Rabia"
L.berserk_desc = "Muestra un contador que avisa cuando el jefe entrará en rabia"
L.altpower = "Indicador de poder alternativo"
L.altpower_desc = "Muestra la ventana de poder alternativo, que indica la cantidad de poder alternativo que tienen los miembros de tu grupo."
L.infobox = "Caja de información"
L.infobox_desc = "Muestra un marco con información relacionada con el encuentro."
L.stages = "Fases"
L.stages_desc = "Activa las funciones relacionadas con varias fases del jefe como cambios de fase, barras de temporizador de duración de fase, etc."
L.warmup = "Calentamiento"
L.warmup_desc = "Tiempo hasta que el combate con el jefe comience."
L.proximity = "Indicador de proximidad"
L.proximity_desc = "Muestra la ventana de proximidad cuando sea apropiada para este encuentro, listando los jugadores que están demasiado cerca de ti."
L.adds = "Esbirros"
L.adds_desc = "Activa las funciones relacionadas con los esbirros que aparecerán durante un encuentro con un jefe."
L.health = "Salud"
L.health_desc = "Activa las funciones para mostrar varias informaciones de salud durante un encuentro con un jefe."
L.energy = "Energía"
L.energy_desc = "Activa las funciones para mostrar varias informaciones de energía durante un encuentro con un jefe."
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
L.guildRelease = "Estás usando la versión de BigWigs %d hecha para tu hermandad, basada en la versión %d del addon oficial."
L.getNewRelease = "Tu BigWigs está desfasado (/bwv) pero puedes actualizarlo fácilmente con el cliente de CurseForge. También puedes actualizarlo manualmente desde curseforge.com o addons.wago.io."
L.warnTwoReleases = "Tu BigWigs está 2 versiones desfasado! Tu versión puede tener fallos, faltarle características, o temporizadores incorrectos. Es muy recomendable que lo actualices."
L.warnSeveralReleases = "|cffff0000Tu BigWigs está desfasado %d actualizaciones!! Te recomendamos MUCHÍSIMO que lo actualices cuanto antes para prevenir problemas de sincronización con otros jugadores!|r"
L.warnOldBase = "Estás usando una versión de hermandad de BigWigs (%d), pero tu versión de base (%d) está desfasada de %d actualizaciones. Esto puede causar problemas."

L.tooltipHint = "|cffeda55fClic derecho|r para acceder a las opciones."
L.activeBossModules = "Módulos de jefes activos:"

L.oldVersionsInGroup = "Alguien de tu grupo tiene una |cffff0000versión antigua|r de BigWigs. Para más detalles escribe /bwv."
L.upToDate = "Al día:"
L.outOfDate = "Desactualizado"
L.dbmUsers = "Jugadores con DBM:"
L.noBossMod = "Sin boss mod:"
L.offline = "Desconectado"

L.missingAddOnPopup = "¡No se encuentra el addon |cFF436EEE%s|r!"
L.missingAddOnRaidWarning = "¡No se encuentra el addon |cFF436EEE%s|r! No se mostrarán temporizadores en esta zona."
L.outOfDateAddOnPopup = "El addon |cFF436EEE%s|r está desactualizado!"
L.outOfDateAddOnRaidWarning = "El addon |cFF436EEE%s|r está desactualizado. Tienes v%d.%d.%d la última es v%d.%d.%d!"
L.disabledAddOn = "Tienes el addon |cFF436EEE%s|r deshabilitado, los contadores no se mostrarán."
L.removeAddOn = "Por favor elimina '|cFF436EEE%s|r' ya que está siendo reemplazado por '|cFF436EEE%s|r'."
L.outOfDateContentPopup = "¡ADVERTENCIA!\nHas actualizado |cFF436EEE%s|r pero también necesitas actualizar el addon principal |cFF436EEEBigWigs|r.\nIgnorar esto resultará en un mal funcionamiento."
L.outOfDateContentRaidWarning = "|cFF436EEE%s|r requiere la versión %d del addon principal |cFF436EEEBigWigs|r para funcionar correctamente, pero estás en la versión %d."
L.addOnLoadFailedWithReason = "BigWigs falló al cargar el addon |cFF436EEE%s|r por razones %q. ¡Avisa a los desarrolladores de BigWigs!"
L.addOnLoadFailedUnknownError = "BigWigs ha encontrado un error al cargar el addon |cFF436EEE%s|r. ¡Avisa a los desarrolladores de BigWigs!"
L.newFeatures = "Nuevas características de BigWigs:"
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
	["LittleWigs_Delves"] = "Profundidades",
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
L.spell_on_you = "BigWigs: Hechizo sobre tí"
L.spell_under_you = "BigWigs: Hechizo debajo de tí"
L.simple_no_voice = "Simple (Sin voz)"

-- Options.lua
L.options = "Opciones"
L.optionsKey = "ID: %s" -- The ID that messages/bars/options use
L.raidBosses = "Jefes de Banda"
L.dungeonBosses = "Jefes de Mazmorras"
L.introduction = "Bienvenido a BigWigs. Abróchese el cinturón y a comer cacahuetes mientras disfrutas del paseo. De manera no intrusiva te ayudará a preparar ese nuevo encuentro de banda como una cena de 7 platos para tu grupo de banda."
L.sound = "Sonido"
L.minimapIcon = "Icono del minimapa"
L.minimapToggle = "Cambia entre mostrar/ocultar el icono en el minimapa."
L.compartmentMenu = "Sin icono de compartimento"
L.compartmentMenu_desc =  "Desactivar esta opción hará que BigWigs no se muestre en el menú de compartimiento de addons. Recomendamos dejar esta opción activada."
L.configure = "Configurar"
L.resetPositions = "Reiniciar posiciones"
L.selectEncounter = "Seleccionar encuentro"
L.primary_aura_spellId = "ID del hechizo principal: %d"
L.secondary_aura_spellIds = "ID del hechizo secundario(s): %s"
L.auraDispelType = "Tipo de disipación: %s"
L.auraDispel_magic = "Magia"
L.auraDispel_curse = "Maldición"
L.auraDispel_disease = "Enfermedad"
L.auraDispel_poison = "Veneno"
L.auraDispel_bleed = "Hemorragia"
L.auraMechanic = "Mecánica: %s"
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
L.onApplied = "Al aplicarse"
L.onDose = "Al dosificarse"
L.onRemoved = "Al eliminarse"
L.listAbilities = "Listar las habilidades en el chat de grupo"
L.parenthesesID = "%s |cffA5A5A5(ID: %s)|r"

L.dbmFaker = "Fingir que estoy usando DBM"
L.dbmFakerDesc = "Si un usuario de DBM hace un chequeo de versión para ver quien está usando DBM, ellos te verán a ti en la lista. Muy útil para guilds que fuerzan a usar DBM."
L.zoneMessages = "Mostrar mensajes de la zona"
L.zoneMessagesDesc = "Desactivando esto dejará de mostrar mensajes cuando entres en una zona donde BigWigs tenga un modulo, pero no lo tengas instalado. Recomendamos que dejes esto activo pues será la única notificación que recibirás si creamos módulos nuevos para una zona que encontréis útil."
L.englishSayMessages = "Mensajes de texto solo en inglés"
L.englishSayMessagesDesc = "Todos los mensajes de 'decir' y 'gritar' que envíes en el chat durante un encuentro con un jefe siempre estarán en inglés. Puede resultar útil si estás con un grupo de jugadores que mezclan idiomas."

L.slashDescTitle = "|cFFFED000Lista de comandos:|r"
L.slashDescPull = "|cFFFED000/pull:|r Envía una cuenta atrás de inicio de combate a tu banda."
L.slashDescBreak = "|cFFFED000/break:|r Envía un temporizador de descanso para tu banda."
L.slashDescRaidBar = "|cFFFED000/raidbar:|r Envía una barra personalizada a tu banda."
L.slashDescLocalBar = "|cFFFED000/localbar:|r Crea una barra personal que solo tú puedes verla."
L.slashDescRange = "|cFFFED000/range:|r Abre el indicador de rango."
L.slashDescVersion = "|cFFFED000/bwv:|r Realiza una comprobación de versiónes de BigWigs."
L.slashDescConfig = "|cFFFED000/bw:|r Abre la configuración de BigWigs."

L.gitHubDesc = "|cFF33FF99BigWigs es de código abierto alojado en GitHub. Siempre estamos buscando gente para ayudarnos y cualquiera es bienvenido para inspeccionar nuestro código, hacer contribuciones y reportar errores. BigWigs es tan genial a día de hoy en gran parte por la gran comunidad de WoW que nos ayuda.|r"

L.BAR = "Barras"
L.MESSAGE = "Mensajes"
L.ICON = "Icono"
L.SAY = "Decir"
L.FLASH = "Destello"
L.EMPHASIZE = "Enfatizar"
L.ME_ONLY = "En mi únicamente"
L.ME_ONLY_desc = "Cuando activas esta opción los mensajes para esta habilidad solo serán mostrados cuando te afecten. Por ejemplo, 'Bomba: Jugador' solo se mostrará si está en ti."
L.PULSE = "Pulso"
L.PULSE_desc = "Para complementar el flash de pantalla, también puedes tener un icono relacionado con esta habilidad específica que se mostrará momentáneamente en el medio de la pantalla para tratar de atraer tu atención."
L.MESSAGE_desc = "La mayoría de las habilidades de los encuentros se presentan con uno o más mensajes que BigWigs mostrará en tu pantalla. Si desactivas esta opción, ningún mensaje de esta opción, si lo hay, será mostrado."
L.BAR_desc = "Las barras serán mostradas en el momento apropiado. Si esta habilidad está acompañada por una barra que quieres ocultar, desactiva esta opción."
L.FLASH_desc = "Algunas habilidades son más importantes que otras. Si quieres ver un flash cuando esta habilidad sea inminente o usada, activa esta opción."
L.ICON_desc = "BigWigs puede marcar personajes afectados por habilidades con un icono. Esto hace que sea más fácil detectarlos."
L.SAY_desc = "Los bocadillos de chat son fáciles de ver. BigWigs usará un mensaje para anunciar a la gente cercana sobre un efecto en ti."
L.EMPHASIZE_desc = "Activando esto enfatizará algunos mensajes asociados con esta habilidad, haciéndolos más grandes y visibles. Puedes ajustar el tamaño y la fuente de los mensajes enfatizados en las opciones principales debajo de \"Mensajes\"."
L.PROXIMITY = "Ventana de proximidad"
L.PROXIMITY_desc = "Algunas habilidades requieren que te separes. La ventana de proximidad se ajustará específicamente para esa habilidad para que sepas de un vistazo si estás a salvo o no."
L.ALTPOWER = "Indicador de poder alternativo"
L.ALTPOWER_desc = "Algunos encuentros usarán la mecánica de poder alternativo en jugadores de tu grupo. El indicador de poder alternativo proporciona un breve repaso sobre quien tiene menos/más poder alternativo, lo que puede ser útil para tácticas o asignaciones específicas."
L.TANK = "Tanques únicamente"
L.TANK_desc = "Algunas habilidades son importantes solo para tanques. Si quieres ver advertencias para este tipo de habilidades independientemente de tu rol, desactiva esta opción."
L.HEALER = "Sanadores únicamente"
L.HEALER_desc = "Algunas habilidades sólo son importantes para sanadores. Si quieres ver alertas para este tipo de habilidades independientemente de tu rol, desactiva esta opción."
L.TANK_HEALER = "Sólo Tanques y Sanadores"
L.TANK_HEALER_desc = "Algunas habilidades son importantes solo para tanques y sanadores. Si quieres ver advertencias para este tipo de habilidades independientemente de tu rol, desactiva esta opción."
L.DISPEL = "Disipables únicamente"
L.DISPEL_desc = "Si quieres ver avisos para esta habilidad incluso cuando no puedas disiparla, desactiva esta opción."
L.VOICE = "Voz"
L.VOICE_desc = "Si tienes un plugin de voz instalado, esta opción le permitirá reproducir un archivo de sonido que hable en este aviso para ti."
L.COUNTDOWN = "Cuenta atrás"
L.COUNTDOWN_desc = "Si está activo, una cuenta atrás vocal y visual será agregada para los últimos 5 segundos. Imagina a alguien contando hacia atrás \"5... 4... 3... 2... 1...\" con un número grande en el medio de la pantalla."
L.CASTBAR_COUNTDOWN = "Cuenta atrás (solo para barras de lanzamiento)"
L.CASTBAR_COUNTDOWN_desc = "Si está activo, una cuenta atrás vocal y visual se añadirá para los últimos 5 segundos de las barras de lanzamiento."
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "Las habilidades de jefes habitualmente reproducen sonidos para ayudarte con ellas. Si desactivas esta opción, ningún sonido adjunto sonará."
L.CASTBAR = "Barras de lanzamiento"
L.CASTBAR_desc = "Barras de lanzamiento se muestran a veces con ciertos jefes, normalmente para atraer la atención de que una habilidad crítica está en camino. Si esta habilidad está acompañada por una barra de lanzamiento que quieres ocultar, desactiva esta opción."
L.SAY_COUNTDOWN = "Decir cuenta atrás"
L.SAY_COUNTDOWN_desc = "Las burbujas de chat son fáciles de detectar. BigWigs usará múltiples mensajes de cuenta atrás para alertar a los que estén cerca que una habilidad en ti está a punto de expirar."
L.ME_ONLY_EMPHASIZE = "Enfatizar (sólo en mi)"
L.ME_ONLY_EMPHASIZE_desc = "Habilitar esto enfatizará cualquier mensaje asociado con esta habilidad SOLO si se lanza sobre ti, mostrándolo más grande y visible."
L.NAMEPLATE = "Placas de Nombre"
L.NAMEPLATE_desc = "Si está habilitado, características como íconos y texto relacionados con esta habilidad específica se mostrarán en tus placas de nombre. Esto facilita ver qué NPC específico está lanzando una habilidad cuando hay múltiples NPCs que la lanzan."
L.PRIVATE = "Auras privadas"
L.PRIVATE_desc = "¡Estas opciones son únicamente para alertas y barras de lanzamiento generales! Puedes cambiar el sonido cuando eres el objetivo de esta habilidad seleccionando \"Sonidos de Aura privada\" en el desplegable \"Seleccionar encuentro\" arriba a la derecha."

L.advanced_options = "Opciones avanzadas"
L.back = "<< Volver"

L.tank = "|cFFFF0000Solo alertas para tanques.|r "
L.healer = "|cFFFF0000Solo alertas para sanadores.|r "
L.tankhealer = "|cFFFF0000Solo alertas para tanque y sanador.|r "
L.dispeller = "|cFFFF0000Solo alertas para disipadores.|r "

L.renames = "Renombres"
L.noteLabel = "%s (|cFFFFFF99%s|r)"
L.renameLabel = "%s (|cFF3366FF%s|r)"
L.renameHeader = "Establece un nombre personalizado para la habilidad. Este texto se usará en lugar del nombre del hechizo en todos los mensajes y barras.\n\n"
L.spellName = "Nombre del hechizo"
L.spellNameResetDesc = "Esta habilidad tiene un nombre personalizado por defecto, haz clic en este botón para usar el nombre original (normalmente un nombre de hechizo)."

-- Sharing.lua
L.import = "Importar"
L.import_info = "Después de ingresar el código de importación, puedes seleccionar qué configuraciones te gustaría importar.\nSi las configuraciones no están disponibles en el código de importación, no serán seleccionables."
L.import_info_active = "Elige qué partes te gustaría importar y luego haz clic en el botón de importar."
L.import_info_none = "|cFFFF0000El código de importación es incompatible o está desactualizada.|r"
L.export = "Exportar"
L.export_core = "Exportar el principal"
L.export_info = "Selecciona qué configuraciones te gustaría exportar y compartir con otros.\n\n|cffff4411Solo puedes compartir configuraciones generales y estas no tienen efecto en las configuraciones específicas del jefe.|r"
L.export_string = "Código de Exportación"
L.export_string_desc = "Copia este código de BigWigs si deseas compartir tus configuraciones."
L.import_string = "Código de Importación"
L.import_string_desc = "Pega aquí el código de BigWigs que deseas importar."
L.position = "Posición"
L.settings = "Configuraciones"
L.other_settings = "Otras Configuraciones"
L.nameplate_settings_import_desc = "Importa todas las configuraciones de placas de nombre."
L.nameplate_settings_export_desc = "Exporta todas las configuraciones de placas de nombre."
L.position_import_bars_desc = "Importa la posición (anclajes) de las barras."
L.position_import_messages_desc = "Importa la posición (anclajes) de los mensajes."
L.position_import_countdown_desc = "Importa la posición (anclajes) de la cuenta atrás."
--L.position_import_auras_desc = "Import the position (anchors) of the auras."
L.position_export_bars_desc = "Exporta la posición (anclajes) de las barras."
L.position_export_messages_desc = "Exporta la posición (anclajes) de los mensajes."
L.position_export_countdown_desc = "Exporta la posición (anclajes) de la cuenta atrás."
--L.position_export_auras_desc = "Export the position (anchors) of the auras."
L.settings_import_bars_desc = "Importa las configuraciones generales de las barras, como tamaño, fuente, etc."
L.settings_import_messages_desc = "Importa las configuraciones generales de los mensajes, como tamaño, fuente, etc."
L.settings_import_countdown_desc = "Importa las configuraciones generales de la cuenta atrás, como voz, tamaño, fuente, etc."
--L.settings_import_auras_desc = "Import the general aura settings such as size, font, etc."
L.settings_export_bars_desc = "Exporta las configuraciones generales de las barras, como tamaño, fuente, etc."
L.settings_export_messages_desc = "Exporta las configuraciones generales de los mensajes, como tamaño, fuente, etc."
L.settings_export_countdown_desc = "Exporta las configuraciones generales de la cuenta atrás, como voz, tamaño, fuente, etc."
--L.settings_export_auras_desc = "Export the general aura settings such as size, font, etc."
L.colors_import_bars_desc = "Importa los colores de las barras."
L.colors_import_messages_desc = "Importa los colores de los mensajes."
L.color_import_countdown_desc = "Importa el color de la cuenta atrás."
L.colors_export_bars_desc = "Exporta los colores de las barras."
L.colors_export_messages_desc = "Exporta los colores de los mensajes."
L.color_export_countdown_desc = "Exporta el color de la cuenta atrás."
L.confirm_import = "Las configuraciones seleccionadas que estás a punto de importar sobrescribirán las configuraciones en tu perfil actualmente seleccionado:\n\n|cFF33FF99\"%s\"|r\n\n¿Estás seguro de que deseas hacer esto?"
L.confirm_import_addon = "El addon |cFF436EEE\"%s\"|r quiere importar automáticamente nuevas configuraciones de BigWigs que sobrescribirán las configuraciones en el perfil de BigWigs actualmente seleccionado:\n\n|cFF33FF99\"%s\"|r\n\n¿Estás seguro de que deseas hacer esto?"
L.confirm_import_addon_new_profile = "El addon |cFF436EEE\"%s\"|r quiere crear automáticamente un nuevo perfil de BigWigs llamado:\n\n|cFF33FF99\"%s\"|r\n\nAceptar este nuevo perfil también lo seleccionará como perfil actual."
L.confirm_import_addon_edit_profile = "El addon |cFF436EEE\"%s\"|r quiere editar automáticamente uno de tus perfiles de BigWigs llamado:\n\n|cFF33FF99\"%s\"|r\n\nAceptar estos cambios también lo seleccionará como perfil actual."
L.no_string_available = "No hay código de importación almacenado para importar. Primero importa un código."
L.no_import_message = "No se importaron las configuraciones."
L.import_success = "Importado: %s" -- Importado: Anclajes de Barras, Colores de Mensajes
L.imported_bar_positions = "Posiciones de Barras"
L.imported_bar_settings = "Configuraciones de Barras"
L.imported_bar_colors = "Colores de Barras"
L.imported_message_positions = "Posiciones de Mensajes"
L.imported_message_settings = "Configuraciones de Mensajes"
L.imported_message_colors = "Colores de Mensajes"
L.imported_countdown_position = "Posición de cuenta atrás"
L.imported_countdown_settings = "Configuraciones de cuenta atrás"
L.imported_countdown_color = "Color de cuenta atrás"
L.imported_nameplate_settings = "Configuraciones de Placas de Nombre"
L.imported_mythicplus_settings = "Mítica+ opciones"
L.mythicplus_settings_import_desc = "Importa todas las opciones de Mítica+."
L.mythicplus_settings_export_desc = "Exporta todas las opciones de Mítica+."
L.imported_battleres_settings = "Opciones de Battle Res"
L.battleres_settings_import_desc = "Importa todas las opciones de Battle Res."
L.battleres_settings_export_desc = "Exporta todas las opciones de Battle Res."
--L.imported_auras_positions = "Auras Position"
--L.imported_auras_settings = "Auras Settings"
--L.imported_auras_sounds = "Auras Custom Sounds"
--L.auras_custom_sounds = "Custom Sounds"
--L.auras_custom_sounds_import_desc = "Import the custom aura sounds. This replaces all of your current custom aura sounds."
--L.auras_custom_sounds_export_desc = "Export the custom aura sounds."
L.imported_combattimer_settings = "Configuración de Temporizador de combate"
L.combattimer_settings_import_desc = "Importa toda la configuración de Temporizador de combate."
L.combattimer_settings_export_desc = "Exporta toda la configuración de Temporizador de combate."
--L.imported_lfgtimer_settings = "LFG Timer Settings"
--L.lfgtimer_settings_import_desc = "Import all LFG Timer settings."
--L.lfgtimer_settings_export_desc = "Export all LFG Timer settings."
L.confirm_export_disabled_plugin = "Tienes |cFF33FF99\"%s\"|r desactivado.\n\nCuando lo exportes esta opción estará desactivada para quien importe esta cadena, |cffff8000incluso aunque quieran usarlo.|r.\n\n¿Estás seguro de querer hacer esto?"
L.confirm_import_disabled_plugin = "La configuración que estás a punto de importar tiene desactivado |cFF33FF99\"%s\"|r.\n\nImportarlo te lo desactivará a ti también.\n\n¿Estás seguro de querer hacer esto?"
L.export_bosses = "Exportar Jefes"
L.export_bosses_info = "La configuración de todos los jefes en los lugares seleccionados debajo será exportada."
L.raids_section = "Bandas"
L.expansion_dungeons_section = "Mazmorras de la expansión"
L.seasonal_dungeons_section = "Mazmorras de temporada"
L.confirm_import_addon_boss_settings = "El addon |cFF436EEE\"%s\"|r quiere modificar automáticamente la configuración de BigWigs para todos los jefes de las siguientes zonas:\n\n|cFFFFFF99%s|r\n\nEsto se va a aplicar al siguiente perfil:\n\n|cFF33FF99\"%s\"|r\n\n¿Seguro que quieres hacer esto?"

-- InstanceSharing.lua
L.sharing_window_title = "Compartir configuración del jefe"
L.sharing_flags = "Configuración general"
L.sharing_flags_desc = "Importa configuraciones que controlan cosas como 'mostrar barra', 'reproducir sonido', 'mostrar mensaje', etc.\nCubren la mayoría de las casillas en la configuración de habilidades."
L.sharing_export_flags_desc = "Exporta configuraciones que controlan cosas como 'mostrar barra', 'reproducir sonido', 'mostrar mensaje', etc.\nCubren la mayoría de las casillas en la configuración de habilidades."
L.sharing_renames_desc = "Importa los renombres personalizados configurados."
L.sharing_export_renames_desc = "Exporta los renombres personalizados configurados."
L.sharing_sounds_desc = "Importa qué sonidos reproducir para las habilidades."
L.sharing_export_sounds_desc = "Exporta qué sonidos reproducir para las habilidades."
L.sharing_auras_desc = "Importar los sonidos de aura configurados."
--L.sharing_export_auras_desc = "Export the configured aura sounds."
L.sharing_colors_desc = "Importa la configuración de colores para barras y mensajes."
L.sharing_export_colors_desc = "Exporta la configuración de colores para barras y mensajes."
L.confirm_instance_import = "La configuración seleccionada que estás a punto de importar sobrescribirá la configuración de tu perfil actualmente seleccionado:\n\n|cFF33FF99\"%s\"|r\n\nEstancia:\n|cFFBB66FF\"%s\"|r\n\n¿Seguro que quieres hacer esto?"
L.status_text_paste_import = "Pega una cadena de importación válida"
L.exporting_instance = "Exportando |cFFBB66FF%s|r" -- Exporting Molten Core
L.importing_instance = "Importando |cFFBB66FF%s|r" -- Importing Molten Core
L.share = "Compartir"

-- Statistics
L.statistics = "Estadísticas"
L.defeat = "Derrota"
L.defeat_desc = "La cantidad total de veces que has sido derrotado en este encuentro con este jefe."
L.victory = "Victoria"
L.victory_desc = "La cantidad total de veces que has salido victorioso en este encuentro con este jefe."
L.fastest = "Más Rápida"
L.fastest_desc = "La victoria más rápida y la fecha en que ocurrió. (Año/Mes/Día)"
L.first = "Primera"
L.first_desc = "La primera vez que saliste victorioso en este encuentro, formato:\n[Cantidad de derrotas antes de la primera victoria] - [Duración del combate] - [Año/Mes/Día de la victoria]"

-- Difficulty levels for statistics display on bosses
L.unknown = "Desconocido"
L.LFR = "LFR"
L.normal = "Normal"
L.heroic = "Heroico"
L.mythic = "Mítico"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|aLFR"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|aNormal"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|aHeroico"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|aMítico"
L.timewalk = "Paseo en el Tiempo"
L.solotier8 = "Solo Nivel 8"
L.solotier11 = "Solo Nivel 11"
L.story = "Historia"
L.mplus = "Mítica+ %d"
L.SOD = "Temporada de Descubrimiento"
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
L.world = "Mundo" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "Herramientas"
L.toolsDesc = "BigWigs ofrece varias herramientas o características de \"calidad de vida\" para acelerar y simplificar el proceso de enfrentamiento con los jefes."

L.reloadUIWarning = "Cambiar esta función recargará la interfaz, mostrando la pantalla de carga por un momento. ¿Estás seguro?"
L.qualityOfLife = "Calidad de vida"
L.notYetImplemented = "Todavía no se ha implementado" -- When a feature hasn't been implemented yet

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

L.battleResTitle = "Resurrección en combate"
L.battleResDesc = "Un icono que muestra cuántas cargas de resurrección en combate hay disponibles y el tiempo para conseguir otra carga."
L.battleResDesc2 = "\nTu |cFF33FF99Historial de resurrección en combate|r puede verse en la ventana de opciones cuando pases el ratón por encima del icono.\nAviso: Esta ventana de opciones solo se mostrará al estar fuera de combate.\n\n"
L.battleResHistory = "Historial de resurrección en combate:"
L.battleResDurationText = "Duración del texto"
L.battleResChargesText = "Texto de cargas"
L.battleResNoCharges = "0 cargas disponibles"
L.battleResHasCharges = "1 o más cargas disponibles"
L.battleResPlaySound = "Reproducir un sonido cuando se consiga una nueva carga"
L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t Textura de icono (ID del hechizo)"
L.iconTextureSpellIDError = "Tienes que introducir un ID de hechizo válido para usarlo como textura del icono."
L.battleResModeIcon = "Modo: Icono"
L.battleResModeText = "Modo: Solo texto"
L.battleResModeTextTooltip = "Mostrar un fondo temporal para ayudar a mover la opción de resurrención en combate y para ver el área del ratón."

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
L.bossStagesTimerDesc = "Un temporizador que se reinicia cada vez que un jefe cambia de fase, con un tooltip para ver el historial de etapas. Solo está activo en jefes con múltiples etapas."
L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tHistorial de etapas del jefe"
L.stage = "Etapa %s"

L.backgroundColor = "Color de fondo"
L.inactive = "Inactivo"
L.whenInactive = "Cuando está inactivo"
L.doNothing = "No hacer nada"
L.hide = "Ocultar"
L.colorFade = "Color/Fundido"
L.inProgress = "En progreso"
L.textFormat = "Formato de texto"
L.tooltipHistoryMaxLines = "Historial: Máximo de líneas"
L.tooltipHistoryMaxLinesDesc = "Elige cuántas líneas de historial debe mostrar el tooltip."
L.tooltipHistoryResetConditions = "Historial: Condiciones de reinicio"
L.tooltipHistoryResetConditionsDesc = "Elige las condiciones para cuando el historial del tooltip debe reiniciarse."
L.enteringRaid = "Entrando en una banda"
L.enteringDungeon = "Entrando en una mazmorra"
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
L.keystoneRefreshParty = "Actualizar grupo"
L.keystoneHeaderGuild = "Hermandad"
L.keystoneRefreshGuild = "Actualizar hermandad"
L.keystoneLevelTooltip = "Nivel de Piedra: |cFFFFFFFF%s|r"
L.keystoneMapTooltip = "Mazmorra: |cFFFFFFFF%s|r"
L.keystoneRatingTooltip = "Índice de Mítica+: |cFFFFFFFF%d|r"
L.keystoneHiddenTooltip = "El jugador ha escogido ocultar esta información."
L.keystoneTabOnline = "En línea"
L.keystoneTabAlts = "Alters"
L.keystoneTabTeleports = "Teletransportes"
L.keystoneHeaderMyCharacters = "Mis personajes"
L.keystoneTeleportNotLearned = "El hechizo de teletransporte '|cFFFFFFFF%s|r' |cFFFF4411no está aprendido|r todavía."
L.keystoneTeleportOnCooldown = "El hechizo de teletransporte '|cFFFFFFFF%s|r' está actualmente |cFFFF4411en reutilización|r durante %d |4hora:horas; y %d |4minuto:minutos;."
L.keystoneTeleportReady = "El hechizo de teletransporte '|cFFFFFFFF%s|r' está |cFF33FF99listo|r, haz clic para lanzarlo."
L.keystoneTeleportInCombat = "No te puedes teletransportar aquí mientras estás en combate."
L.keystoneTabHistory = "Historial"
L.keystoneHeaderThisWeek = "Esta semana"
L.keystoneHeaderOlder = "Previas"
L.keystoneScoreGainedTooltip = "Puntuación obtenida: |cFFFFFFFF+%d|r\nPuntuación de mazmorra: |cFFFFFFFF%d|r"
L.keystoneCompletedTooltip = "Completada en tiempo: |cFFFFFFFF%d min %d seg|r\nLímite de tiempo: |cFFFFFFFF%d min %d seg|r"
L.keystoneFailedTooltip = "No completada en tiempo: |cFFFFFFFF%d min %d seg|r\nLímite de tiempo: |cFFFFFFFF%d min %d seg|r"
L.keystoneExplainer = "Una colección de varias herramientas para mejorar la experiencia en Mítica+."
L.keystoneAutoSlot = "Introducir automáticamente la piedra angular"
L.keystoneAutoSlotDesc = "Introduce automáticamente tu piedra angular en la ranura al abrir la fuente de poder."
L.keystoneAutoSlotMessage = "Introducida automáticamente %s en la ranura de piedra angular."
L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t Piedra introducida automáticamente"
L.keystoneModuleName = "Mítica+"
L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
L.keystoneStartMessage = "¡%s +%d empieza ahora!" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
L.keystoneCountdownExplainer = "Cuando empieces una mazmorra Mítica+ sonará una cuenta atrás. Elige qué voz te gustaría escuchar y cuándo quieres que empiece la cuenta atrás.\n\n"
L.keystoneCountdownBeginsDesc = "Escoge cuánto tiempo debe quedar en el contador inicial de Mítica+ para que la cuenta atrás empiece a sonar."
L.keystoneCountdownBeginsSound = "Reproduce un sonido cuando la cuenta atrás de la Mítica+ empiece"
L.keystoneCountdownEndsSound = "Reproduce un sonido cuando la cuenta atrás de la Mítica+ termine"
L.keystoneViewerTitle = "Visor de Piedra angular"
L.keystoneHideGuildTitle = "Ocultar mi piedra angular a los miembros de hermandad"
L.keystoneHideGuildDesc = "|cffff4411No recomendado.|r Esta opción evitará que tus miembros de hermandad vean tu piedra angular. Cualquiera en tu grupo seguirá siendo capaz de verla."
L.keystoneHideGuildWarning = "Desactivar la opción de que tus miembros de hermandad vean tu piedra angular |cffff4411no está recomendado|r.\n\n¿Estás seguro de que quieres hacer esto?"
L.keystoneAutoShowEndOfRun = "Mostrar al acabar la Mítica+"
L.keystoneAutoShowEndOfRunDesc = "Enseña automáticamente el visor de piedra angular cuando acabe la mazmorra Mítica+.\n\n|cFF33FF99Esto puede ayudarte a ver las nuevas piedras angulares que haya conseguido tu grupo.|r"
L.keystoneViewerExplainer = "Puedes abrir el visor de piedras angular usando el comando |cFF33FF99/key|r o clicando el botón de abajo.\n\n"
L.keystoneViewerOpen = "Abrir el visor de piedras angular"
L.keystoneViewerKeybindingExplainer = "\n\nPuedes seleccionar un atajo para abrir el visor de piedra angular:\n\n"
L.keystoneViewerKeybindingDesc = "Escoger un atajo para abrir el visor de piedra angular."
L.keystoneClickToWhisper = "Clica para abrir una ventana de susurro"
L.keystoneClickToTeleportNow = "\nClica para teletransportarte aquí"
L.keystoneClickToTeleportCooldown = "\nNo puedes teletransportarte, hechizo en reutilización"
L.keystoneClickToTeleportNotLearned = "\nNo puedes teletransportarte, hechizo no aprendido"
L.keystoneHistoryRuns = "%d total"
L.keystoneHistoryRunsThisWeekTooltip = "Cantidad de mazmorras esta semana: |cFFFFFFFF%d|r"
L.keystoneHistoryRunsOlderTooltip = "Cantidad de mazmorras en semanas anteriores: |cFFFFFFFF%d|r"
L.keystoneHistoryScore = "+%d puntuación"
L.keystoneHistoryScoreThisWeekTooltip = "Puntuación total ganada esta semana: |cFFFFFFFF+%d|r"
L.keystoneHistoryScoreOlderTooltip = "Puntuación total ganada en semanas anteriores: |cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
L.keystoneTeleportTip = "Clica el nombre de la mazmorra abajo para |cFF33FF99TELETRANSPORTE|r a la entrada de la mazmorra directamente."
L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|aEste es un personaje asaltante temporal." -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
L.keystoneSlashKeys = "También registra el comando |cFF33FF99/keys|r"
L.keystoneSlashKeystone = "También registra el comando |cFF33FF99/keystone|r"
L.unavailableWhilstInCombat = "No disponible en combate"

-- It doesn't really matter what you call it as long as it's recognizable and limited to ~6 characters
L.keystoneShortName_TheRookery = "ROOK"
L.keystoneShortName_DarkflameCleft = "DFC"
L.keystoneShortName_PrioryOfTheSacredFlame = "PRIORY"
L.keystoneShortName_CinderbrewMeadery = "LAGAR"
L.keystoneShortName_OperationFloodgate = "FLOOD"
L.keystoneShortName_TheaterOfPain = "TOP"
L.keystoneShortName_TheMotherlode = "ML"
L.keystoneShortName_OperationMechagonWorkshop = "WORK"
L.keystoneShortName_EcoDomeAldani = "ECODOMO"
L.keystoneShortName_HallsOfAtonement = "HOA"
L.keystoneShortName_AraKaraCityOfEchoes = "ARAK"
L.keystoneShortName_TazaveshSoleahsGambit = "GAMBIT"
L.keystoneShortName_TazaveshStreetsOfWonder = "CALLES"
L.keystoneShortName_TheDawnbreaker = "DAWN"
L.keystoneShortName_BlackRookHold = "BRH"
L.keystoneShortName_CourtOfStars = "CORTE"
L.keystoneShortName_DarkheartThicket = "DHT"
L.keystoneShortName_EyeOfAzshara = "OJO"
L.keystoneShortName_HallsOfValor = "VALOR"
L.keystoneShortName_MawOfSouls = "FAUCES"
L.keystoneShortName_NeltharionsLair = "NL"
L.keystoneShortName_TheArcway = "ARCWAY"
L.keystoneShortName_VaultOfTheWardens = "VOTW"
L.keystoneShortName_ReturnToKarazhanLower = "LKARA"
L.keystoneShortName_ReturnToKarazhanUpper = "UKARA"
L.keystoneShortName_CathedralOfEternalNight = "COEN"
L.keystoneShortName_SeatOfTheTriumvirate = "SEAT"
L.keystoneShortName_WindrunnerSpire = "AGUJA"
L.keystoneShortName_MagistersTerrace = "BANCAL"
L.keystoneShortName_MaisaraCaverns = "CAVERNAS"
L.keystoneShortName_NexusPointXenas = "NEXO"
L.keystoneShortName_AlgetharAcademy = "AA"
L.keystoneShortName_Skyreach = "TRECHO"
L.keystoneShortName_PitOfSaron = "FOSO"
L.keystoneShortName_KingsRest = "REPOSO"
L.keystoneShortName_TempleOfSethraliss = "TEMPLO"
L.keystoneShortName_RubyLifePools = "ESTANQUES"
L.keystoneShortName_TheBlindingVale = "VALLE"
L.keystoneShortName_VoidscarArena = "ARENA"
L.keystoneShortName_DenOfNalorakk = "GUARIDA"
L.keystoneShortName_MurderRow = "FRONTAL"
L.keystoneShortName_AltarOfFangs = "ALTAR"

-- These short names are for the bar that shows during the Mythic+ countdown
-- Use the real dungeon names but make them shorter to fit on the bar better
L.keystoneShortName_TheRookery_Bar = "Grajero"
L.keystoneShortName_DarkflameCleft_Bar = "Grieta"
L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "Priorato"
L.keystoneShortName_CinderbrewMeadery_Bar = "Lagar"
L.keystoneShortName_OperationFloodgate_Bar = "Compuerta"
L.keystoneShortName_TheaterOfPain_Bar = "Teatro"
L.keystoneShortName_TheMotherlode_Bar = "Veta Madre"
L.keystoneShortName_OperationMechagonWorkshop_Bar = "Taller"
L.keystoneShortName_EcoDomeAldani_Bar = "Ecodomo"
L.keystoneShortName_HallsOfAtonement_Bar = "Salas"
L.keystoneShortName_AraKaraCityOfEchoes_Bar = "Ara-Kara"
L.keystoneShortName_TazaveshSoleahsGambit_Bar = "Gambito"
L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "Calles"
L.keystoneShortName_TheDawnbreaker_Bar = "Rompealbas"
L.keystoneShortName_BlackRookHold_Bar = "Grajo Negro"
L.keystoneShortName_CourtOfStars_Bar = "Corte"
L.keystoneShortName_DarkheartThicket_Bar = "Arboleda"
L.keystoneShortName_EyeOfAzshara_Bar = "Ojo"
L.keystoneShortName_HallsOfValor_Bar = "Cámaras"
L.keystoneShortName_MawOfSouls_Bar = "Boca"
L.keystoneShortName_NeltharionsLair_Bar = "Guarida"
L.keystoneShortName_TheArcway_Bar = "Arquería"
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
L.keystoneShortName_KingsRest_Bar = "Reposo"
L.keystoneShortName_TempleOfSethraliss_Bar = "Sethraliss"
L.keystoneShortName_RubyLifePools_Bar = "Estanques"
L.keystoneShortName_TheBlindingVale_Bar = "Valle"
L.keystoneShortName_VoidscarArena_Bar = "Lacravacua"
L.keystoneShortName_DenOfNalorakk_Bar = "Guarida"
L.keystoneShortName_MurderRow_Bar = "Frontal"
L.keystoneShortName_AltarOfFangs_Bar = "Altar"

-- Instance Keys "Who has a key?"
L.instanceKeysTitle = "¿Quién tiene la piedra?"
L.instanceKeysDesc = "Cuando entres a una mazmorra mítica, los jugadores que tengan la piedra angular de esa mazmorra se mostrarán en una lista.\n\n"
L.instanceKeysTest8 = "|cFF00FF98Monje:|r +8"
L.instanceKeysTest10 = "|cFFFF7C0ADruida:|r +10"
L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d (%s)" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
L.instanceKeysShowAll = "Mostrar siempre a todos los jugadores"
L.instanceKeysShowAllDesc = "Activar esta opción mostrará a todos los jugadores en la lista, incluso si su piedra angular no pertenece a la mazmorra en la que estás."
L.instanceKeysOtherDungeonColor = "Otro color de mazmorra"
L.instanceKeysOtherDungeonColorDesc = "Escoge el color para los jugadores que tengan una piedra angular que no pertenezca a la mazmorra en la que estás."
L.instanceKeysEndOfRunDesc = "Por defecto la lista se mostrará cuando entres a una mazmorra mítica. Al activar esta opción también aparecerá la lista cuando termine la Mítica+."
L.instanceKeysHideTitle = "Esconder título"
L.instanceKeysHideTitleDesc = "Esconder el título \"¿Quién tiene la piedra?\"."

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

L.lfgTimerTitle = "Temporizador de BDG"
L.lfgTimerExplainer = "Cuando aparece la ventana emergente del BDG, BigWigs creará una barra diciéndote cuánto tiempo tienes para aceptar la cola.\n\n"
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
L.resetDesc = "Restablece la configuración anterior a sus valores predeterminados."
L.resetAll = "Restablecer todo"
--L.resetAllDesc = "Reset all the settings related to '%s' including any anchor positioning."
L.startTest = "Empezar test"
L.stopTest = "Parar test"
L.always = "Siempre"
L.never = "Nunca"

L.positionX = "Posición X"
L.positionY = "Posición Y"
L.positionExact = "Posicionamiento preciso"
L.positionDesc = "Introduce o mueve el deslizador si necesitas posicionar de manera precisa desde el anclaje."
L.copyCustomAnchorWidth = "Copiar ancho del ancla personalizada"
L.copyCustomAnchorWidthDesc = "Sobrescribe tu configuración de ancho con el ancho del ancla personalizada."
L.width = "Ancho"
L.height = "Alto"
L.size = "Tamaño"
L.sizeDesc = "Normalmente ajusta el tamaño deslizando el anclaje. Si necesitas un tamaño exacto puedes usar este deslizador o teclea el valor dentro de la casilla."
L.fontSizeDesc = "Ajusta el tamaño de la letra con el control deslizante o escribe el valor en la casilla, cuyo valor máximo es de 200."
L.disabled = "Desactivado"
L.disableDesc = "Estás a punto de desactivar la función '%s', aunque |cffff4411no se recomienda|r.\n\n¿Estás seguro de que quieres hacerlo?"
L.keybinding = "Atajo de teclado"
L.dragToResize = "Arrastra para cambiar el tamaño"
L.cannotMoveInCombat = "No puedes mover esto mientras estás en combate."

-- Anchor Points
L.UP = "Arriba"
L.DOWN = "Abajo"
L.TOP = "Superior"
L.RIGHT = "Derecha"
L.BOTTOM = "Inferior"
L.LEFT = "Izquierda"
L.TOPRIGHT = "Superior Derecha"
L.TOPLEFT = "Superior Izquierda"
L.BOTTOMRIGHT = "Inferior Derecha"
L.BOTTOMLEFT = "Inferior Izquierda"
L.CENTER = "Centrado"
L.CENTER_HORIZONTAL = "Centrado-Horizontal"
L.CENTER_VERTICAL = "Centrado-Vertical"
L.customAnchorPoint = "Avanzado: Punto de anclaje personalizado"
L.sourcePoint = "Punto de Origen"
L.destinationPoint = "Punto de Destino"
L.drawStrata = "Estratos"
L.medium = "Medio"
L.low = "Bajo"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "Poder alternativo"
L.altPowerDesc = "El marco de poder alternativo solo aparecerá en los jefes que utilicen el poder alternativo con los jugadores, lo cual es muy poco frecuente. El marco mide la cantidad de 'Poder alternativo' que tienes tú y tu grupo, mostrándolo en una lista. Para mover el marco, utiliza el botón de prueba de abajo."
L.toggleDisplayPrint = "El marco se mostrará la próxima vez. Para desactivarlo completamente para este encuentro, tienes que desactivarlo en las opciones del encuentro."
L.disabledDisplayDesc = "Desactiva el marco para todos los módulos que lo utilicen."
L.test = "Prueba"
L.altPowerTestDesc = "Muestra el marco de 'Poder alternativo', permitiéndote moverlo y simulando los cambios de poder que verías en un encuentro con un jefe."
L.yourPowerBar = "Tu barra de energía"
L.barColor = "Color de la barra"
L.barTextColor = "Color del texto de la barra"
L.additionalWidth = "Anchura adicional"
L.additionalHeight = "Altura adicional"
L.additionalSizeDesc = "Aumenta el tamaño del marco estándar ajustando este deslizador, o escribe el valor en la casilla cuyo máximo es 100."
L.yourPowerTest = "Tu energía: %d" -- Your Power: 42
L.yourAltPower = "Tu %s: %d" -- e.g. Your Corruption: 42
L.player = "Jugador %d" -- Player 7
L.disableAltPowerDesc = "Desactiva globalmente el marco de Poder alternativo, nunca se mostrará en ningún encuentro con jefes."

-----------------------------------------------------------------------
-- Auras.lua
--

L.auras = "Auras" -- Buffs/Debuffs
L.aurasDesc = "BigWigs puede ayudarte a ver cuando un jefe te aplica perjuicios mostrándotelos como iconos.\n|cFF33FF99Esto te puede ayudar a mostrar por separado los perjuicios más importantes de los comunes.|r\n\n"
--L.onlyActiveDuringBosses = "Only active during bosses"
--L.onlyActiveDuringBossesDesc = "Enabling this option means you will only ever see debuffs during a boss encounter, and not during trash fights."
--L.onlyActiveInRaids = "Only active in raids"
--L.onlyActiveInRaidsDesc = "Enabling this option means you will only ever see debuffs in raids, and not in dungeons or other zones."

L.createTestAura = "Crear aura de prueba"
L.showDispelType = "Mostrar indicador de tipo de disipación"
L.showDispelTypeDesc = "Mostrar icono si el aura es disipable."
L.dispelType = "Indicador del tipo de disipación."
L.iconSize = "Tamaño del icono"
L.iconSpacing = "Espaciado de iconos"
L.showCooldown = "Mostrar espiral de tiempo de reutilización"
L.showCooldownText = "Mostrar texto de reutilización"
L.cooldownDecimalsThreshold = "Umbral decimal"
L.cooldownDecimalsThresholdDesc = "A partir de qué umbral, expresado en segundos, deben mostrarse los decimales."
L.cooldownTextScale = "Escala del texto de reutilización"
L.growthDirection = "Dirección de crecimiento de iconos"
L.aurasOnYou = "Auras sobre ti"
L.aurasOnYouDesc = "Personaliza los iconos para las auras que se te aplican.\n\n"
L.aurasOnAnother = "Auras sobre otro"
L.aurasOnAnotherDesc = "Elige un jugador específico y luego personaliza los iconos para las auras que se le aplican.\n\n"
L.chooseAPlayer = "Elige un jugador"
L.theOtherTank = "Encontrar automáticamente un tanque"
L.theOtherTankDesc = "Muestra los perjuicios del jefe en el primer tanque del grupo que no seas tú. (Actual: %s)"
L.onlyWhenYouAreTank = "Mostrar solo cuando tú también eres tanque"
L.playerInYourGroup = "Un jugador de tu grupo"
L.tankIndicator = "Indicador del tanque"
L.maxIcons = "Máximo de iconos"
L.maxIconsDesc = "La cantidad máxima de iconos que se mostrarán."
L.aurasHelpTip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBigWigs: Ahora puedes ver tus perjucios del jefe como iconos o los perjuicios de otro jugador. (p. ej. un tanque)."

L.aurasTestAnchorText = "Jugador\nAuras"
L.aurasTestTankAnchorText = "Tanque\nAuras"

L.auraSounds = "Sonidos de auras"
L.addAuraSpell = "Añadir hechizo"
L.addAuraSpellDesc = "Puedes añadir hechizos por su nombre, pero siempre es mejor usar el ID del hechizo."
L.invalidSpell = "Hechizo no válido"
L.bossDebuffsOnYou = "Perjuicios de jefe en ti"
L.bossDebuffsOnTank = "Perjuicios del jefe en el tanque"
L.showCountText = "Mostrar acumulaciones"
L.cooldownText = "Duración de enfriamiento"
L.countText = "Usos"
--L.target = "Target"
L.myself = "A mí mismo"
L.trigger = "Activar"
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
L.autoReplyDesc = "Responde automáticamente a los susurros cuando participes en un encuentro con un jefe."
L.responseType = "Tipo de respuesta"
L.autoReplyFinalReply = "También susurra cuando acabas el combate"
L.guildAndFriends = "Hermandad y amigos"
L.everyoneElse = "Todos los demás"

L.autoReplyBasic = "Estoy ocupado luchando contra un jefe."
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
L.bigWigsBarStyleName_Default = "Por defecto"
L.bigWigsBarStyleName_Blizzard = "Blizzard"
L.testBarsBtn = "Crear Barra de prueba"
L.testBarsBtn_desc = "Crea barras para que las pruebes con los ajustes actuales"

L.toggleAnchorsBtnShow = "Mostrar anclajes móviles"
L.toggleAnchorsBtnHide = "Ocultar anclajes móviles"
L.toggleAnchorsBtnHide_desc = "Oculta todos los anclajes móviles, bloqueando todo en su lugar."
L.toggleBarsAnchorsBtnShow_desc = "Muestra todos los anclajes móviles, permitiendo mover las barras."

L.emphasizeAt = "Enfatizar en... (segundos)"
L.growingUpwards = "Crecer ascendente"
L.growingUpwardsDesc = "Cambia el crecimiento hacia arriba o hacia abajo desde el punto de anclaje."
L.texture = "Textura"
L.emphasize = L.EMPHASIZE

L.enable = "Activar"
L.move = "Mover"
--L.moveDesc = "Moves bars that are close to expiring to the expiring bars anchor. If this option is off, expiring bars will simply change size and color."
--L.moveAt = "Move at... (seconds)"
--L.normalBars = "Normal Bars"
--L.expiringBars = "Expiring Bars"
--L.expiringBarsDesc = "When a normal bar is close to expiring, it automatically becomes an expiring bar. Expiring bars can move to a separate anchor and change size and color to draw your attention."
L.align = "Alineación"
L.alignText = "Alinear texto"
L.alignTime = "Alinear tiempo"
L.time = "Tiempo"
L.timeDesc = "Muestra u oculta el tiempo restante en las barras."
L.textDesc = "Muestra u oculta el texto que aparece en las barras."
L.icon = "Icono"
L.iconDesc = "Muestra u oculta los iconos de las barras."
L.iconPosition = "Posición del icono"
L.iconPositionDesc = "Elige en qué parte de la barra debe colocarse el icono."
L.iconTooltip = "Información sobre el icono"
L.iconTooltipDesc = "Muestra un tooltip al pasar el cursor sobre el icono con información sobre la habilidad del jefe."
--L.detachedIcon = "Detached Icon"
--L.iconOffset = "Icon Offset"
--L.iconWidthOffset = "Icon Width Offset"
--L.barHeightOffset = "Bar Height Offset"
L.font = "Fuente"
L.restart = "Reiniciar"
--L.restartDesc = "Restarts expiring bars so they start from a full bar again."
L.fill = "Llenar"
L.fillDesc = "Llena las barras en lugar de vaciarlas."
L.spacing = "Espaciado"
L.spacingDesc = "Cambia el espacio entre cada barra."
L.visibleBarLimit = "Límite de barras visibles"
L.visibleBarLimitDesc = "Establece la cantidad máxima de barras visibles al mismo tiempo."
--L.backgroundEmptyOnly = "Empty Area Only"
--L.backgroundEmptyOnlyDesc = "Only show the background in the empty part of the bar, preventing it from showing through a transparent bar color."

L.localTimer = "Local"
L.timerFinished = "%s: Contador [%s] terminado."
L.customBarStarted = "Barra personalizada '%s' iniciada por el jugador %s (%s)."
L.sendCustomBar = "Enviando barra personalizada '%s' a usuarios de BigWigs y DBM."

L.requiresLeadOrAssist = "Esta función requiere ser líder de banda o asistente de banda."
L.encounterRestricted = "Esta función no se puede usar durante un encuentro."
L.wrongCustomBarFormat = "Formato incorrecto. Un ejemplo sería: /raidbar 20 texto"
L.wrongTime = "Tiempo especificado no válido. <time> puede ser un número en segundos, una combinación M:S o Mm. Por ejemplo 5, 1:20 o 2m."

L.wrongBreakFormat = "Debe estar entre 1 y 60 minutos. Un ejemplo correcto es: /break 5"
L.sendBreak = "Enviando un temporizador de descanso a los usuarios de BigWigs y DBM."
L.breakStarted = "Tiempo de descanso iniciado por %s (%s)."
L.breakStopped = "Descanso cancelado por %s."
L.breakBar = "Tiempo de descanso"
L.breakMinutes = "¡El descanso termina en %d |4minuto:minutos;!"
L.breakSeconds = "¡El descanso termina en %d |4segundo:segundos;!"
L.breakFinished = "¡El descanso ha terminado!"

L.indicatorTitle = "Indicadores de hechizos"
L.indicatorType_Deadly = "Letalidad"
L.indicatorType_Bleed = "Sangrar"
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
L.bossBlockDesc = "Configura varias cosas que puedes bloquear durante un encuentro.\n\n"
L.bossBlockAudioDesc = "Configura qué audio silenciar durante un encuentro con un jefe.\n\nCualquier opción que esté en |cff808080gris|r ha sido desactivada en las opciones de sonido de WoW.\n\n"
L.movieBlocked = "Ya has visto esta cinemática antes, omitiéndola."
L.blockEmotes = "Bloquear emociones del centro de la pantalla"
L.blockEmotesDesc = "Algunos jefes muestran emotes para ciertas habilidades, estos mensajes son demasiado largos y descriptivos. Intentamos acortarlos, y ajustarlos para que no interfieran con el juego, y que no te digan específicamente qué tienes que hacer.\n\nTen en cuenta: los emotes de Jefe seguirán siendo visibles en el chat si deseas leerlos."
L.blockMovies = "Bloquear cinemáticas repetidas"
L.blockMoviesDesc = "Las cinemáticas de encuentros con jefes solo se reproducirán una vez (para que puedas ver cada una de ellas) y luego se bloquearán."
L.blockFollowerMission = "Bloquear las ventanas emergentes de las misiones de los seguidores"
L.blockFollowerMissionDesc = "Las ventanas emergentes de las misiones de los seguidores se muestran para algunas cosas, pero principalmente cuando se completa una misión de los seguidores.\n\nEstas ventanas emergentes pueden tapar partes críticas de la interfaz durante un combate contra un jefe, así que recomendamos bloquearlas."
L.blockGuildChallenge = "Bloquear ventanas emergentes de retos de hermandad"
L.blockGuildChallengeDesc = "Los retos de hermandad muestran ventanas emergentes, principalmente cuando un grupo de tu hermandad completa una mazmorra heroica o de desafío.\n\nEstas ventanas pueden cubrir partes críticas de tu interfaz durante un encuentro, así que recomendamos bloquearlas."
L.blockSpellErrors = "Bloquear mensajes de hechizos fallidos"
L.blockSpellErrorsDesc = "Mensajes como \"Ese hechizo no está listo todavía\" que normalmente se muestran arriba de la pantalla serán bloqueados."
L.blockZoneChanges = "Bloquear mensajes de cambio de zona"
L.blockZoneChangesDesc = "Los mensajes que se muestran en la parte del medio superior de la pantalla cuando cambias de zona como '|cFF33FF99Ventormenta|r' u '|cFF33FF99Orgrimmar|r' serán bloqueados."
L.audio = "Audio"
L.music = "Música"
L.ambience = "Sonido ambiental"
L.sfx = "Efectos de sonido"
L.errorSpeech = "Sonidos de error"
L.disableMusic = "Silenciar música (recomendado)"
L.disableAmbience = "Silenciar sonidos ambientales (recomendado)"
L.disableSfx = "Silenciar efectos de sonido (no recomendado)"
L.disableErrorSpeech = "Silenciar sonidos de error (recomendado)"
L.disableAudioDesc = "La opción de '%s' en las opciones de sonido de WoW se desactivará, luego se volverá a activar cuando el encuentro con el jefe finalice. Esto puede ayudarte a concentrarte en los sonidos de avisos de BigWigs."
L.blockTooltipQuests = "Bloquear los objetivos de misión del tooltip"
L.blockTooltipQuestsDesc = "Cuando necesites matar a un jefe para una misión, normalmente se mostrará como '0/1 completado' en la descripción emergente cuando sitúes el ratón sobre el jefe. Esto se ocultará durante el combate con el jefe para evitar que haya demasiada información en el tooltip."
L.blockObjectiveTracker = "Ocultar seguimiento de misión"
L.blockObjectiveTrackerDesc = "El seguimiento de misiones se ocultará durante el encuentro con un jefe para no ocupar espacio en la pantalla.\n\nEsto NO ocurrirá si estás en un mítica+ o si estás siguiendo un logro."

L.blockTalkingHead = "Ocultar la ventana de diálogo de 'cabeza parlante' del PNJ"
L.blockTalkingHeadDesc = "La 'cabeza parlante' es un cuadro de diálogo emergente que tiene una cabeza de PNJ y un texto de chat de PNJ en la parte inferior central de la pantalla que |cffff4411a veces|r se muestra cuando un PNJ está hablando.\n\nPuedes elegir los diferentes tipos de instancias en las que se debe bloquear su visualización.\n\n|cFF33FF99Ten en cuenta:|r\n 1) Esta función permitirá que la voz del PNJ continúe reproduciéndose para que puedas seguir escuchándola.\n 2) Por seguridad, solo se bloquearán las cabezas parlantes especificadas. Cualquier cosa especial o única, como una misión única, no se bloqueará."
L.blockTalkingHeadDungeons = "Mazmorras normales y heroicas"
L.blockTalkingHeadMythics = "Mazmorras míticas y míticas+."
L.blockTalkingHeadRaids = "Bandas"
L.blockTalkingHeadTimewalking = "Paseo en el tiempo (mazmorras y bandas)"
L.blockTalkingHeadScenarios = "Escenarios"
L.blockTalkingHeadDelves = "Profundidades"

L.redirectPopups = "Redirigir las ventanas emergentes a mensajes de BigWigs"
L.redirectPopupsDesc = "Las ventanas emergentes en el centro de tu pantalla, como el cartel '|cFF33FF99ranura de la bóveda desbloqueada|r' se mostrarán en su lugar como mensajes de BigWigs. Estas ventanas pueden ser bastante grandes, durar mucho tiempo y bloquear tu capacidad de hacer clic a través de ellos."
L.redirectPopupsColor = "Color del mensaje redirigido"
L.blockDungeonPopups = "Bloquear las ventanas emergentes de mazmorras"
L.blockDungeonPopupsDesc = "Los carteles emergentes que aparecen cuando entras a una mazmorras pueden contener texto que es muy largo. Activar esta opción los bloqueara directamente."
L.itemLevel = "Nivel de objeto %d"
L.newRespawnPoint = "Nueva ubicación de reaparición"
L.playerLevel = "Nivel %d"

L.userNotifySfx = "Los efectos de sonido fueron desactivados por el Bloque de jefe, forzándolos a volver a activarse."
L.userNotifyMusic = "La música fue desactivada por el Bloque de jefe, forzándola a volver a activarse."
L.userNotifyAmbience = "Los efectos de ambiente fueron desactivados por el Bloque de jefe, forzándolos a volver a activarse."
L.userNotifyErrorSpeech = "El sonido de error fue desactivado por el Bloque de jefe, forzándolo a volver a activarse."

L.subzone_grand_bazaar = "Gran Bazar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "Puerto de Zandalar" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "Transepto oriental" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "Colores"

L.text = "Texto"
L.textShadow = "Sombra de texto"
L.expiring_normal = "Normal"
--L.expiring = "Expiring"
L.emphasized = "Enfatizado"

L.resetColorsDesc = "Reinicia los colores por defecto"
L.resetAllColorsDesc = "Si has personalizado los colores de cualquier encuentro, este botón los reiniciará TODOS para que se utilicen los colores aquí definidos."

L.red = "Rojo"
L.redDesc = "Avisos generales para encuentros."
L.blue = "Azul"
L.blueDesc = "Avisos para cosas que te afectan directamente, como un debuff que se te aplica."
L.orange = "Naranja"
L.yellow = "Amarillo"
L.green = "Verde"
L.greenDesc = "Avisos para cosas buenas que ocurren, como que se te quite un debuff."
L.cyan = "Cian"
L.cyanDesc = "Avisos de cambios de estado de los encuentros, como avanzar a la siguiente fase."
L.purple = "Morado"
L.purpleDesc = "Avisos para habilidades específicas de los tanques, como acumulaciones de un debuff en un tanque."

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "Texto de cuenta atrás"
L.textCountdownDesc = "Muestra un contador visual durante una cuenta atrás"
L.countdownColor = "Color de cuenta atrás"
L.countdownVoice = "Voz de cuenta atrás"
L.countdownTest = "Probar cuenta atrás"
L.countdownAt = "Cuenta atrás en... (segundos)"
L.countdownAt_desc = "Elige cuánto tiempo debe quedar para que empiece la cuenta atrás de una habilidad de jefe (en segundos)."
L.countdown = "Cuenta atrás"
L.countdownDesc = "La función de cuenta atrás incluye una cuenta atrás hablada y una cuenta atrás de texto visual. Rara vez está activada por defecto, pero puedes activarla para cualquier habilidad de jefe en la configuración específica del encuentro con el jefe."
L.countdownAudioHeader = "Cuenta atrás de audio hablada"
L.countdownTextHeader = "Cuenta atrás visual de texto"
L.resetCountdownDesc = "Restablece todos los ajustes de cuenta atrás anteriores a sus valores predeterminados."
L.resetAllCountdownDesc = "Si has seleccionado voces de cuenta atrás personalizadas para cualquier configuración de encuentro con jefe, este botón las restablecerá TODAS, así como restablecerá todas las configuraciones de cuenta atrás anteriores a sus valores predeterminados."

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "Mensajes"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "Envía la salida de este addon a través de la pantalla de mensajes de BigWigs. Esta pantalla soporta iconos, colores y puede mostrar hasta 4 mensajes en la pantalla a la vez. Los mensajes recién insertados crecerán en tamaño y se reducirán de nuevo rápidamente para notificar al usuario."
L.emphasizedSinkDescription = "Envía la salida de este addon a través de la pantalla de mensajes enfatizados de BigWigs. Esta pantalla admite texto y colores, y solo puede mostrar un mensaje a la vez."
L.toggleMessagesAnchorsBtnShow_desc = "Muestra todos los anclajes móviles, permitiendo mover los mensajes."

L.testMessagesBtn = "Crear Mensaje de Prueba"
L.testMessagesBtn_desc = "Crea un mensaje para que pruebes tus configuraciones de visualización actuales."

L.bwEmphasized = "BigWigs enfatizado"
L.messages = "Mensajes"
L.emphasizedMessages = "Mensajes enfatizados"
L.emphasizedDesc = "El objetivo de un mensaje enfatizado es llamar tu atención por ser un mensaje grande en medio de la pantalla. Rara vez está activado por defecto, pero puedes activarlo para cualquier habilidad de jefe en la configuración específica del encuentro con el jefe."
L.uppercase = "MAYÚSCULAS"
L.uppercaseDesc = "Todos los mensajes enfatizados se convertirán a MAYÚSCULAS."

L.useIcons = "Usar iconos"
L.useIconsDesc = "Muestra iconos junto a los mensajes."
L.classColors = "Colores de clase"
L.classColorsDesc = "Los mensajes a veces contienen nombres de jugadores. Si activas esta opción, esos nombres se colorearán con los colores de la clase."
L.chatFrameMessages = "Mensajes al chat"
L.chatFrameMessagesDesc = "Envía todos los mensajes de BigWigs al cuadro de chat predeterminado, además de a la pantalla configurada."
L.chatFrameChoice = "Elegir una pestaña del chat"
L.chatFrame = "Pestaña del chat %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "Tamaño de la fuente"
L.none = "Ninguno"
L.thin = "Fino"
L.thick = "Grueso"
L.outline = "Contorno"
L.monochrome = "Monocromo"
L.monochromeDesc = "Activa la opción monocromo, eliminando el suavizado de los bordes de la fuente."
L.fontColor = "Color de la fuente"
L.slugRendering = "Renderizado de slug"
L.slugRenderingDesc = "Las fuentes se renderizan usando la biblioteca slug. Esto a veces puede hacer que las fuentes se vean más nítidas en tamaños grandes, pero puede cambiar el tamaño del contorno. |cFF33FF99Consulta sluglibrary.com para más información.|r"

L.displayTime = "Mostrar tiempo"
L.displayTimeDesc = "Cuánto tiempo mostrar un mensaje, en segundos"
L.fadeTime = "Tiempo de desaparición"
L.fadeTimeDesc = "Cuánto tiempo tardará en desaparecer un mensaje, en segundos"

L.messagesOptInHeaderOff = "Modo de elección de los mensajes de los jefes: Habilitar esta opción desactivará los mensajes de TODOS tus módulos de los jefes.\n\nTendrás que ir uno a uno y activar los mensajes que quieras manualmente.\n\n"
L.messagesOptInHeaderOn = "La elección del modo de los mensajes de los jefes está |cFF33FF99ACTIVADO|r. Para ver los mensajes de los jefes, ve a las opciones de una habilidad específica de un jefe y activa la opción de '|cFF33FF99Mensajes|r'.\n\n"
L.messagesOptInTitle = "Modo de elección de los mensajes de los jefes"
L.messagesOptInWarning = "|cffff4411¡ATENCIÓN!|r\n\nActivar este modo desactivará los mensajes de TODOS tus módulos de los jefes. Tendrás que ir uno a uno y activar los mensajes que quieras manualmente.\n\nTu interfaz se reiniciará, ¿seguro que quieres?"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "Placas de nombre"
L.testNameplateIconBtn = "Mostrar Icono de Prueba"
L.testNameplateIconBtn_desc = "Crea un icono para que pruebes tus configuraciones de visualización actuales en la placa de nombre seleccionada."
L.testNameplateTextBtn = "Mostrar Texto de Prueba"
L.testNameplateTextBtn_desc = "Crea un texto para que pruebes tus configuraciones de texto actuales en la placa de nombre seleccionada."
L.stopTestNameplateBtn = "Detener Pruebas"
L.stopTestNameplateBtn_desc = "Detiene las pruebas de iconos y textos en tus placas de nombre."
L.noNameplateTestTarget = "Necesitas tener un objetivo hostil atacable seleccionado para probar la funcionalidad de las placas de nombre."
L.anchoring = "Anclaje"
L.growStartPosition = "Posición Inicial de Crecimiento"
L.growStartPositionDesc = "La posición inicial para el primer icono."
L.growDirection = "Dirección de Crecimiento"
L.growDirectionDesc = "La dirección en la que los iconos crecerán desde la posición inicial."
L.iconSpacingDesc = "Cambia el espacio entre cada icono."
L.nameplateIconSettings = "Configuraciones de Iconos"
L.keepAspectRatio = "Mantener Relación de Aspecto"
L.keepAspectRatioDesc = "Mantiene la relación de aspecto del icono 1:1 en lugar de estirarlo para que se ajuste al tamaño del marco."
L.iconColor = "Color del Icono"
L.iconColorDesc = "Cambia el color de la textura del icono."
L.desaturate = "Desaturar"
L.desaturateDesc = "Desatura la textura del icono."
L.zoom = "Zoom"
L.zoomDesc = "Hace zoom en la textura del icono."
L.showBorder = "Mostrar Borde"
L.showBorderDesc = "Mostrar un borde alrededor del icono."
L.border = "Borde"
L.borderColor = "Color del Borde"
L.borderSize = "Tamaño del Borde"
L.borderOffset = "Desplazamiento del borde"
L.borderName = "Nombre del borde"
L.borderDispelColor = "Borde con el color del tipo de disipación"
L.showNumbers = "Mostrar números"
L.showNumbersDesc = "Muestra números en el icono."
L.cooldown = "Tiempo de Reutilización"
L.cooldownEmphasizeHeader = "Por defecto, el énfasis está deshabilitado (0 segundos). Ponerlo a 1 segundo o más activará el énfasis. Esto te permitirá escoger una fuente de color y tamaño diferentes para esos números."
L.showCooldownSwipe = "Mostrar Barrido"
L.showCooldownSwipeDesc = "Muestra un barrido en el icono cuando el tiempo de reutilización está activo."
L.showCooldownEdge = "Mostrar Borde"
L.showCooldownEdgeDesc = "Muestra un borde en el tiempo de reutilización cuando está activo."
L.inverse = "Invertir"
L.inverseSwipeDesc = "Invierte las animaciones de tiempo de reutilización."
L.glow = "Brillo"
L.enableExpireGlow = "Habilitar brillo al expirar"
L.enableExpireGlowDesc = "Muestra un brillo alrededor del icono cuando el tiempo de reutilización ha expirado."
L.glowColor = "Color del brillo"
L.glowType = "Tipo de brillo"
L.glowTypeDesc = "Cambiar el tipo de brillo que se muestra alrededor del icono."
L.nameplateTextSettings = "Configuraciones de texto"
L.fixate_test = "Prueba de fijación" -- Text that displays to test on the frame
L.glowAt = "Comenzar brillo (segundos)"
L.glowAt_desc = "Elige cuántos segundos deben quedar en el tiempo de reutilización para que comience el brillo."
L.offsetX = "Desplazamiento X"
L.offsetY = "Desplazamiento Y"
L.headerIconSizeTarget = "Tamaño del icono de tu objetivo actual"
L.headerIconSizeOthers = "Tamaño del icono en otros objetivos"
L.headerIconPositionTarget = "Posición del icono de tu objetivo actual"
L.headerIconPositionOthers = "Posición del icono en otros objetivos"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "Brillo de Píxel"
L.autocastGlow = "Brillo de Autolanzamiento"
L.buttonGlow = "Brillo de Botón"
L.procGlow = "Brillo de activación"
L.speed = "Velocidad"
L.animation_speed_desc = "La velocidad a la que se reproduce la animación de brillo."
L.lines = "Líneas"
L.lines_glow_desc = "El número de líneas en la animación de brillo."
L.intensity = "Intensidad"
L.intensity_glow_desc = "La intensidad del efecto de brillo, a mayor intensidad, más chispas."
L.length = "Longitud"
L.length_glow_desc = "La longitud de las líneas en la animación de brillo."
L.thickness = "Grosor"
L.thickness_glow_desc = "El grosor de las líneas en la animación de brillo."
L.scale = "Escala"
L.scale_glow_desc = "La escala de las chispas en la animación."
L.startAnimation = "Iniciar Animación"
L.startAnimation_glow_desc = "Este brillo que tiene una animación inicial, esto habilitará/deshabilitará esa animación."

L.nameplateOptInHeaderOff = "\n\n\n\nModo de elección de placas de nombre para jefes: Habilitar esta opción desactivará los mensajes de TODOS tus módulos de los jefes.\n\nTendrás que ir uno a uno y activar los mensajes que quieras manualmente.\n\n"
L.nameplateOptInHeaderOn = "\n\n\n\nEl modo de elección de placas de nombre para jefes está |cFF33FF99ACTIVADO|r. Para ver los mensajes de los jefes, ve a las opciones de una habilidad específica de un jefe y activa la opción de '|cFF33FF99Placas de nombre|r'.\n\n"
L.nameplateOptInTitle = "Modo de elección de placas de nombre para jefes"
L.nameplateOptInWarning = "|cffff4411¡ATENCIÓN!|r\n\nActivar este modo desactivará las placas de nombre de TODOS tus módulos de los jefes. Tendrás que ir uno a uno y activar las placas de nombre que quieras manualmente.\n\nTu interfaz se reiniciará, ¿seguro que quieres?"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "Indicador de rango personalizado"
L.proximityTitle = "%d m / %d |4jugador:jugadores;" -- yd = yards (short)
L.proximity_name = "Proximidad"
L.soundDelay = "Retardo de sonido"
L.soundDelayDesc = "Especifica el tiempo que BigWigs debería esperar entre cada repetición de sonido cuando alguien está demasiado cerca de ti."

L.close = "Cerrar"
L.closeProximityDesc = "Cierra la ventana de proximidad.\n\nPara desactivarla completamente para un encuentro, tienes que ir a las opciones para ese encuentro y desactivar la opción de 'Proximidad'."
L.lock = "Bloquear"
L.lockDesc = "Bloquea la ventana en el lugar, previniendo que se mueva y redimensione."
L.title = "Título"
L.titleDesc = "Muestra/oculta el título."
L.background = "Fondo"
L.backgroundDesc = "Muestra/oculta el fondo."
L.toggleSound = "Activar sonido"
L.toggleSoundDesc = "Indica cuando la ventana de proximidad debería emitir un pitido si estás cerca de otro jugador."
L.soundButton = "Botón de sonido"
L.soundButtonDesc = "Muestra/oculta el botón de sonido."
L.closeButton = "Botón de cerrar"
L.closeButtonDesc = "Muestra/oculta el botón de cerrar."
L.showHide = "Mostrar/ocultar"
L.abilityName = "Nombre de habilidad"
L.abilityNameDesc = "Muestra/oculta el nombre de la habilidad encima de la ventana"
L.tooltip = "Ventana emergente"
L.tooltipDesc = "Muestra/oculta la descripción del hechizo si la ventana de proximidad está ligada a una habilidad del jefe."

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "Tipo de cuenta atrás"
L.combatLog = "Registro automático de combates"
L.combatLogDesc = "Inicia automáticamente el registro del combate cuando se inicia un temporizador de pull y finalizarlo cuando termina el encuentro."

L.pull = "Pull"
L.engageSoundTitle = "Reproduce un sonido cuando comienza un encuentro"
L.pullStartedSoundTitle = "Reproduce un sonido cuando se inicia el temporizador de pull"
L.pullStartedMessageTitle = "Muestra un mensaje al empezar el temporizador de pull"
L.pullFinishedSoundTitle = "Reproduce un sonido cuando finalice el temporizador de pull"
L.pullStartedBy = "Temporizador de pull iniciado por %s."
L.pullStopped = "Pull cancelado por %s."
L.pullStoppedCombat = "Temporizador de pull cancelado porque entraste en combate."
L.pullIn = "Pull en %d seg"
L.sendPull = "Enviando un temporizador de pull a tu grupo."
L.wrongPullFormat = "Temporizador de pull inválido o formato inválido. Un ejemplo correcto es: /pull 5"
L.countdownBegins = "Comienzo de la cuenta atrás"
L.countdownBegins_desc = "Elige cuánto tiempo debe quedar en el temporizador de pull (en segundos) para que comience la cuenta atrás."
L.pullExplainer = "\n|cFF33FF99/pull|r empezará una cuenta atrás normal.\n|cFF33FF99/pull 7|r empezará una cuenta atrás de 7 segundos, puedes utilizar cualquier número.\nO bien puedes asignar un atajo debajo.\n\n"
L.pullKeybindingDesc = "Elige un atajo para empezar una cuenta atrás."

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "Iconos"
L.raidIconsDescription = "Algunos encuentros pueden incluir elementos como habilidades de tipo bomba dirigidas a un jugador específico, un jugador perseguido, o un jugador específico puede ser de interés de otras maneras. Aquí puedes personalizar qué iconos de banda deben usarse para marcar a estos jugadores.\n\nSi un encuentro solo tiene una habilidad que merece la pena marcar, solo se utilizará el primer icono. Nunca se usará un icono para dos habilidades diferentes en el mismo encuentro, y cualquier habilidad dada siempre usará el mismo icono la próxima vez.\n\n|cffff4411Ten en cuenta que si un jugador ha sido marcado manualmente, BigWigs nunca cambiará su icono.|r"
L.primary = "Principal"
L.primaryDesc = "El primer icono de objetivo de banda que se debe utilizar en un encuentro."
L.secondary = "Secundario"
L.secondaryDesc = "El segundo icono de objetivo de banda que se debe utilizar en un encuentro."

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "Sonidos"
L.soundsDesc = "BigWigs utiliza el canal de sonido 'General' para reproducir todos sus sonidos. Si consideras que los sonidos son demasiado silenciosos o demasiado altos, abre la configuración de sonido de WoW y ajusta el deslizador de 'Volumen general' a un nivel que te guste.\n\nAbajo puedes configurar globalmente los diferentes sonidos que se reproducen para acciones específicas, o ponerlos en 'None' para desactivarlos. Si solo quieres cambiar un sonido para una habilidad específica de un jefe, puedes hacerlo en los ajustes del encuentro con el jefe.\n\n"
L.oldSounds = "Sonidos antiguos"

L.Alarm = "Alarma"
L.Info = "Informativo"
L.Alert = "Alerta"
L.Long = "Largo"
L.Warning = "Advertencia"
L.onyou = "Un hechizo, beneficio o debuff te afecta"
L.underyou = "Necesitas salir de un hechizo que hay debajo de ti"
L.privateaura = "Siempre que tengas una 'Aura Privada'"

L.customSoundDesc = "Reproduce el sonido personalizado seleccionado en lugar del proporcionado por el módulo."
L.resetSoundDesc = "Restablece los sonidos anteriores a sus valores predeterminados."
L.resetAllCustomSound = "Si has personalizado sonidos para algún encuentro con jefes, este botón los reiniciará TODOS para que se utilicen los sonidos definidos aquí."
L.soundResetPrint = "El módulo '|cFF436EEE%s|r' usa un sonido personalizado llamado '|cFF436EEE%s|r' que ya no existe. Restableciendo al valor predeterminado."

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "Estadísticas de jefe"
L.bossStatsDescription = "Registro de varias estadísticas relacionadas con los jefes como la cantidad de veces que has salido victorioso, la cantidad de veces que has sido derrotado, la fecha de la primera victoria y la victoria más rápida. Estas estadísticas se pueden ver en la ventana de configuración de cada jefe, pero permanecerán ocultas en los jefes que no tengan todavía registro de estadísticas."
L.createTimeBar = "Mostrar barra de 'Mejor tiempo'"
L.bestTimeBar = "Mejor tiempo"
L.healthPrint = "Salud: %s."
L.healthFormat = "%s (%.1f%%)"
L.chatMessages = "Mensajes de chat"
L.newFastestVictoryOption = "Nueva victoria más rápida"
L.victoryOption = "Fuiste vencedor"
L.defeatOption = "Fuiste derrotado"
L.bossHealthOption = "Salud del jefe"
L.bossVictoryPrint = "Has vencido a '%s' después de %s." -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "Fuiste derrotado por '%s' después de %s." -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "Nuevo registro victoria más rápida: (-%s)" -- New fastest victory: (-COMBAT_DURATION)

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
L.victoryHeader = "Configura las acciones que se deberían realizar después de derrotar un jefe."
L.victorySound = "Reproduce un sonido de victoria"
L.victoryMessages = "Mostrar mensajes de jefe derrotado"
L.victoryMessageBigWigs = "Muestra el mensaje de BigWigs"
L.victoryMessageBigWigsDesc = "El mensaje de BigWigs es un simple mensaje de \"el jefe ha sido derrotado\"."
L.victoryMessageBlizzard = "Muestra el mensaje de Blizzard"
L.victoryMessageBlizzardDesc = "El mensaje de Blizzard es una animación muy grande de \"el jefe ha sido derrotado\" en medio de la pantalla."
L.defeated = "%s ha sido derrotado"

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "Derrota"
L.wipeSoundTitle = "Reproduce un sonido cuando eres derrotado"
L.respawn = "Reaparición"
L.showRespawnBar = "Muestra la barra de reaparición"
L.showRespawnBarDesc = "Muestra una barra después de que eres derrotado por un jefe mostrando el tiempo hasta que el jefe reaparezca."
