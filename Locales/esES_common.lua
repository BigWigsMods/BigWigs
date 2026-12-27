local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs: Common", "esES")
if not L then return end

-- Prototype.lua common words
L.you = "%s en TI"
L.you_icon = "%s en |T13700%d:0|tTI"
L.underyou = "%s debajo de TI"
L.aboveyou = "%s encima de TI"
L.other = "%s: %s"
L.onboss = "%s en el JEFE"
L.buff_boss = "Beneficio en el JEFE: %s"
L.buff_other = "Beneficio en %s: %s"
L.magic_buff_boss = "Beneficio de magia en el JEFE: %s" -- Magic buff on BOSS: SPELL_NAME
L.magic_buff_other = "Beneficio de magia en %s: %s" -- Magic buff on NPC_NAME: SPELL_NAME
L.on = "%s en %s"
L.stack = "%dx %s en %s" -- "5x SPELL_NAME on PLAYER_OR_NPC" showing how many stacks of a buff/debuff are on a player or NPC
L.stackyou = "%dx %s en TI" -- "5x SPELL_NAME on YOU" showing how many stacks of a buff/debuff are on you
L.stackboss = "%dx %s en el JEFE" -- "5x SPELL_NAME on BOSS" showing how many stacks of a buff/debuff are on the boss
L.stack_gained = "Obtenido %dx" -- "Gained 5x" for situations where we show how many stacks of a buff were gained since last time a message showed
L.cast = "<Lanza %s>"
L.casting = "Lanzando %s"
L.soon = "%s pronto"
L.count = "%s (%d)"
L.count_amount = "%s (%d/%d)"
L.count_icon = "%s (%d|T13700%d:0|t)"
L.count_rticon = "%s (%d{rt%d})"
L.rticon = "%s ({rt%d})"
L.near = "%s cerca de TI"
L.on_group = "%s en el GRUPO" -- spell on group
L.boss = "JEFE"
L.plus = "%s + %s" -- Spell 1 + Spell 2
L.extra = "%s (%s)" -- SPELL_NAME (short spell name or extra information)

L.phase = "Fase %d"
L.stage = "Etapa %d"
L.wave = "Oleada %d" -- e.g. "Wave 1" (Waves of adds)
L.wave_count = "Oleada %d de %d" -- Wave 1 of 3 (Usually waves of adds)
L.normal = "Modo normal"
L.heroic = "Modo heroico"
L.mythic = "Modo mítico"
L.hard = "Modo difícil"
L.active = "Activo" -- When a boss becomes active, after speech finishes
L.ready = "Listo" -- When a player is ready to do something
L.dead = "Muerto" -- When a player is dead
L.general = "General" -- General settings, i.e. things that apply to normal, heroic and mythic mode.
L.health = "Salud" -- The health of an NPC
L.health_percent = "%d%% Salud" -- "10% Health" The health percentage of an NPC
L.energy = "Energía"
L.energy_percent = "%d%% Energía" -- "80% Energy" The energy percentage of an NPC
L.door_open = "Puerta abierta" -- When a door is open, usually after a speech from an NPC
L.gate_open = "Puerta abierta" -- When a gate is open, usually after a speech from an NPC
L.threat = "Amenaza"

