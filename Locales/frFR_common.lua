local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs: Common", "frFR")
if not L then return end
local female = UnitSex("player") == 3

-- Prototype.lua common words
L.you = "%s sur VOUS"
L.you_icon = "%s sur |T13700%d:0|tVOUS"
L.underyou = "%s en dessous de VOUS"
L.aboveyou = "%s au-dessus de VOUS"
L.other = "%s : %s"
L.onboss = "%s sur le BOSS"
L.buff_boss = "Buff sur le BOSS : %s"
L.buff_other = "Buff sur %s : %s"
L.magic_buff_boss = "Buff magique sur le BOSS : %s" -- Magic buff on BOSS: SPELL_NAME
L.magic_buff_other = "Buff magique sur %s : %s" -- Magic buff on NPC_NAME: SPELL_NAME
L.on = "%s sur %s"
L.stack = "%dx %s sur %s" -- "5x SPELL_NAME on PLAYER_OR_NPC" showing how many stacks of a buff/debuff are on a player or NPC
L.stackyou = "%dx %s sur VOUS" -- "5x SPELL_NAME on YOU" showing how many stacks of a buff/debuff are on you
L.stackboss = "%dx %s sur BOSS" -- "5x SPELL_NAME on BOSS" showing how many stacks of a buff/debuff are on the boss
L.stack_gained = "Gain de %dx" -- "Gained 5x" for situations where we show how many stacks of a buff were gained since last time a message showed
L.cast = "<%s incanté>"
L.casting = "%s en incantation"
L.soon = "%s bientôt"
L.count = "%s (%d)"
L.count_amount = "%s (%d/%d)"
L.count_icon = "%s (%d|T13700%d:0|t)"
L.count_rticon = "%s (%d{rt%d})"
L.rticon = "%s ({rt%d})"
L.near = "%s près de VOUS"
L.on_group = "%s sur le GROUPE" -- spell on group
L.boss = "BOSS"
L.plus = "%s + %s" -- Spell 1 + Spell 2
L.extra = "%s (%s)" -- SPELL_NAME (short spell name or extra information)

L.phase = "Phase %d"
L.stage = "Phase %d"
L.wave = "Vague %d" -- e.g. "Wave 1" (Waves of adds)
L.wave_count = "Vague %d sur %d" -- Wave 1 of 3 (Usually waves of adds)
L.normal = "Mode normal"
L.heroic = "Mode héroïque"
L.mythic = "Mode mythique"
L.hard = "Mode difficile"
L.active = "Actif" -- When a boss becomes active, after speech finishes
L.ready = "Prêt" -- When a player is ready to do something
L.dead = "Mort" -- When a player is dead
L.general = "Général" -- General settings, i.e. things that apply to normal, heroic and mythic mode.
L.health = "Vie" -- The health of an NPC
L.health_percent = "%d%% vie" -- "10% Health" The health percentage of an NPC
L.energy = "Énergie"
L.energy_percent = "%d%% Énergie" -- "80% Energy" The energy percentage of an NPC
L.door_open = "Porte ouverte" -- When a door is open, usually after a speech from an NPC
L.gate_open = "Portail ouvert" -- When a gate is open, usually after a speech from an NPC
L.threat = "Menace"

