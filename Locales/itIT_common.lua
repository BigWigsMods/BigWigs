local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs: Common", "itIT")
if not L then return end

-- Prototype.lua common words
L.you = "%s su di TE"
L.you_icon = "%s su di |T13700%d:0|tTE"
L.underyou = "%s sotto di TE"
L.aboveyou = "%s sopra di TE"
L.other = "%s: %s"
L.onboss = "%s sul BOSS"
L.buff_boss = "Potenziamento sul BOSS: %s"
L.buff_other = "Potenziamento su %s: %s"
L.magic_buff_boss = "Beneficio magico sul BOSS: %s" -- Magic buff on BOSS: SPELL_NAME
L.magic_buff_other = "Beneficio magico su %s: %s" -- Magic buff on NPC_NAME: SPELL_NAME
L.on = "%s su %s"
L.stack = "%dx %s su %s" -- "5x SPELL_NAME on PLAYER_OR_NPC" showing how many stacks of a buff/debuff are on a player or NPC
L.stackyou = "%dx %s su DI TE" -- "5x SPELL_NAME on YOU" showing how many stacks of a buff/debuff are on you
L.stackboss = "%dx %s sul BOSS" -- "5x SPELL_NAME on BOSS" showing how many stacks of a buff/debuff are on the boss
L.stack_gained = "%dx Guadagnato" -- "Gained 5x" for situations where we show how many stacks of a buff were gained since last time a message showed
L.cast = "<Lancio di %s>"
L.casting = "Lancio di %s"
L.soon = "%s tra poco"
L.count = "%s (%d)"
L.count_amount = "%s (%d/%d)"
L.count_icon = "%s (%d|T13700%d:0|t)"
L.count_rticon = "%s (%d{rt%d})"
L.rticon = "%s ({rt%d})"
L.near = "%s vicino A TE"
L.on_group = "%s sul GRUPPO" -- spell on group
L.boss = "BOSS"
L.plus = "%s + %s" -- Spell 1 + Spell 2
L.extra = "%s (%s)" -- SPELL_NAME (short spell name or extra information)

L.phase = "Fase %d"
L.stage = "Fase %d"
L.wave = "Ondata %d" -- e.g. "Wave 1" (Waves of adds)
L.wave_count = "Ondata %d di %d" -- Wave 1 of 3 (Usually waves of adds)
L.normal = "Modalità Normale"
L.heroic = "Modalità Eroica"
L.mythic = "Modalità Mitica"
L.hard = "Modalità Difficile"
L.active = "Attivo" -- When a boss becomes active, after speech finishes
L.ready = "Pronto" -- When a player is ready to do something
L.dead = "Morto" -- When a player is dead
L.general = "Generali" -- General settings, i.e. things that apply to normal, heroic and mythic mode.
L.health = "Salute" -- The health of an NPC
L.health_percent = "%d%% Salute" -- "10% Health" The health percentage of an NPC
L.energy = "Energia"
L.energy_percent = "%d%% Energia" -- "80% Energy" The energy percentage of an NPC
L.door_open = "Porta aperta" -- When a door is open, usually after a speech from an NPC
L.gate_open = "Cancello aperto" -- When a gate is open, usually after a speech from an NPC
L.threat = "Minaccia"