L.remaining = "%d restantes" -- 5 remaining
L.duration = "%s durante %s seg" -- Spell for 10 seconds
L.over = "%s terminado" -- Spell Over
L.removed = "%s eliminado" -- Spell Removed
L.removed_from = "%s eliminado de %s" -- Spell removed from Player
L.removed_by = "%s eliminado por %s" -- Spell removed by Player
L.removed_after = "%s eliminado despues de %.1fs" -- "Spell removed after 1.1s" (s = seconds)
L.incoming = "%s inminente" -- Spell Incoming
L.interrupted = "%s interrumpido" -- Spell Interrupted
L.interrupted_by = "%s interrumpido por %s" -- Spell interrupted by Player
L.interruptible = "Interrumpible" -- when a spell is interruptible
L.no = "No %s" -- No Spell
L.intermission = "Interfase"
L.intermission_over = "Interfase terminada"
L.percent = "%d%% - %s" -- 20% - Spell
L.cancelled = "%s cancelado" -- Spell Cancelled
L.you_die = "Morirás" -- You will die
L.you_die_sec = "Morirás en %d seg" -- "You die in 15 sec" (sec = seconds)
-- On some encounters, you know you've already won, but victory is delayed
-- For example: Boss stuns everyone for 10 seconds > yells some things > runs away > victory message
-- We want to create an "RP" timer for people to know when they win
--L.you_win = "You win"
L.next_ability = "Próxima habilidad" -- We don't know what ability will be next, we only know when it will happen (showing a bar)
L.boss_landing = "%s está aterrizando" -- "NPC_NAME is landing" Used when a flying NPC/dragon/boss is landing
L.landing = "Aterrizando" -- Used when a flying NPC/dragon/boss is landing
L.flying_available = "Puedes volar ahora"
L.bosses_too_close = "Los Jefes están demasiado cerca" -- When 2 or more bosses are too close to each other, buffing each other with a shield, extra damage, etc.
L.keep_moving = "Sigue moviéndote" -- An ability that forces you to keep moving or you will take damage
L.stand_still = "No te muevas" -- An ability that forces you to stand still or you will take damage
L.safe_to_stop = "Puedes pararte" -- When an ability that forces you to keep moving fades from you, allowing you to stop moving
L.safe_to_move = "Puedes moverte" -- When an ability to forces you to stand still fades from you, allowing you to move again
L.safe = "Seguro" -- You are safe from a bad ability
L.unsafe = "Peligro" -- You are unsafe (in danger) of a bad ability

-- Add related
L.add_spawned = "Sale esbirro" -- singular
L.adds_spawned = "Salen esbirros" -- plural
L.adds_spawned_count = "%d |4enemigo aparecido:enemigos aparecidos;" -- 1 add spawned / 2 adds spawned
L.add_spawning = "Aparece un esbirro" -- singular
L.adds_spawning = "Aparecen varios esbirros" -- plural
L.add_incoming = "Aparece un esbirro" -- singular
L.adds_incoming = "Aparecen varios esbirros" -- plural
L.spawned = "%s apareció"
L.spawning = "%s apareciendo"
L.next_add = "Siguiente esbirro"
L.add_killed = "Esbirro muerto (%d/%d)"
L.add_remaining = "Esbirro muerto, %d restantes"
L.add = "Esbirro"
L.adds = "Esbirros"
L.big_add = "Esbirro grande" -- singular
L.big_adds = "Esbirros grandes" -- plural
L.small_add = "Esbirro pequeño" -- singular
L.small_adds = "Esbirros pequeños" -- plural
L.eat_adds = "Consumir esbirros" -- When a boss is going to eat/consume any adds remaining to empower/heal itself. Usually this is a timer. You have to kill all adds in X seconds or they will be eaten.

-- Mob related
L.killed = "%s muerto"
L.mob_killed = "%s muerto (%d/%d)"
L.mob_remaining = "%s muerto, %d restantes"

-- NPCs for follower dungeons
L.garrick = "Capitana Garrick" -- AI paladin tank (NPC 209057)
L.garrick_short = "*Garrick"
L.meredy = "Meredy Cazabuena" -- AI mage dps (NPC 209059)
L.meredy_short = "*Meredy"
L.shuja = "Shuja Hacha Macabra" -- AI shaman dps (NPC 214390)
L.shuja_short = "*Shuja"
L.crenna = "Crenna Hija de la Tierra" -- AI druid healer (NPC 209072)
L.crenna_short = "*Crenna"
L.austin = "Austin Huxworth" -- AI hunter dps (NPC 209065)
L.austin_short = "*Austin"
L.breka = "Señora de la guerra Breka Hacha Macabra" -- AI warrior tank (NPC 215517)
L.breka_short = "*Breka"
L.henry = "Henry Garrick" -- AI priest healer (NPC 215011)
L.henry_short = "*Henry"

-- Localizers note:
-- The default mod:Berserk(600) uses spell ID 26662 to get the Berserk name
L.custom_start = "%s iniciado - %s en %d min"
L.custom_start_s = "%s iniciado - %s en %d seg"
L.custom_end = "%s entra en %s"
L.custom_min = "%s en %d min"
L.custom_sec = "%s en %d seg"

L.focus_only = "|cffff0000Alertas sólo para objetivos en Foco.|r "
L.trash = "Bichos"
L.affixes = "Afijos" -- Seasonal affixes for raids and mythic+ dungeons