L.remaining = "%d |4restant:restants;" -- 5 remaining
L.duration = "%s pendant %s sec." -- Spell for 10 seconds
L.over = "%s terminé" -- Spell Over
L.removed = "%s enlevé" -- Spell Removed
L.removed_from = "%s enlevé de %s" -- Spell removed from Player
L.removed_by = "%s enlevé par %s" -- Spell removed by Player
L.removed_after = "%s enlevé en %.1fs" -- "Spell removed after 1.1s" (s = seconds)
L.incoming = "Arrivée |2 %s" -- Spell Incoming
L.interrupted = "%s interrompu" -- Spell Interrupted
L.interrupted_by = "%s interrompu par %s" -- Spell interrupted by Player
L.interruptible = "Interruptible" -- when a spell is interruptible
L.no = "Sans %s" -- No Spell
L.intermission = "Intervalle"
L.intermission_over = "Intervalle terminée"
L.percent = "%d%% - %s" -- 20% - Spell
L.cancelled = "%s annulé" -- Spell Cancelled
L.you_die = "Vous êtes mort" -- You will die
L.you_die_sec = "Vous mourrez dans %d sec." -- "You die in 15 sec" (sec = seconds)
-- On some encounters, you know you've already won, but victory is delayed
-- For example: Boss stuns everyone for 10 seconds > yells some things > runs away > victory message
-- We want to create an "RP" timer for people to know when they win
--L.you_win = "You win"
L.next_ability = "Prochaine compétence" -- We don't know what ability will be next, we only know when it will happen (showing a bar)
L.boss_landing = "%s atterri" -- "NPC_NAME is landing" Used when a flying NPC/dragon/boss is landing
L.landing = "Aterrissage" -- Used when a flying NPC/dragon/boss is landing
L.flying_available = "Vous pouvez maintenant voler"
L.bosses_too_close = "Bosses trop près" -- When 2 or more bosses are too close to each other, buffing each other with a shield, extra damage, etc.
L.keep_moving = "Rester en déplacement" -- An ability that forces you to keep moving or you will take damage
L.stand_still = "Ne pas bouger" -- An ability that forces you to stand still or you will take damage
L.safe_to_stop = "En sécurité pour s'arrêter" -- When an ability that forces you to keep moving fades from you, allowing you to stop moving
L.safe_to_move = "En sécurité pour se déplacer" -- When an ability to forces you to stand still fades from you, allowing you to move again
L.safe = "Sûr" -- You are safe from a bad ability
L.unsafe = "Dangereux" -- You are unsafe (in danger) of a bad ability

-- Add related
L.add_spawned = "Add est apparu" -- singular
L.adds_spawned = "Adds sont apparus" -- plural
L.adds_spawned_count = "%d |4add est apparu:adds sont apparus;" -- 1 add spawned / 2 adds spawned
L.add_spawning = "Add en train d'apparaître" -- singular
L.adds_spawning = "Adds en train d'apparaître" -- plural
L.add_incoming = "Add en approche" -- singular
L.adds_incoming = "Adds en approche" -- plural
L.spawned = "%s est apparu"
L.spawning = "%s en train d'apparaître"
L.next_add = "Prochain add"
L.add_killed = "Add tué (%d/%d)"
L.add_remaining = "Add tué, il en reste %d"
L.add = "Add"
L.adds = "Adds"
L.big_add = "Gros add" -- singular
L.big_adds = "Gros adds" -- plural
L.small_add = "Petit add" -- singular
L.small_adds = "Petits adds" -- plural
L.eat_adds = "Manger les Adds" -- When a boss is going to eat/consume any adds remaining to empower/heal itself. Usually this is a timer. You have to kill all adds in X seconds or they will be eaten.

-- Mob related
L.killed = "%s tué"
L.mob_killed = "%s tué (%d/%d)"
L.mob_remaining = "%s tué, il en reste %d"

-- NPCs for follower dungeons
L.garrick = "Capitaine Garrick" -- AI paladin tank (NPC 209057)
L.garrick_short = "*Garrick"
L.meredy = "Mérédie Chassebel" -- AI mage dps (NPC 209059)
L.meredy_short = "*Mérédie"
L.shuja = "Shuja Hache-Sinistre" -- AI shaman dps (NPC 214390)
L.shuja_short = "*Shuja"
L.crenna = "Crenna Fille-de-la-Terre" -- AI druid healer (NPC 209072)
L.crenna_short = "*Crenna"
L.austin = "Austin Huxworth" -- AI hunter dps (NPC 209065)
L.austin_short = "*Austin"
L.breka = "Seigneur de guerre Breka Hache-Sinistre" -- AI warrior tank (NPC 215517)
L.breka_short = "*Breka"
L.henry = "Henry Garrick" -- AI priest healer (NPC 215011)
L.henry_short = "*Henry"