L.remaining = "%d rimanenti" -- 5 remaining
L.duration = "%s per %s sec" -- Spell for 10 seconds
L.over = "%s Terminato" -- Spell Over
L.removed = "%s Rimosso" -- Spell Removed
L.removed_from = "%s rimosso da %s" -- Spell removed from Player
L.removed_by = "%s rimosso da %s" -- Spell removed by Player
L.removed_after = "%s rimosso dopo %.1fs" -- "Spell removed after 1.1s" (s = seconds)
L.incoming = "%s Tra Poco" -- Spell Incoming
L.interrupted = "%s Interrotto" -- Spell Interrupted
L.interrupted_by = "%s interrotto da %s" -- Spell interrupted by Player
L.interruptible = "Interrompibile" -- when a spell is interruptible
L.no = "Nessun %s" -- No Spell
L.intermission = "Intermezzo"
--L.intermission_over = "Intermission over"
L.percent = "%d%% - %s" -- 20% - Spell
L.cancelled = "%s Cancellata" -- Spell Cancelled
L.you_die = "Tu muori" -- You will die
L.you_die_sec = "Morirai in %d sec" -- "You die in 15 sec" (sec = seconds)
-- On some encounters, you know you've already won, but victory is delayed
-- For example: Boss stuns everyone for 10 seconds > yells some things > runs away > victory message
-- We want to create an "RP" timer for people to know when they win
--L.you_win = "You win"
L.next_ability = "Prossima abilità" -- We don't know what ability will be next, we only know when it will happen (showing a bar)
L.boss_landing = "%s sta atterrando" -- "NPC_NAME is landing" Used when a flying NPC/dragon/boss is landing
L.landing = "Atterraggio" -- Used when a flying NPC/dragon/boss is landing
L.flying_available = "Adesso puoi volare"
L.bosses_too_close = "Bosses troppo vicini" -- When 2 or more bosses are too close to each other, buffing each other with a shield, extra damage, etc.
L.keep_moving = "Muoviti" -- An ability that forces you to keep moving or you will take damage
L.stand_still = "Fermati" -- An ability that forces you to stand still or you will take damage
L.safe_to_stop = "Puoi fermarti" -- When an ability that forces you to keep moving fades from you, allowing you to stop moving
L.safe_to_move = "Puoi muoverti" -- When an ability to forces you to stand still fades from you, allowing you to move again
L.safe = "Sicuro" -- You are safe from a bad ability
L.unsafe = "Pericolo" -- You are unsafe (in danger) of a bad ability

-- Add related
L.add_spawned = "Add Apparso" -- singular
L.adds_spawned = "Adds Apparso" -- plural
L.adds_spawned_count = "%d |4add:adds; Apparsi" -- 1 add spawned / 2 adds spawned
L.add_spawning = "Add a breve" -- singular
L.adds_spawning = "Adds a breve" -- plural
--L.add_incoming = "Add incoming" -- singular
--L.adds_incoming = "Adds incoming" -- plural
L.spawned = "%s Reinizializzato"
L.spawning = "Apparizione di %s"
L.next_add = "Prossimo Add"
L.add_killed = "Add ucciso (%d/%d)"
L.add_remaining = "Add ucciso, %d rimasti"
L.add = "Add"
L.adds = "Adds"
L.big_add = "Add Maggiore" -- singular
L.big_adds = "Adds Maggiori" -- plural
L.small_add = "Add Minore" -- singular
L.small_adds = "Adds Minori" -- plural
--L.eat_adds = "Eat Adds" -- When a boss is going to eat/consume any adds remaining to empower/heal itself. Usually this is a timer. You have to kill all adds in X seconds or they will be eaten.

-- Mob related
L.killed = "%s Ucciso"
L.mob_killed = "%s Ucciso (%d/%d)"
L.mob_remaining = "%s ucciso, %d rimasti"

-- NPCs for follower dungeons
L.garrick = "Capitana Garrick" -- AI paladin tank (NPC 209057)
L.garrick_short = "*Garrick"
L.meredy = "Meredy Caccialesta" -- AI mage dps (NPC 209059)
L.meredy_short = "*Meredy"
L.shuja = "Shuja Asciatetra" -- AI shaman dps (NPC 214390)
L.shuja_short = "*Shuja"
L.crenna = "Figlia della Terra Crenna" -- AI druid healer (NPC 209072)
L.crenna_short = "*Crenna"
L.austin = "Austin Huxworth" -- AI hunter dps (NPC 209065)
L.austin_short = "*Austin"
L.breka = "Warlord Breka Grimaxe" -- AI warrior tank (NPC 215517)
L.breka_short = "*Breka"
L.henry = "Henry Garrick" -- AI priest healer (NPC 215011)
L.henry_short = "*Henry"

-- Localizers note:
-- The default mod:Berserk(600) uses spell ID 26662 to get the Berserk name
L.custom_start = "Combattimento con %s iniziato - %s in %d min"
L.custom_start_s = "Combattimento con %s iniziato - %s in %d sec"
L.custom_end = "%s diventa %s"
L.custom_min = "%s in %d min"
L.custom_sec = "%s in %d sec"

L.focus_only = "|cffff0000Avviso solo per i bersagli focus.|r "
L.trash = "Trash"
L.affixes = "Modificatori" -- Seasonal affixes for raids and mythic+ dungeons