-- GUI boss dropdown for cast counters
-- Cast counters are the numbers you see next to spell names that keep increasing e.g. "Bad Spell (3)" <-- that number
-- This dropdown option will let you choose when that number should reset back to 1
L.counter_reset_name = "%s contador de lanzamientos" -- SPELL_NAME cast counter
L.counter_reset_desc = "Elige cuándo reiniciar el contador."
L.reset_casts = "Reinicar cada %d lanzamientos" -- Reset every 3 casts
L.reset_stages = "Reset on stage change"
L.reset_casts_and_stages = "Reinicar cuando haya un cambio de fase"
L.reset_never = "No reiniciar nunca"

-- Common raid marking locale
L.marker = "%s marcador"
L.marker_player_desc = "Marca jugadores afectados por %s con %s, requiere ayudante o líder." -- Mark players affected by 'SPELL_NAME' with SKULL_ICON
L.marker_npc_desc = "Marca %s con %s, requiere ayudante o líder." -- Mark NPC_NAME with SKULL_ICON
L.marker_npc_aura_desc = "Marcar NPCs afectados por '%s' con %s, requiere ser ayudante o líder." -- Mark NPCs affected by 'SPELL_NAME' with SKULL_ICON
L.disabled = "Desactivado"
L.none = "Nada"
L.markers = "Marcas" -- Plural of marker

-- Ability where two players have to move close to each other
L.link = "Enlace"
L.link_with = "Enlazado con %s"
L.link_with_icon = "Enlazado con |T13700%d:0|t%s"
L.link_with_rticon = "{rt%d}Enlazado con %s"
L.link_both = "%s + %s están vinculados"
L.link_both_icon = "|T13700%d:0|t%s + |T13700%d:0|t%s están vinculados"
L.link_removed = "Enlace eliminado"
L.link_say_option_name = "Repetir mensajes de 'Vinculado' en el chat"
L.link_say_option_desc = "Repetir mensajes en el chat indicando con quién estás vinculado."

-- Abbreviated numbers
L.amount_one = "%dB" -- Billions 1,000,000,000
L.amount_two = "%dM" -- Millions 1,000,000
L.amount_three = "%dK" -- Thousands 1,000
L.seconds = "%.1fs" -- 1.1 seconds

-- Directions
L.top = "Superior"
L.top_right = "Superior Derecha"
L.top_left = "Superior Izquierda"
L.up = "Arriba"
L.middle = "Centro"
L.down = "Abajo"
L.bottom = "Inferior"
L.bottom_right = "Inferior Derecha"
L.bottom_left = "Inferior Izquierda"
L.left = "Izquierda"
L.right = "Derecha"
L.north = "Norte"
L.north_east = "Noreste"
L.east = "Este"
L.south_east = "Sureste"
L.south = "Sur"
L.south_west = "Suroeste"
L.west = "Oeste"
L.north_west = "Noroeste"

-- Sizes
L.small = "Pequeño"
L.medium = "Mediano"
L.large = "Grande"

-- Schools
L.fire = "Fuego"
L.frost = "Escarcha"
L.shadow = "Sombras"
L.nature = "Naturaleza"
L.arcane = "Arcano"

-- Autotalk
L.autotalk = "Interacción automática con NPC"
L.autotalk_boss_desc = "Seleccionar automáticamente las opciones de diálogo del NPC que hacen que comience el encuentro con el jefe."
L.autotalk_generic_desc = "Seleccionar automáticamente las opciones de diálogo del NPC que te permiten avanzar a la siguiente etapa de la mazmorra."
L.autotalk_notice = "Interactuando automáticamente con el NPC %s."

-- Auto Player Choice
L.autoPlayerChoice = "Selección automática del jugador"
L.autoPlayerChoice_delve_power_desc = "Seleccionar automáticamente potenciadores del jugador cuando caigan como botín en las criaturas de las Profundidades."
L.autoPlayerChoice_notice = "Selección automática: %s"

-- GUI notes
L.intermissionOnly = "Solo Intermedio" -- A note to explain that a specific ability only happens during the intermission stage of a boss fight
L.stage1Only = "Solo Etapa 1" -- A note to explain that a specific ability only happens during stage 1 of a boss fight
L.stage2Only = "Solo Etapa 2"
L.stage3Only = "Solo Etapa 3"