-- Localizers note:
-- The default mod:Berserk(600) uses spell ID 26662 to get the Berserk name
L.custom_start = "%s engagé - %s dans %d min."
L.custom_start_s = "%s engagé - %s dans %d sec."
L.custom_end = "%s devient %s"
L.custom_min = "%s dans %d min."
L.custom_sec = "%s dans %d sec."

L.focus_only = "|cffff0000Alertes de la cible de focalisation uniquement.|r "
L.trash = "Trash"
L.affixes = "Affixes" -- Seasonal affixes for raids and mythic+ dungeons

-- GUI boss dropdown for cast counters
-- Cast counters are the numbers you see next to spell names that keep increasing e.g. "Bad Spell (3)" <-- that number
-- This dropdown option will let you choose when that number should reset back to 1
L.counter_reset_name = "%s compteur d'incantation" -- SPELL_NAME cast counter
L.counter_reset_desc = "Choisissez quand réinitialiser le compteur."
L.reset_casts = "Se réinitialise toutes les %d incantations" -- Reset every 3 casts
L.reset_stages = "Se réinitialise sur les changements de phase"
L.reset_casts_and_stages = "Se réinitialise toutes les %d incantations et en changement de phase"
L.reset_never = "Ne se réinitialise pas"

-- Common raid marking locale
L.marker = "Marquage %s"
L.marker_player_desc = "Marque les joueurs affectés par %s avec %s. Nécessite d'être assistant ou chef de raid." -- Mark players affected by 'SPELL_NAME' with SKULL_ICON
L.marker_npc_desc = "Marque %s avec %s. Nécessite d'être assistant ou chef de raid." -- Mark NPC_NAME with SKULL_ICON
L.marker_npc_aura_desc = "Marque les PNJ affectés par '%s' avec %s. Nécessite d'être assistant ou chef de raid." -- Mark NPCs affected by 'SPELL_NAME' with SKULL_ICON
L.disabled = "Désactivé"
L.none = "Aucun"
L.markers = "Marqueurs" -- Plural of marker

-- Ability where two players have to move close to each other
L.link = "Lien"
L.link_with = (female and "Liée" or "Lié") .." avec %s"
L.link_with_icon = (female and "Liée" or "Lié") .." avec |T13700%d:0|t%s"
L.link_with_rticon = "{rt%d}".. (female and "Liée" or "Lié") .." avec %s"
L.link_both = "%s et %s sont liés"
L.link_both_icon = "|T13700%d:0|t%s et |T13700%d:0|t%s sont liés"
L.link_removed = "Lien enlevé"
L.link_say_option_name = "Répète '".. (female and "Liée" or "Lié") .."' dans le canal dire"
L.link_say_option_desc = "Répète le message dans le canal de discussion en disant avec qui vous êtes liés."

-- Abbreviated numbers
L.amount_one = "%dMd" -- Billions 1,000,000,000
L.amount_two = "%dM" -- Millions 1,000,000
L.amount_three = "%dk" -- Thousands 1,000
L.seconds = "%.1fs" -- 1.1 seconds

-- Directions
L.top = "En haut"
L.top_right = "En haut à droite"
L.top_left = "En haut à gauche"
L.up = "En haut"
L.middle = "Au milieu"
L.down = "En bas"
L.bottom = "En bas"
L.bottom_right = "En bas à droite"
L.bottom_left = "En bas à gauche"
L.left = "À gauche"
L.right = "À droite"
L.north = "Nord"
L.north_east = "Nord-est"
L.east = "Est"
L.south_east = "Sud-est"
L.south = "Sud"
L.south_west = "Sud-ouest"
L.west = "Ouest"
L.north_west = "Nord-ouest"