-- GUI boss dropdown for cast counters
-- Cast counters are the numbers you see next to spell names that keep increasing e.g. "Bad Spell (3)" <-- that number
-- This dropdown option will let you choose when that number should reset back to 1
--L.counter_reset_name = "%s cast counter" -- SPELL_NAME cast counter
--L.counter_reset_desc = "Choose when to reset the counter."
--L.reset_casts = "Reset every %d casts" -- Reset every 3 casts
--L.reset_stages = "Reset on stage change"
--L.reset_casts_and_stages = "Reset every %d casts and on stage change"
--L.reset_never = "Never reset"

-- Common raid marking locale
L.marker = "Icona bersaglio %s"
L.marker_player_desc = "Marchia i giocatori affetti da %s con %s, necessario ruolo assistente o capo." -- Mark players affected by 'SPELL_NAME' with SKULL_ICON
L.marker_npc_desc = "Marchia %s con %s, necessario ruolo assistente o capo." -- Mark NPC_NAME with SKULL_ICON
L.marker_npc_aura_desc = "Marchia NPCs che hanno '%s' con %s, richiede promozione or capogruppo." -- Mark NPCs affected by 'SPELL_NAME' with SKULL_ICON
L.disabled = "Disattivato"
L.none = "Nessuno"
L.markers = "Marki" -- Plural of marker

-- Ability where two players have to move close to each other
L.link = "Vincolo"
L.link_with = "Vincolato a %s"
L.link_with_icon = "Vincolato a |T13700%d:0|t%s"
L.link_with_rticon = "{rt%d}Vincolato a %s"
L.link_both = "%s + %s sono vincolati"
L.link_both_icon = "|T13700%d:0|t%s + |T13700%d:0|t%s sono vincolati"
L.link_removed = "Vincolo rimosso"
L.link_say_option_name = "Ripetendo 'Collegato' messaggi say "
L.link_say_option_desc = "Ripetendo messaggi say in chat dicendo con chi sei collegato."

-- Abbreviated numbers
L.amount_one = "%dMrd" -- Billions 1,000,000,000
L.amount_two = "%dM" -- Millions 1,000,000
L.amount_three = "%dk" -- Thousands 1,000
L.seconds = "%.1fs" -- 1.1 seconds

-- Directions
L.top = "Superiore"
L.top_right = "In alto a destra"
L.top_left = "In alto a sinistra"
L.up = "Sopra"
L.middle = "Centrale"
L.down = "Sotto"
L.bottom = "Inferiore"
L.bottom_right = "In basso a destra"
L.bottom_left = "In basso a sinistra"
L.left = "Sinistra"
L.right = "Destra"
L.north = "Nord"
L.north_east = "Nord-Est"
L.east = "Est"
L.south_east = "Sud-Est"
L.south = "Sud"
L.south_west = "Sud-Ovest"
L.west = "Ovest"
L.north_west = "Nord-Ovest"

-- Sizes
L.small = "Piccolo"
L.medium = "Medio"
L.large = "Grande"

-- Schools
L.fire = "Fuoco"
L.frost = "Gelo"
L.shadow = "Ombra"
L.nature = "Natura"
L.arcane = "Arcano"

-- Autotalk
L.autotalk = "Interazione NPC Automatica"
L.autotalk_boss_desc = "Automaticamente selezione l'opzione di dialogo NPC che fanno iniziare l'icontro col Boss."
L.autotalk_generic_desc = "Automaticamente selezione l'opzione di dialogo NPC che fanno iniziare la prossima fase della spedizione."
--L.autotalk_notice = "Automatically interacting with NPC %s."

-- Auto Player Choice
--L.autoPlayerChoice = "Automatic Player Choice"
--L.autoPlayerChoice_delve_power_desc = "Automatically select player powerups when they are dropped by creatures in the Delve."
--L.autoPlayerChoice_notice = "Automatically selecting: %s"

-- GUI notes
--L.intermissionOnly = "Intermission Only"
--L.stage1Only = "Stage 1 Only"
--L.stage2Only = "Stage 2 Only"
--L.stage3Only = "Stage 3 Only"