-- GUI notes for renames
L.generalNote = "Este es el texto que se usará de forma general"
L.timerNote = "Este texto se usará para los temporizadores"
L.castTimerNote = "Este texto solo se usará para temporizadores de lanzamiento"
L.messageCastOverNote = "Este texto se utilizará para mostrar un mensaje cuando termine el lanzamiento"
L.messageCastStartNote = "Este texto se utilizará para mostrar un mensaje cuando comience el lanzamiento"
L.messageBeforeCastStartNote = "Este texto se utilizará para mostrar un mensaje antes de que empiece el lanzamiento"
L.messageDuringCastNote = "Este texto se utilizará para mostrar un mensaje durante el lanzamiento"
L.messageNote = "Este texto se usará para los mensajes"
L.messageOnYouNote = "El mensaje que se muestra cuando esta facultad te afecta"
L.messageOnOtherNote = "El mensaje que se muestra cuando esta habilidad afecta a otro"
L.messageTauntNowNote = "El mensaje que se muestra cuando eres el tanque y tienes que provocar"
L.messageSpecificHealth = "El mensaje que se muestra cuando el jefe está a %d%% de vida"
L.timerOnYouNote = "El texto que se muestra en el temporizador cuando esta facultad te afecta"
L.mythicOnlyNote = "Este texto se usará solo en Mítico"
L.otherDifficultiesNote = "Este texto se usará en todas las demás dificultades"

-- GUI notes for debuffs
L.debuffFailureNote = "Este perjuicio se te aplicará si fallas"
L.debuffFailureMoveFromExplosionNote = "Este perjuicio se te aplicará si no te alejas de la explosión"
L.debuffFailureInterruptNote = "Este perjuicio se te aplicará si no logras interrumpir el lanzamiento de |cFFFFFFFF%s|r" -- This debuff will apply to you if you fail to interrupt the cast of SPELL_NAME
L.debuffFailureMoveFromCastNote = "Este perjuicio se te aplicará si no te sales del lanzamiento de |cFFFFFFFF%s|r" -- This debuff will apply to you if you fail to move out of the SPELL_NAME cast
L.debuffFailureGroupSoakNote = "Este perjuicio se te aplicará si tu grupo no soakea |cFFFFFFFF%s|r" -- This debuff will apply to you if your group fails to soak SPELL_NAME
L.debuffFailureSafeZoneNote = "Este perjuicio se te aplicará si no te quedas en la zona segura"
L.debuffHitByOtherPlayerNote = "Este perjuicio se te aplicará si otro jugador no te golpea con |cFFFFFFFF%s|r" -- This debuff will apply to you if you are hit by another player's SPELL_NAME
L.debuffTargetedNote = "Este perjuicio se te aplicará si eres el objetivo de |cFFFFFFFF%s|r" -- This debuff will apply to you if you are being targeted for SPELL_NAME
L.preDebuffNote = "Este es un perjuicio previo antes de que se te aplique el perjuicio principal"
L.mainDebuffNote = "Este es el perjuicio principal que se te aplica"
L.postDebuffNote = "Este perjuicio se te aplicará cuando |cFFFFFFFF%s|r expire" -- This debuff will apply to you after OTHER_DEBUFF expires
L.debuffUnderYouNote = "Este perjuicio se te aplicará si te quedas quieto en un lugar peligroso" -- Usually when a player is standing in a pool of something bad, a debuff will apply to them
L.debuffDotAfterCastNote = "Este perjuicio aplica un daño en el tiempo tras el lanzamiento de |cFFFFFFFF%s|r" -- This debuff is a damage over time effect after the SPELL_NAME cast
L.debuffPossibleAfterCastNote = "Este perjuicio se te puede aplicar tras el lanzamiento de |cFFFFFFFF%s|r" -- This debuff might apply to you after the SPELL_NAME cast
L.debuffTankAfterCastNote = "Este perjuicio afectará al tanque tras el lanzamiento de |cFFFFFFFF%s|r" -- This debuff will apply to the tank after the SPELL_NAME cast
L.debuffGroupAfterCastNote = "Este perjuicio afectará al grupo entero tras el lanzamiento de |cFFFFFFFF%s|r" -- This debuff will apply to the entire group after the SPELL_NAME cast
L.debuffWalkIntoObjectNote = "Este perjuicio se te aplicará si pisas a propósito cualquier |cFFFFFFFF%s|r" -- This debuff will apply to you if you purposely walk into the OBJECT_NAME (e.g. trap, mine, bomb)
L.debuffHitByCastNote = "Este perjuicio se te aplicará si eres golpeado por el lanzamiento |cFFFFFFFF%s|r" -- This debuff will apply to you if you are hit by the SPELL_NAME cast
L.debuffAddsCast = "Este perjuicio te lo aplica |cFFFFFFFF%s|r" -- This debuff is applied to you by NPC_NAME
L.debuffPickupNote = "Este perjuicio se te aplicará si coges el objeto |cFFFFFFFF%s|r" -- This debuff will apply to you if you pick up the OBJECT_NAME