-- Sizes
L.small = "Petit"
L.medium = "Moyen"
L.large = "Large"

-- Schools
L.fire = "Feu"
L.frost = "Givre"
L.shadow = "Ombre"
L.nature = "Nature"
L.arcane = "Arcanes"

-- Autotalk
L.autotalk = "Interaction automatique avec un PNJ"
L.autotalk_boss_desc = "Sélectionne automatiquement le dialogue avec le PNJ qui lance la rencontre."
L.autotalk_generic_desc = "Sélectionne automatiquement le dialogue avec le PNJ qui vous fait progresser à la prochaine étape du donjon."
L.autotalk_notice = "Interaction automatique avec le PNJ %s."

-- Auto Player Choice
L.autoPlayerChoice = "Choix automatique du joueur"
L.autoPlayerChoice_delve_power_desc = "Choisit automatiquement les améliorations lorsqu'elles sont récupérées sur les créatures dans le Gouffre."
L.autoPlayerChoice_notice = "Choix automatique : %s"

-- GUI notes
L.intermissionOnly = "Seulement l'intervalle"
L.stage1Only = "Seulement la phase 1"
L.stage2Only = "Seulement la phase 2"
L.stage3Only = "Seulement la phase 3"

-- GUI notes for renames
L.generalNote = "Ceci est le texte qui sera généralement utilisé"
L.timerNote = "Ce texte sera utilisé pour les CàR"
L.castTimerNote = "Ce texte ne sera utilisé que pour les CàR d'incantation"
L.messageCastOverNote = "Ce texte sera utilisé pour afficher un message à la fin de l'incantation"
L.messageCastStartNote = "Ce texte sera utilisé pour afficher un message au début de l'incantation"
L.messageBeforeCastStartNote = "Ce texte sera utilisé pour afficher un message avant le début de l'incantation"
L.messageDuringCastNote = "Ce texte sera utilisé pour afficher des messages pendant l'incantation"
L.messageNote = "Ce texte sera utilisé pour les messages"
L.messageOnYouNote = "Le message affiché lorsque la technique vous cible"
L.messageOnOtherNote = "Ce message sera affiché lorsque la technique cible d'autres personnes"
L.messageTauntNowNote = "Ce message sera affiché si vous êtes le tank, et que vous devez provoquer"
L.messageSpecificHealth = "Le message affiché lorsque le boss est à %d%% de vie"
L.timerOnYouNote = "Le texte affiché dans le CàR lorsque la technique vous cible"
L.mythicOnlyNote = "Ce texte ne sera utilisé que pour le Mythique"
L.otherDifficultiesNote = "Ce texte sera utilisé pour toutes les autres difficultés"