-- GUI notes for renames
--L.generalNote = "This is the text that will generally be used"
--L.timerNote = "This text will be used for timers"
--L.castTimerNote = "This text will only be used for cast timers"
--L.messageCastOverNote = "This text will be used for showing a message when the cast ends"
--L.messageCastStartNote = "This text will be used for showing a message when the cast starts"
--L.messageBeforeCastStartNote = "This text will be used for showing a message before a cast starts"
--L.messageDuringCastNote = "This text will be used for showing messages during the cast"
--L.messageNote = "This text will be used for messages"
--L.messageOnYouNote = "The message shown when this ability is on you"
--L.messageOnOtherNote = "The message shown when this ability is on other people"
--L.messageTauntNowNote = "The message shown when you're a tank and you need to taunt"
--L.messageSpecificHealth = "The message shown when the boss is at %d%% health"
--L.timerOnYouNote = "The text shown in the timer when this ability is on you"
--L.mythicOnlyNote = "This text will be used on Mythic only"
--L.otherDifficultiesNote = "This text will be used on all other difficulties"

-- GUI notes for debuffs
--L.debuffFailureNote = "This debuff will apply to you if you fail"
--L.debuffFailureMoveFromExplosionNote = "This debuff will apply to you if you fail to move away from the explosion"
--L.debuffFailureInterruptNote = "This debuff will apply to you if you fail to interrupt the cast of |cFFFFFFFF%s|r" -- This debuff will apply to you if you fail to interrupt the cast of SPELL_NAME
--L.debuffFailureMoveFromCastNote = "This debuff will apply to you if you fail to move out of the |cFFFFFFFF%s|r cast" -- This debuff will apply to you if you fail to move out of the SPELL_NAME cast
--L.debuffFailureGroupSoakNote = "This debuff will apply to you if your group fails to soak |cFFFFFFFF%s|r" -- This debuff will apply to you if your group fails to soak SPELL_NAME
--L.debuffFailureSafeZoneNote = "This debuff will apply to you if you fail to stand in the safe zone"
--L.debuffHitByOtherPlayerNote = "This debuff will apply to you if you are hit by another player's |cFFFFFFFF%s|r" -- This debuff will apply to you if you are hit by another player's SPELL_NAME
--L.debuffTargetedNote = "This debuff will apply to you if you are being targeted for |cFFFFFFFF%s|r" -- This debuff will apply to you if you are being targeted for SPELL_NAME
--L.preDebuffNote = "This is the pre-debuff, before the main debuff applies to you"
--L.mainDebuffNote = "This is the main debuff that applies to you"
--L.postDebuffNote = "This debuff will apply to you after |cFFFFFFFF%s|r expires" -- This debuff will apply to you after OTHER_DEBUFF expires
--L.debuffUnderYouNote = "This debuff will apply to you if you are standing in a bad place" -- Usually when a player is standing in a pool of something bad, a debuff will apply to them
--L.debuffDotAfterCastNote = "This debuff is a damage over time effect after the |cFFFFFFFF%s|r cast" -- This debuff is a damage over time effect after the SPELL_NAME cast
--L.debuffPossibleAfterCastNote = "This debuff might apply to you after the |cFFFFFFFF%s|r cast" -- This debuff might apply to you after the SPELL_NAME cast
--L.debuffTankAfterCastNote = "This debuff will apply to the tank after the |cFFFFFFFF%s|r cast" -- This debuff will apply to the tank after the SPELL_NAME cast
--L.debuffGroupAfterCastNote = "This debuff will apply to the entire group after the |cFFFFFFFF%s|r cast" -- This debuff will apply to the entire group after the SPELL_NAME cast
--L.debuffWalkIntoObjectNote = "This debuff will apply to you if you purposely walk into the |cFFFFFFFF%s|r" -- This debuff will apply to you if you purposely walk into the OBJECT_NAME (e.g. trap, mine, bomb)
--L.debuffHitByCastNote = "This debuff will apply to you if you are hit by the |cFFFFFFFF%s|r cast" -- This debuff will apply to you if you are hit by the SPELL_NAME cast
--L.debuffAddsCast = "This debuff is applied to you by |cFFFFFFFF%s|r" -- This debuff is applied to you by NPC_NAME
--L.debuffPickupNote = "This debuff will apply to you if you pick up the |cFFFFFFFF%s|r" -- This debuff will apply to you if you pick up the OBJECT_NAME