-- Common ability name replacements A-Z
L.arrow = "Flecha" -- Any type of ability that looks like an arrow, or has "arrow" in the name. Like an archer's arrow.
L.arrows = "Flechas" -- Plural of L.arrow
L.ball = "Bola" -- A ball, like a football, basketball, etc
L.balls = "Bolas" -- Plural of L.ball
L.beam = "Rayo" -- Similar to "Laser" (a beam from boss to player/boss to area) but can be used to better describe certain abilities that don't look like a Laser
L.beams = "Rayos" -- Plural of L.beam
L.blind = "Ceguera" -- Any ability that blinds or disorientates you. Usually an ability a boss casts and you need to turn away from the boss or it will blind you.
L.blood = "Sangre" -- Short for any ability with the name "Blood" in it e.g. "Blood Infusion" (1293969) or "Blood Hunter" (1225274)
L.bomb = "Bomba" -- Used for debuffs that make players explode
L.bombs = "Bombas" -- Plural of L.bomb
L.bouncing_ball = "Bola que bota" -- A ball, but it bounces, usually you need to prevent it touching the ground so it bounces to a different location
L.bouncing_balls = "Bolas que botan" -- Plural of L.bouncing_ball
L.breath = "Aliento" -- When a boss breathes fire/frost/etc on to a player or the raid e.g. a Dragon breathing fire on everyone
L.chakram = "Chakram" -- Short for any ability with the name "Chakram" in it e.g. "Wind Chakram" (1258152) or "Solar Chakram" (186046)
L.charge = "Cargar" -- When a boss selects a new target and charges at it quickly, in the same way someone playing a warrior can charge at a target
L.dodge = "Esquivar" -- When you need to continually run around to dodge abilities, like missiles landing on the ground under you
L.enrage = "Enfurecer" -- Any enrage buff that can be removed by players using abilities like Soothe (Druid), Tranquilizing Shot (Hunter) and Shiv (Rogue)
L.explosion = "Explosión" -- When the explosion from a bomb-like ability will occur
L.explosions = "Explosiones" -- Plural of L.explosion
L.fear = "Miedo" -- Similar to a warlock or priest ability, when a boss casts a fear on a player or multiple players, that makes them run around out of control
L.fixate = "Fijar" -- Used when a boss or add is chasing/fixated on a player
L.fixates = "Fijaciones" -- Plural of L.fixate
L.frontal = "Frontal" -- Usually a bad Area-of-Effect ability cast by the boss in front of them
L.frontal_cone = "Cono frontal" -- Usually a bad Area-of-Effect ability cast by the boss in a cone/triangle/pizza shape in front of them, don't stand in front of the boss!
L.full_energy = "Energía Completa" -- When a boss reaches full/maximum energy, usually the boss will cast something big and powerful when this happens
L.grip = "Atracción" -- When a boss grapples a player towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense
L.grips = "Atracciones" -- Plural of L.grip
L.group_damage = "Daño grupal" -- Any ability that causes damage to every player in the 5 player group
L.health_drain = "Absorción de salud" -- Any ability that drains health from the player
L.immune = "Inmune" -- When a boss becomes immune to all damage and you can no longer hurt it
L.knockback = "Retroceso" -- Used when an ability knocks players away from a certain point, like a "smash" type ability that knocks you back 10 meters
L.knockbacks = "Retrocesos" -- Plural of L.knockback
L.laser = "Láser" -- Used for abilities that act like a laser. Usually from the boss to a player, or, from the boss to a specific area
L.lasers = "Láseres" -- Plural of L.laser
L.leap = "Salto" -- When a boss leaps through the air from one location to another location, or from a location to a player, etc
L.madness = "Locura" -- Any ability that contains the word "Madness" in it e.g. "Rift Madness" (1264756) or "Burning Madness" (307013)
L.mark = "Marca" -- Short name for abilities with "Mark" in the name, for example "Mark of Death" or "Toxic Mark" or "Mark of Frost" etc.
L.marks = "Marcas" -- Plural of L.mark
L.meteor = "Meteoro" -- This one will probably only ever be used for actual meteors
L.miasma = "Miasma" -- Any ability that contains the word "Miasma" in it e.g. "Consuming Miasma" (1257087) or "Black Miasma" (1275059)
L.mind_control = "Control mental" -- Any kind of Mind Control ability, where a player loses control of their character
L.mind_control_short = "CM" -- Short version of Mind Control, mainly for bars
L.missile = "Misil" -- Short for any ability with the name "Missile" in it e.g. "Fey Missile" (188046) or "Water Missile" (68250)
L.missiles = "Misiles" -- Plural of L.missile
L.orb = "Orbe" -- A ball/sphere object usually moving and you need to avoid it
L.orbs = "Orbes" -- Plural of L.orb
L.parasite = "Parásito" -- Any ability where a parasite is involved e.g. "Parasitic Infection", "Parasitic Growth", etc
L.parasites = "Parásitos" -- Plural of L.parasite
L.pool = "Charco" -- A pool or puddle on the ground, usually something bad that you should avoid standing in
L.pools = "Charcos" -- Plural of L.pool
L.portal = "Portal" -- A portal somewhere, usually leading to a different location
L.portals = "Portales" -- Plural of L.portal
L.pull_in = "Atraer" -- An ability that pulls you in towards the boss against your will
L.pushback = "Empujón" -- Used when an ability slowly and continually pushes a player away, like winds gradually pushing you away over time
L.quills = "Plumas" -- Short for any ability with the name "Quills" in it e.g. "Searing Quills" (159382) or "Infused Quills" (1242260)
L.raid_damage = "Daño de banda" -- Any ability that causes damage to every player in the raid
L.rift = "Falla" -- Can be used in a similar way as a portal e.g. "Time Rift" but can also be used as a debuff/pool underneath you that you need to run through to remove/despawn it e.g. "Dread Rift"
L.rifts = "Fallas" -- Plural of L.rift
L.roar = "Rugido" -- When a boss opens their mouth to let out a loud roar, sometimes used to inflict damage on the raid
L.rooted = "Enraizado" -- Any ability that roots you in place, preventing you from moving
L.silence = "Silencio" -- Any ability that silences a player, preventing their spells being cast
L.smash = "Machaque" -- Short for any ability with the name "smash" in it e.g. "Darkrift Smash" or "Seismic Smash" or "Arcing Smash"
L.soak = "Soak" -- Abilities you have to stand in on purpose to soak the damage, like a sponge soaks water. Commonly for abilities that split damage between everyone standing in them.
L.soaks = "Soaks" -- Plural of L.soak
L.spell_reflection = "Reflejo de hechizos" -- Any ability that reflects spells
L.spike = "Púa" -- Short for any ability with the name "spike" in it e.g. "Glacial Spike" or "Fel Spike" or "Volatile Spike"
L.spikes = "Púas" -- Plural of L.spike
L.spirit = "Espíritu" -- Sometimes a boss will summon spirits, similar to ghosts, but not exactly, although you might have the same word for both. e.g. "Spirits of X" or "Wild Spirits"
L.spirits = "Espíritus" -- Plural of L.spirit
L.spread = "Sepárate" -- An ability that forces you to spread out away from other players, or you might damage them
L.stomp = "Pisotón" -- Short for any ability with the name "Stomp" in it e.g. "Cryostomp" (1261847) or "Powerful Stomp" (296691)
L.stunned = "Aturdido" -- When a boss becomes stunned and cannot cast abilities or move
L.teleport = "Teletransporte" -- A boss/add/etc teleported somewhere
L.tentacle = "Tentáculo" -- Used for bosses that summon tentacles
L.tentacles = "Tentáculos" -- Plural of L.tentacle
L.tomb = "Tumba" -- Used for abilities that trap a player inside a tomb e.g. "Frost Tomb" (42672) or "Silken Tomb" (439825)
L.tombs = "Tumbas" -- Plural of L.tomb
L.tornado = "Tornado" -- 'A tornado is a violently rotating column of air that is in contact with both the surface of the Earth and a cloud' - Wikipedia
L.tornadoes = "Tornados" -- Plural of L.tornado
L.totem = "Tótem" -- A totem, usually summoned by a boss, the same thing that shamans summon
L.totems = "Tótems" -- Plural of L.totem
L.traps = "Trampas" -- Used for abilities that act like traps on the floor e.g. move into it and something bad happens like you die, or are rooted, etc.
L.vines = "Vides" -- Short for any ability with the name "Vines" in it e.g. "Festering Vines" (1222088) or "Choking Vines" (238593)
L.waves = "Oleadas" -- Multiple waves of a bad ability coming from a boss, like waves in the ocean
L.weakened = "Debilitado" -- When a boss becomes weakened and sometimes takes extra damage, usually the "hit all your cooldowns" part of the fight
L.web = "Telaraña" -- A spider web, e.g. "Web Wrap" (28622) or "Sticky Web" (446349)
L.webs = "Telarañas" -- Plural of L.web
L.whelp = "Cría" -- Short for Whelpling, a baby dragonkin (Dragon Whelp)
L.whelps = "Crías" -- Plural of L.whelp
L.winds = "Vientos" -- Short for any ability with the name "Winds" in it e.g. "Winds of Change" (381517)