-- GUI notes for debuffs
L.debuffFailureNote = "Cet affaiblissement vous sera appliqué si vous échouez"
L.debuffFailureMoveFromExplosionNote = "Cet affaiblissement vous sera appliqué si vous ne vous écartez pas de l'explosion"
L.debuffFailureInterruptNote = "Cet affaiblissement s'appliquera à vous si vous échouez à interrompre l'incantation de |cFFFFFFFF%s|r" -- This debuff will apply to you if you fail to interrupt the cast of SPELL_NAME
L.debuffFailureMoveFromCastNote = "Cet affaiblissement s'appliquera à vous si vous échouez à bouger hors de l'incantation |cFFFFFFFF%s|r" -- This debuff will apply to you if you fail to move out of the SPELL_NAME cast
L.debuffFailureGroupSoakNote = "Cet affaiblissement s'appliquera à vous si votre groupe échoue à absorber |cFFFFFFFF%s|r" -- This debuff will apply to you if your group fails to soak SPELL_NAME
L.debuffFailureSafeZoneNote = "Cet affaiblissement s'appliquera à vous si vous ne vous tenez pas dans la zone sûre"
L.debuffHitByOtherPlayerNote = "Cet affaiblissement s'appliquera à vous si vous touchez un autre joueur avec |cFFFFFFFF%s|r" -- This debuff will apply to you if you are hit by another player's SPELL_NAME
L.debuffTargetedNote = "Cet affaiblissement s'appliquera à vous si vous êtes ciblé par |cFFFFFFFF%s|r" -- This debuff will apply to you if you are being targeted for SPELL_NAME
L.preDebuffNote = "Ceci est le pré-affaiblissement, avant que le principal ne s'applique à vous"
L.mainDebuffNote = "Ceci est l'affaiblissement principal qui s'applique à vous"
L.postDebuffNote = "Cet affaiblissement vous sera appliqué après que |cFFFFFFFF%s|r expire" -- This debuff will apply to you after OTHER_DEBUFF expires
L.debuffUnderYouNote = "Cet affaiblissement vous sera appliqué si vous vous tenez à un mauvais endroit" -- Usually when a player is standing in a pool of something bad, a debuff will apply to them
L.debuffDotAfterCastNote = "Cet affaiblissement est le dégâts sur la durée de l'incantation |cFFFFFFFF%s|r" -- This debuff is a damage over time effect after the SPELL_NAME cast
L.debuffPossibleAfterCastNote = "Cet affaiblissement peut s'appliquer à vous après l'incantation de |cFFFFFFFF%s|r" -- This debuff might apply to you after the SPELL_NAME cast
L.debuffTankAfterCastNote = "Cet affaiblissement s'appliquera au tank après l'incantation de |cFFFFFFFF%s|r" -- This debuff will apply to the tank after the SPELL_NAME cast
L.debuffGroupAfterCastNote = "cet affaiblissement s'appliquera à tout le groupe après l'incantation de |cFFFFFFFF%s|r" -- This debuff will apply to the entire group after the SPELL_NAME cast
L.debuffWalkIntoObjectNote = "Cet affaiblissement vous sera appliqué si vous marchez dans le sort |cFFFFFFFF%s|r" -- This debuff will apply to you if you purposely walk into the OBJECT_NAME (e.g. trap, mine, bomb)
L.debuffHitByCastNote = "cet affaiblissement s'appliquera à vous si vous êtes ciblé par l'incantation de |cFFFFFFFF%s|r" -- This debuff will apply to you if you are hit by the SPELL_NAME cast
L.debuffAddsCast = "Cet affaiblissement vous sera appliqué par |cFFFFFFFF%s|r" -- This debuff is applied to you by NPC_NAME
L.debuffPickupNote = "Cet affaiblissement s'appliquera à vous si vous ramassez |cFFFFFFFF%s|r" -- This debuff will apply to you if you pick up the OBJECT_NAME