-- Common ability name replacements A-Z
L.arrow = "Freccia" -- Any type of ability that looks like an arrow, or has "arrow" in the name. Like an archer's arrow.
L.arrows = "Frecce" -- Plural of L.arrow
L.ball = "Palla" -- A ball, like a football, basketball, etc
L.balls = "Palle" -- Plural of L.ball
L.beam = "Raggio" -- Similar to "Laser" (a beam from boss to player/boss to area) but can be used to better describe certain abilities that don't look like a Laser
L.beams = "Raggi" -- Plural of L.beam
L.blind = "Accecamento" -- Any ability that blinds or disorientates you. Usually an ability a boss casts and you need to turn away from the boss or it will blind you.
L.blood = "Sangue" -- Short for any ability with the name "Blood" in it e.g. "Blood Infusion" (1293969) or "Blood Hunter" (1225274)
L.bomb = "Bomba" -- Used for debuffs that make players explode
L.bombs = "Bombe" -- Plural of L.bomb
L.bouncing_ball = "Palla Rimbalzante" -- A ball, but it bounces, usually you need to prevent it touching the ground so it bounces to a different location
L.bouncing_balls = "Palle Rimbalzanti" -- Plural of L.bouncing_ball
L.breath = "Soffio" -- When a boss breathes fire/frost/etc on to a player or the raid e.g. a Dragon breathing fire on everyone
L.chakram = "Chakram" -- Short for any ability with the name "Chakram" in it e.g. "Wind Chakram" (1258152) or "Solar Chakram" (186046)
L.charge = "Carica" -- When a boss selects a new target and charges at it quickly, in the same way someone playing a warrior can charge at a target
L.dodge = "Schiva" -- When you need to continually run around to dodge abilities, like missiles landing on the ground under you
L.enrage = "Rabbia" -- Any enrage buff that can be removed by players using abilities like Soothe (Druid), Tranquilizing Shot (Hunter) and Shiv (Rogue)
L.explosion = "Esplosione" -- When the explosion from a bomb-like ability will occur
L.explosions = "Esplosioni" -- Plural of L.explosion
L.fear = "Paura" -- Similar to a warlock or priest ability, when a boss casts a fear on a player or multiple players, that makes them run around out of control
L.fixate = "Ossessione" -- Used when a boss or add is chasing/fixated on a player
L.fixates = "Ossessioni" -- Plural of L.fixate
L.frontal = "Frontale" -- Usually a bad Area-of-Effect ability cast by the boss in front of them
L.frontal_cone = "Cono Frontale" -- Usually a bad Area-of-Effect ability cast by the boss in a cone/triangle/pizza shape in front of them, don't stand in front of the boss!
L.full_energy = "Energia al massimo" -- When a boss reaches full/maximum energy, usually the boss will cast something big and powerful when this happens
L.grip = "Presa" -- When a boss grapples a player towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense
L.grips = "Prese" -- Plural of L.grip
L.group_damage = "Danno Gruppo" -- Any ability that causes damage to every player in the 5 player group
L.health_drain = "Risucchio di Salute" -- Any ability that drains health from the player
L.immune = "Immune" -- When a boss becomes immune to all damage and you can no longer hurt it
L.knockback = "Contraccolpo" -- Used when an ability knocks players away from a certain point, like a "smash" type ability that knocks you back 10 meters
L.knockbacks = "Contraccolpi" -- Plural of L.knockback
L.laser = "Laser" -- Used for abilities that act like a laser. Usually from the boss to a player, or, from the boss to a specific area
L.lasers = "Laser" -- Plural of L.laser
L.leap = "Balzo" -- When a boss leaps through the air from one location to another location, or from a location to a player, etc
L.madness = "Follia" -- Any ability that contains the word "Madness" in it e.g. "Rift Madness" (1264756) or "Burning Madness" (307013)
L.mark = "Marchio" -- Short name for abilities with "Mark" in the name, for example "Mark of Death" or "Toxic Mark" or "Mark of Frost" etc.
L.marks = "Marchi" -- Plural of L.mark
L.meteor = "Meteora" -- This one will probably only ever be used for actual meteors
L.miasma = "Miasma" -- Any ability that contains the word "Miasma" in it e.g. "Consuming Miasma" (1257087) or "Black Miasma" (1275059)
L.mind_control = "Controllo Mentale" -- Any kind of Mind Control ability, where a player loses control of their character
L.mind_control_short = "CM" -- Short version of Mind Control, mainly for bars
L.missile = "Missile" -- Short for any ability with the name "Missile" in it e.g. "Fey Missile" (188046) or "Water Missile" (68250)
L.missiles = "Missili" -- Plural of L.missile
L.orb = "Globo" -- A ball/sphere object usually moving and you need to avoid it
L.orbs = "Globi" -- Plural of L.orb
L.parasite = "Parassita" -- Any ability where a parasite is involved e.g. "Parasitic Infection", "Parasitic Growth", etc
L.parasites = "Parassiti" -- Plural of L.parasite
L.pool = "Pozza" -- A pool or puddle on the ground, usually something bad that you should avoid standing in
L.pools = "Pozze" -- Plural of L.pool
L.portal = "Portale" -- A portal somewhere, usually leading to a different location
L.portals = "Portali" -- Plural of L.portal
L.pull_in = "Trascinato Dentro" -- An ability that pulls you in towards the boss against your will
L.pushback = "Spinta" -- Used when an ability slowly and continually pushes a player away, like winds gradually pushing you away over time
L.quills = "Piume" -- Short for any ability with the name "Quills" in it e.g. "Searing Quills" (159382) or "Infused Quills" (1242260)
L.raid_damage = "Danno Raid" -- Any ability that causes damage to every player in the raid
L.rift = "Fenditura" -- Can be used in a similar way as a portal e.g. "Time Rift" but can also be used as a debuff/pool underneath you that you need to run through to remove/despawn it e.g. "Dread Rift"
L.rifts = "Fenditure" -- Plural of L.rift
L.roar = "Ruggito" -- When a boss opens their mouth to let out a loud roar, sometimes used to inflict damage on the raid
L.rooted = "Immobilizzato" -- Any ability that roots you in place, preventing you from moving
L.silence = "Silenzio" -- Any ability that silences a player, preventing their spells being cast
L.smash = "Frantumazione" -- Short for any ability with the name "smash" in it e.g. "Darkrift Smash" or "Seismic Smash" or "Arcing Smash"
L.soak = "Soak" -- Abilities you have to stand in on purpose to soak the damage, like a sponge soaks water. Commonly for abilities that split damage between everyone standing in them.
L.soaks = "Soaks" -- Plural of L.soak
L.spell_reflection = "Rifletti Incantesimo" -- Any ability that reflects spells
L.spike = "Spuntone" -- Short for any ability with the name "spike" in it e.g. "Glacial Spike" or "Fel Spike" or "Volatile Spike"
L.spikes = "Spuntoni" -- Plural of L.spike
L.spirit = "Spirito" -- Sometimes a boss will summon spirits, similar to ghosts, but not exactly, although you might have the same word for both. e.g. "Spirits of X" or "Wild Spirits"
L.spirits = "Spiriti" -- Plural of L.spirit
L.spread = "Separatevi" -- An ability that forces you to spread out away from other players, or you might damage them
L.stomp = "Urto a Terra" -- Short for any ability with the name "Stomp" in it e.g. "Cryostomp" (1261847) or "Powerful Stomp" (296691)
L.stunned = "Stordimento" -- When a boss becomes stunned and cannot cast abilities or move
L.teleport = "Teletrasporto" -- A boss/add/etc teleported somewhere
L.tentacle = "Tentacolo" -- Used for bosses that summon tentacles
L.tentacles = "Tentacoli" -- Plural of L.tentacle
L.tomb = "Tomba" -- Used for abilities that trap a player inside a tomb e.g. "Frost Tomb" (42672) or "Silken Tomb" (439825)
L.tombs = "Tombe" -- Plural of L.tomb
L.tornado = "Tornado" -- 'A tornado is a violently rotating column of air that is in contact with both the surface of the Earth and a cloud' - Wikipedia
L.tornadoes = "Tornado" -- Plural of L.tornado
L.totem = "Totem" -- A totem, usually summoned by a boss, the same thing that shamans summon
L.totems = "Totem" -- Plural of L.totem
L.traps = "Trappole" -- Used for abilities that act like traps on the floor e.g. move into it and something bad happens like you die, or are rooted, etc.
L.vines = "Viticci" -- Short for any ability with the name "Vines" in it e.g. "Festering Vines" (1222088) or "Choking Vines" (238593)
L.waves = "Onde" -- Multiple waves of a bad ability coming from a boss, like waves in the ocean
L.weakened = "Indebolito" -- When a boss becomes weakened and sometimes takes extra damage, usually the "hit all your cooldowns" part of the fight
L.web = "Ragnatela" -- A spider web, e.g. "Web Wrap" (28622) or "Sticky Web" (446349)
L.webs = "Ragnatele" -- Plural of L.web
L.whelp = "Draghetto" -- Short for Whelpling, a baby dragonkin (Dragon Whelp)
L.whelps = "Draghetti" -- Plural of L.whelp
L.winds = "Venti" -- Short for any ability with the name "Winds" in it e.g. "Winds of Change" (381517)