-- Absorb / Shield related spell renames
L.absorb = "Absorción" -- Used for shield-like abilities that absorb damage or healing
L.heal_absorb = "Absorción de curación" -- Used for shield-like abilities that absorb healing only
L.heal_absorbs = "Absorciones de curación" -- Plural of L.heal_absorb
L.break_shield = "Romper escudo" -- When you need to do something to break an absorb shield on the boss.
L.break_shields = "Romper escudos" -- Plural of L.break_shield
L.shield = "Escudo" -- Abilities that absorb damage/healing creating a "shield" around the boss/player e.g. "Shield on boss" or "Shield remaining"

-- Debuff-related spell renames
L.debuff = "Perjuicio"
L.debuffs = "Perjuicios" -- Plural of L.debuff
L.fire_debuffs = "Perjuicios de fuego"

-- Dispel-related spell renames
L.curse = "Maldición" -- Any curse-type dispellable debuff, or debuffs called "Curse of XYZ", etc.
L.curses = "Maldiciones" -- Plural of L.curse
L.disease = "Enfermedad" -- Any disease-type dispellable debuff, or debuffs called "Disease of XYZ", etc.
L.dispel = "Disipación" -- General term for any debuff that is dispellable
L.dispels = "Disipaciones" -- Plural of L.dispel
L.dispel_boss = "Disipa al jefe" -- When the boss gains a buff (magic or enrage) that you need to dispel
L.poison = "Veneno" -- Any poison-type dispellable debuff, or debuffs called "Poison of XYZ", etc.
L.bleed = "Sangrado" -- Any bleed-type debuff
L.bleeds = "Sangrados" -- Plural of L.bleed