-- Common ability name replacements A-Z
L.arrow = "Flèche" -- Any type of ability that looks like an arrow, or has "arrow" in the name. Like an archer's arrow.
L.arrows = "Flèches" -- Plural of L.arrow
L.ball = "Boule" -- A ball, like a football, basketball, etc
L.balls = "Boules" -- Plural of L.ball
L.beam = "Rayon" -- Similar to "Laser" (a beam from boss to player/boss to area) but can be used to better describe certain abilities that don't look like a Laser
L.beams = "Rayons" -- Plural of L.beam
L.blind = "Cécité" -- Any ability that blinds or disorientates you. Usually an ability a boss casts and you need to turn away from the boss or it will blind you.
L.blood = "Sang" -- Short for any ability with the name "Blood" in it e.g. "Blood Infusion" (1293969) or "Blood Hunter" (1225274)
L.bomb = "Bombe" -- Used for debuffs that make players explode
L.bombs = "Bombes" -- Plural of L.bomb
L.bouncing_ball = "Balle rebondissante" -- A ball, but it bounces, usually you need to prevent it touching the ground so it bounces to a different location
L.bouncing_balls = "Balles rebondissantes" -- Plural of L.bouncing_ball
L.breath = "Souffle" -- When a boss breathes fire/frost/etc on to a player or the raid e.g. a Dragon breathing fire on everyone
L.chakram = "Chakram" -- Short for any ability with the name "Chakram" in it e.g. "Wind Chakram" (1258152) or "Solar Chakram" (186046)
L.charge = "Charge" -- When a boss selects a new target and charges at it quickly, in the same way someone playing a warrior can charge at a target
L.dodge = "Esquive" -- When you need to continually run around to dodge abilities, like missiles landing on the ground under you
L.enrage = "Enrager" -- Any enrage buff that can be removed by players using abilities like Soothe (Druid), Tranquilizing Shot (Hunter) and Shiv (Rogue)
L.explosion = "Explosion" -- When the explosion from a bomb-like ability will occur
L.explosions = "Explosions" -- Plural of L.explosion
L.fear = "Peur" -- Similar to a warlock or priest ability, when a boss casts a fear on a player or multiple players, that makes them run around out of control
L.fixate = "Fixé" -- Used when a boss or add is chasing/fixated on a player
L.fixates = "Fixés" -- Plural of L.fixate
L.frontal = "Frontal" -- Usually a bad Area-of-Effect ability cast by the boss in front of them
L.frontal_cone = "Cône Devant" -- Usually a bad Area-of-Effect ability cast by the boss in a cone/triangle/pizza shape in front of them, don't stand in front of the boss!
L.full_energy = "Énergie pleine" -- When a boss reaches full/maximum energy, usually the boss will cast something big and powerful when this happens
L.grip = "Poigne" -- When a boss grapples a player towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense
L.grips = "Poignes" -- Plural of L.grip
L.group_damage = "Dégâts sur le groupe" -- Any ability that causes damage to every player in the 5 player group
L.health_drain = "Drain de santé" -- Any ability that drains health from the player
L.immune = "Insensible" -- When a boss becomes immune to all damage and you can no longer hurt it
L.knockback = "Repoussement" -- Used when an ability knocks players away from a certain point, like a "smash" type ability that knocks you back 10 meters
L.knockbacks = "Repoussements" -- Plural of L.knockback
L.laser = "Laser" -- Used for abilities that act like a laser. Usually from the boss to a player, or, from the boss to a specific area
L.lasers = "Lasers" -- Plural of L.laser
L.leap = "Bond" -- When a boss leaps through the air from one location to another location, or from a location to a player, etc
L.madness = "Folie" -- Any ability that contains the word "Madness" in it e.g. "Rift Madness" (1264756) or "Burning Madness" (307013)
L.mark = "Marque" -- Short name for abilities with "Mark" in the name, for example "Mark of Death" or "Toxic Mark" or "Mark of Frost" etc.
L.marks = "Marques" -- Plural of L.mark
L.meteor = "Météore" -- This one will probably only ever be used for actual meteors
L.miasma = "Miasme" -- Any ability that contains the word "Miasma" in it e.g. "Consuming Miasma" (1257087) or "Black Miasma" (1275059)
L.mind_control = "Contrôle mental" -- Any kind of Mind Control ability, where a player loses control of their character
L.mind_control_short = "CM" -- Short version of Mind Control, mainly for bars
L.missile = "Missile" -- Short for any ability with the name "Missile" in it e.g. "Fey Missile" (188046) or "Water Missile" (68250)
L.missiles = "Missiles" -- Plural of L.missile
L.orb = "Orbe" -- A ball/sphere object usually moving and you need to avoid it
L.orbs = "Orbes" -- Plural of L.orb
L.parasite = "Parasite" -- Any ability where a parasite is involved e.g. "Parasitic Infection", "Parasitic Growth", etc
L.parasites = "Parasites" -- Plural of L.parasite
L.pool = "Flaque" -- A pool or puddle on the ground, usually something bad that you should avoid standing in
L.pools = "Flaques" -- Plural of L.pool
L.portal = "Portail" -- A portal somewhere, usually leading to a different location
L.portals = "Portails" -- Plural of L.portal
L.pull_in = "Attraction" -- An ability that pulls you in towards the boss against your will
L.pushback = "Repousse en continu" -- Used when an ability slowly and continually pushes a player away, like winds gradually pushing you away over time
L.quills = "Plumes" -- Short for any ability with the name "Quills" in it e.g. "Searing Quills" (159382) or "Infused Quills" (1242260)
L.raid_damage = "Dégâts sur le raid" -- Any ability that causes damage to every player in the raid
L.rift = "Faille" -- Can be used in a similar way as a portal e.g. "Time Rift" but can also be used as a debuff/pool underneath you that you need to run through to remove/despawn it e.g. "Dread Rift"
L.rifts = "Failles" -- Plural of L.rift
L.roar = "Cri" -- When a boss opens their mouth to let out a loud roar, sometimes used to inflict damage on the raid
L.rooted = "Immobilisé" -- Any ability that roots you in place, preventing you from moving
L.silence = "Silence" -- Any ability that silences a player, preventing their spells being cast
L.smash = "Choc" -- Short for any ability with the name "smash" in it e.g. "Darkrift Smash" or "Seismic Smash" or "Arcing Smash"
L.soak = "Soak" -- Abilities you have to stand in on purpose to soak the damage, like a sponge soaks water. Commonly for abilities that split damage between everyone standing in them.
L.soaks = "Soaks" -- Plural of L.soak
L.spell_reflection = "Renvoi de sort" -- Any ability that reflects spells
L.spike = "Pointe" -- Short for any ability with the name "spike" in it e.g. "Glacial Spike" or "Fel Spike" or "Volatile Spike"
L.spikes = "Pointes" -- Plural of L.spike
L.spirit = "Esprit" -- Sometimes a boss will summon spirits, similar to ghosts, but not exactly, although you might have the same word for both. e.g. "Spirits of X" or "Wild Spirits"
L.spirits = "Esprits" -- Plural of L.spirit
L.spread = "Écartez-vous" -- An ability that forces you to spread out away from other players, or you might damage them
L.stomp = "Piétinement" -- Short for any ability with the name "Stomp" in it e.g. "Cryostomp" (1261847) or "Powerful Stomp" (296691)
L.stunned = "Étourdi" -- When a boss becomes stunned and cannot cast abilities or move
L.teleport = "Téléportation" -- A boss/add/etc teleported somewhere
L.tentacle = "Tentacule" -- Used for bosses that summon tentacles
L.tentacles = "Tentacules" -- Plural of L.tentacle
L.tomb = "Tombeau" -- Used for abilities that trap a player inside a tomb e.g. "Frost Tomb" (42672) or "Silken Tomb" (439825)
L.tombs = "Tombeaux" -- Plural of L.tomb
L.tornado = "Tornade" -- 'A tornado is a violently rotating column of air that is in contact with both the surface of the Earth and a cloud' - Wikipedia
L.tornadoes = "Tornades" -- Plural of L.tornado
L.totem = "Totem" -- A totem, usually summoned by a boss, the same thing that shamans summon
L.totems = "Totems" -- Plural of L.totem
L.traps = "Pièges" -- Used for abilities that act like traps on the floor e.g. move into it and something bad happens like you die, or are rooted, etc.
L.vines = "Lianes" -- Short for any ability with the name "Vines" in it e.g. "Festering Vines" (1222088) or "Choking Vines" (238593)
L.waves = "Vagues" -- Multiple waves of a bad ability coming from a boss, like waves in the ocean
L.weakened = "Affaibli" -- When a boss becomes weakened and sometimes takes extra damage, usually the "hit all your cooldowns" part of the fight
L.web = "Toile" -- A spider web, e.g. "Web Wrap" (28622) or "Sticky Web" (446349)
L.webs = "Toiles" -- Plural of L.web
L.whelp = "Dragonnet" -- Short for Whelpling, a baby dragonkin (Dragon Whelp)
L.whelps = "Dragonnets" -- Plural of L.whelp
L.winds = "Vents" -- Short for any ability with the name "Winds" in it e.g. "Winds of Change" (381517)