-- Absorb / Shield related spell renames
L.absorb = "Assorbimento" -- Used for shield-like abilities that absorb damage or healing
L.heal_absorb = "Assorbimento di cura" -- Used for shield-like abilities that absorb healing only
L.heal_absorbs = "Assorbimenti di cura" -- Plural of L.heal_absorb
L.break_shield = "Rompi Scudo" -- When you need to do something to break an absorb shield on the boss.
L.break_shields = "Rompi Scudi" -- Plural of L.break_shield
L.shield = "Scudo" -- Abilities that absorb damage/healing creating a "shield" around the boss/player e.g. "Shield on boss" or "Shield remaining"

-- Debuff-related spell renames
L.debuff = "Debuff"
L.debuffs = "Debuff" -- Plural of L.debuff
L.fire_debuffs = "Debuff di Fuoco"

-- Dispel-related spell renames
L.curse = "Maledizione" -- Any curse-type dispellable debuff, or debuffs called "Curse of XYZ", etc.
L.curses = "Maledizioni" -- Plural of L.curse
L.disease = "Malattia" -- Any disease-type dispellable debuff, or debuffs called "Disease of XYZ", etc.
L.dispel = "Dissoluzione" -- General term for any debuff that is dispellable
L.dispels = "Dissoluzioni" -- Plural of L.dispel
L.dispel_boss = "Dissolvi Boss" -- When the boss gains a buff (magic or enrage) that you need to dispel
L.poison = "Veleno" -- Any poison-type dispellable debuff, or debuffs called "Poison of XYZ", etc.
L.bleed = "Sanguinamento" -- Any bleed-type debuff
L.bleeds = "Sanguinamenti" -- Plural of L.bleed