-- Clearing-related spell renames (when you get a buff that allows you to clear/cleanse/remove other objects in the world, like pools on the ground, traps, or bombs)
L.clear_bombs = "Limpiar bombas"
L.clear_pools = "Limpiar charcos"

-- Interrupt-related spell renames
L.interrupts = "Interrupciones" -- General term used when a player needs to interrupt a spell being cast
L.kick = "Corte" -- General term used when a player needs to interrupt a spell being cast, named after spell "Kick" (1766) from the Rogue class
L.kicks = "Cortes" -- Plural of L.kick

-- Tank-related spell renames
L.tank_bomb = "Bomba de Tanque" -- Similar to L.bomb but only applies to tanks
L.tank_combo = "Combo de Tanque" -- Used for tank swap mechanics where the boss casts a sequence of tank buster attacks
L.tank_debuff = "Perjuicio de Tanque" -- Used for debuffs that only apply to tanks, usually an indicator that you need to taunt
L.tank_frontal = "Frontal de Tanque" -- Similar to L.frontal_cone but only applies to tanks
L.tank_hit = "Golpe de Tanque" -- An attack that will only target the tank, usually a spell that does a lot of heavy damage to the tank
L.tank_knockback = "Retroceso de Tanque" -- Similar to L.knockback but only applies to tanks
L.tank_soak = "Soak de Tanque" -- Similar to L.soak but only applies to tanks
L.tank_grip = "Agarre al Tanque" -- When a boss grapples the tank towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense

-- Aura Sections
L.important = "Importante" -- High priority debuffs
L.achievement = "Logro: \"%s\"" -- Debuff related to an achievement
L.damage = "Daño" -- Debuff is just damage
L.failed = "Fallido" -- Debuff indicates a mechanics failure