-- Absorb / Shield related spell renames
L.absorb = "Absorbe" -- Used for shield-like abilities that absorb damage or healing
L.heal_absorb = "Soins absorbés" -- Used for shield-like abilities that absorb healing only
L.heal_absorbs = "Soins absorbés" -- Plural of L.heal_absorb
L.break_shield = "Casser le bouclier" -- When you need to do something to break an absorb shield on the boss.
L.break_shields = "Casser les boucliers" -- Plural of L.break_shield
L.shield = "Bouclier" -- Abilities that absorb damage/healing creating a "shield" around the boss/player e.g. "Shield on boss" or "Shield remaining"

-- Debuff-related spell renames
L.debuff = "Affaiblissement"
L.debuffs = "Affaiblissements" -- Plural of L.debuff
L.fire_debuffs = "Affaiblissements de feu"

-- Dispel-related spell renames
L.curse = "Malédiction" -- Any curse-type dispellable debuff, or debuffs called "Curse of XYZ", etc.
L.curses = "Malédictions" -- Plural of L.curse
L.disease = "Maladie" -- Any disease-type dispellable debuff, or debuffs called "Disease of XYZ", etc.
L.dispel = "Dissipation" -- General term for any debuff that is dispellable
L.dispels = "Dissipations" -- Plural of L.dispel
L.dispel_boss = "Purge Boss" -- When the boss gains a buff (magic or enrage) that you need to dispel
L.poison = "Poison" -- Any poison-type dispellable debuff, or debuffs called "Poison of XYZ", etc.
L.bleed = "Saignement" -- Any bleed-type debuff
L.bleeds = "Saignements" -- Plural of L.bleed