-- Clearing-related spell renames (when you get a buff that allows you to clear/cleanse/remove other objects in the world, like pools on the ground, traps, or bombs)
L.clear_bombs = "Pulisci Bombe"
L.clear_pools = "Pulisci Pozze"

-- Interrupt-related spell renames
L.interrupts = "Interruzioni" -- General term used when a player needs to interrupt a spell being cast
L.kick = "Calcio" -- General term used when a player needs to interrupt a spell being cast, named after spell "Kick" (1766) from the Rogue class
L.kicks = "Calci" -- Plural of L.kick

-- Tank-related spell renames
L.tank_bomb = "Bomba Tank" -- Similar to L.bomb but only applies to tanks
L.tank_combo = "Combinazione Difensore" -- Used for tank swap mechanics where the boss casts a sequence of tank buster attacks
L.tank_debuff = "Tank Debuff" -- Used for debuffs that only apply to tanks, usually an indicator that you need to taunt
L.tank_frontal = "Tank Frontale" -- Similar to L.frontal_cone but only applies to tanks
L.tank_hit = "Colpo Tank" -- An attack that will only target the tank, usually a spell that does a lot of heavy damage to the tank
L.tank_knockback = "Contraccolpo Tank" -- Similar to L.knockback but only applies to tanks
L.tank_soak = "Tank Soak" -- Similar to L.soak but only applies to tanks
L.tank_grip = "Presa Tank" -- When a boss grapples the tank towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense

-- Aura Sections
L.important = "Importante" -- High priority debuffs
L.achievement = "Impresa: \"%s\"" -- Debuff related to an achievement
L.damage = "Danno" -- Debuff is just damage
L.failed = "Fallito" -- Debuff indicates a mechanics failure