-- Clearing-related spell renames (when you get a buff that allows you to clear/cleanse/remove other objects in the world, like pools on the ground, traps, or bombs)
L.clear_bombs = "Nettoyer les bombes"
L.clear_pools = "Nettoyer les flaques"

-- Interrupt-related spell renames
L.interrupts = "Interruptions" -- General term used when a player needs to interrupt a spell being cast
L.kick = "Cut" -- General term used when a player needs to interrupt a spell being cast, named after spell "Kick" (1766) from the Rogue class
L.kicks = "Cuts" -- Plural of L.kick

-- Tank-related spell renames
L.tank_bomb = "Bombe Tank" -- Similar to L.bomb but only applies to tanks
L.tank_combo = "Combo Tank" -- Used for tank swap mechanics where the boss casts a sequence of tank buster attacks
L.tank_debuff = "Debuff Tank" -- Used for debuffs that only apply to tanks, usually an indicator that you need to taunt
L.tank_frontal = "Frontal Tank" -- Similar to L.frontal_cone but only applies to tanks
L.tank_hit = "Coup sur Tank" -- An attack that will only target the tank, usually a spell that does a lot of heavy damage to the tank
L.tank_knockback = "Repoussement du Tank" -- Similar to L.knockback but only applies to tanks
L.tank_soak = "Tank Soak" -- Similar to L.soak but only applies to tanks
L.tank_grip = "Poigne du Tank" -- When a boss grapples the tank towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense

-- Aura Sections
L.important = "Important" -- High priority debuffs
L.achievement = "Haut fait : \"%s\"" -- Debuff related to an achievement
L.damage = "Dégâts" -- Debuff is just damage
L.failed = "Échoué" -- Debuff indicates a mechanics failure
