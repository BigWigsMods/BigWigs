local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs: Common", "ptBR")
if not L then return end

-- Prototype.lua common words
L.you = "%s em VOCÊ"
L.you_icon = "%s em |T13700%d:0|tVOCÊ"
L.underyou = "%s debaixo de VOCÊ"
L.aboveyou = "%s acima de VOCÊ"
L.other = "%s: %s"
L.onboss = "%s no CHEFE"
L.buff_boss = "Buff no CHEFE: %s"
L.buff_other = "Buff no %s: %s"
L.magic_buff_boss = "Buff mágico no CHEFE: %s" -- Magic buff on BOSS: SPELL_NAME
L.magic_buff_other = "Buff mágico em %s: %s" -- Magic buff on NPC_NAME: SPELL_NAME
L.on = "%s em %s"
L.stack = "%dx %s em %s" -- "5x SPELL_NAME on PLAYER_OR_NPC" showing how many stacks of a buff/debuff are on a player or NPC
L.stackyou = "%dx %s em VOCÊ" -- "5x SPELL_NAME on YOU" showing how many stacks of a buff/debuff are on you
L.stackboss = "%dx %s no BOSS" -- "5x SPELL_NAME on BOSS" showing how many stacks of a buff/debuff are on the boss
L.stack_gained = "Ganhou %dx" -- "Gained 5x" for situations where we show how many stacks of a buff were gained since last time a message showed
L.cast = "<Conjurando %s>"
L.casting = "Conjurando: %s"
L.soon = "%s em breve"
L.count = "%s (%d)"
L.count_amount = "%s (%d/%d)"
L.count_icon = "%s (%d|T13700%d:0|t)"
L.count_rticon = "%s (%d{rt%d})"
L.rticon = "%s ({rt%d})"
L.near = "%s perto de VOCÊ"
L.on_group = "%s no GRUPO" -- spell on group
L.boss = "CHEFE"
L.plus = "%s + %s" -- Spell 1 + Spell 2
L.extra = "%s (%s)" -- SPELL_NAME (short spell name or extra information)

L.phase = "Fase %d"
L.stage = "Estágio %d"
L.wave = "Onda %d" -- e.g. "Wave 1" (Waves of adds)
L.wave_count = "Onda %d de %d" -- Wave 1 of 3 (Usually waves of adds)
L.normal = "Modo normal"
L.heroic = "Modo heroico"
L.mythic = "Modo mítico"
L.hard = "Modo difícil"
L.active = "Ativo" -- When a boss becomes active, after speech finishes
L.ready = "Pronto" -- When a player is ready to do something
L.dead = "Morto" -- When a player is dead
L.general = "Geral" -- General settings, i.e. things that apply to normal, heroic and mythic mode.
L.health = "Vida" -- The health of an NPC
L.health_percent = "%d%% de Vida" -- "10% Health" The health percentage of an NPC
L.energy = "Energia"
L.energy_percent = "Energia em %d%%" -- "80% Energy" The energy percentage of an NPC
L.door_open = "Porta Aberta" -- When a door is open, usually after a speech from an NPC
L.gate_open = "Portão Aberto" -- When a gate is open, usually after a speech from an NPC
L.threat = "Ameaça"

L.remaining = "%d restantes" -- 5 remaining
L.duration = "%s durante %s seg" -- Spell for 10 seconds
L.over = "%s acabou" -- Spell Over
L.removed = "%s removido" -- Spell Removed
L.removed_from = "%s removido de %s" -- Spell removed from Player
L.removed_by = "%s removido por %s" -- Spell removed by Player
L.removed_after = "%s removido depois de %.1fs" -- "Spell removed after 1.1s" (s = seconds)
L.incoming = "%s a caminho" -- Spell Incoming
L.interrupted = "%s interrompido" -- Spell Interrupted
L.interrupted_by = "%s interrompido por %s" -- Spell interrupted by Player
L.interruptible = "Interrompível" -- when a spell is interruptible
L.no = "Sem %s" -- No Spell
L.intermission = "Intervalo"
--L.intermission_over = "Intermission over"
L.percent = "%d%% - %s" -- 20% - Spell
L.cancelled = "%s Cancelado" -- Spell Cancelled
L.you_die = "Você morrerá" -- You will die
L.you_die_sec = "Você morrerá em %d seg" -- "You die in 15 sec" (sec = seconds)
-- On some encounters, you know you've already won, but victory is delayed
-- For example: Boss stuns everyone for 10 seconds > yells some things > runs away > victory message
-- We want to create an "RP" timer for people to know when they win
--L.you_win = "You win"
L.next_ability = "Próxima Habilidade" -- We don't know what ability will be next, we only know when it will happen (showing a bar)
L.boss_landing = "%s está pousando" -- "NPC_NAME is landing" Used when a flying NPC/dragon/boss is landing
L.landing = "Pousando" -- Used when a flying NPC/dragon/boss is landing
L.flying_available = "Pode voar agora"
L.bosses_too_close = "Chefes muito próximos um do outro" -- When 2 or more bosses are too close to each other, buffing each other with a shield, extra damage, etc.
L.keep_moving = "Continue se movendo" -- An ability that forces you to keep moving or you will take damage
L.stand_still = "Fique parado" -- An ability that forces you to stand still or you will take damage
L.safe_to_stop = "É seguro ficar parado" -- When an ability that forces you to keep moving fades from you, allowing you to stop moving
L.safe_to_move = "É seguro se mover" -- When an ability to forces you to stand still fades from you, allowing you to move again
L.safe = "Seguro" -- You are safe from a bad ability
L.unsafe = "Perigo" -- You are unsafe (in danger) of a bad ability

-- Add related
L.add_spawned = "Add surgiu" -- singular
L.adds_spawned = "Adds surgiram" -- plural
L.adds_spawned_count = "%d |4add surgiu:adds surgiram;" -- 1 add spawned / 2 adds spawned
L.add_spawning = "Add surgindo" -- singular
L.adds_spawning = "Adds surgindo" -- plural
--L.add_incoming = "Add incoming" -- singular
--L.adds_incoming = "Adds incoming" -- plural
L.spawned = "%s surgiu"
L.spawning = "%s Chegando"
L.next_add = "Próximo add"
L.add_killed = "Add morto (%d/%d)"
L.add_remaining = "Add morto, restam %d"
L.add = "Inimigo adicional"
L.adds = "Inimigos adicionais"
L.big_add = "Add Grande" -- singular
L.big_adds = "Adds Grandes" -- plural
L.small_add = "Add Pequeno" -- singular
L.small_adds = "Adds Pequenos" -- plural
--L.eat_adds = "Eat Adds" -- When a boss is going to eat/consume any adds remaining to empower/heal itself. Usually this is a timer. You have to kill all adds in X seconds or they will be eaten.

-- Mob related
L.killed = "%s morto"
L.mob_killed = "%s morto (%d/%d)"
L.mob_remaining = "%s morto, %d restando"

-- NPCs for follower dungeons
L.garrick = "Capitã Garrick" -- AI paladin tank (NPC 209057)
L.garrick_short = "*Garrick"
L.meredy = "Mereida Caçaboa" -- AI mage dps (NPC 209059)
L.meredy_short = "*Mereida"
L.shuja = "Shuya Sinistracha" -- AI shaman dps (NPC 214390)
L.shuja_short = "*Shuya"
L.crenna = "Crenna Filha da Terra" -- AI druid healer (NPC 209072)
L.crenna_short = "*Crenna"
L.austin = "Austin Huxworth" -- AI hunter dps (NPC 209065)
L.austin_short = "*Austin"
L.breka = "Senhora da Guerra Bekka Sinistracha" -- AI warrior tank (NPC 215517)
L.breka_short = "*Bekka"
L.henry = "Henrique Garrick" -- AI priest healer (NPC 215011)
L.henry_short = "*Henrique"

-- Localizers note:
-- The default mod:Berserk(600) uses spell ID 26662 to get the Berserk name
L.custom_start = "%s iniciado - %s em %d min"
L.custom_start_s = "%s iniciado - %s em %d seg"
L.custom_end = "%s começa em %s"
L.custom_min = "%s em %d min"
L.custom_sec = "%s em %d seg"

L.focus_only = "|cffff0000Apenas alertas de focar alvo.|r "
L.trash = "Trash"
L.affixes = "Afixos" -- Seasonal affixes for raids and mythic+ dungeons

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
L.marker = "Marcador %s"
L.marker_player_desc = "Marca jogadores afetados por %s com %s, requer líder ou assistente." -- Mark players affected by 'SPELL_NAME' with SKULL_ICON
L.marker_npc_desc = "Marca %s com %s, requer líder ou assistente." -- Mark NPC_NAME with SKULL_ICON
L.marker_npc_aura_desc = "Marca NPCs afetados por '%s' com %s, requer líder ou assistente." -- Mark NPCs affected by 'SPELL_NAME' with SKULL_ICON
L.disabled = "Desativado"
L.none = "Nenhum"
L.markers = "Marcadores" -- Plural of marker

-- Ability where two players have to move close to each other
L.link = "Vínculo"
L.link_with = "Vínculo com %s"
L.link_with_icon = "Vinculado com |T13700%d:0|t%s"
L.link_with_rticon = "{rt%d}Vinculado com %s"
L.link_both = "%s + %s estão vinculados"
L.link_both_icon = "|T13700%d:0|t%s + |T13700%d:0|t%s estão vinculados"
L.link_removed = "Vínculo removido"
L.link_say_option_name = "Repetir mensagens de 'Vínculo'"
L.link_say_option_desc = "Mensagens no chat que dizem com quem você está vínculado se repetem."

-- Abbreviated numbers
L.amount_one = "%dB" -- Bilhões 1,000,000,000
L.amount_two = "%dM" -- Milhões 1,000,000
L.amount_three = "%dK" -- Milhares 1,000
L.seconds = "%.1fs" -- 1.1 segundos

-- Directions
L.top = "Topo"
L.top_right = "Superior Direito"
L.top_left = "Superior Esquerdo"
L.up = "Cima"
L.middle = "Meio"
L.down = "Baixo"
L.bottom = "Fundo"
L.bottom_right = "Inferior Direito"
L.bottom_left = "Inferior Esquerdo"
L.left = "Esquerda"
L.right = "Direita"
L.north = "Norte"
L.north_east = "Nordeste"
L.east = "Leste"
L.south_east = "Sudeste"
L.south = "Sul"
L.south_west = "Sudoeste"
L.west = "Oeste"
L.north_west = "Noroeste"

-- Sizes
L.small = "Pequeno"
L.medium = "Médio"
L.large = "Grande"

-- Schools
L.fire = "Fogo"
L.frost = "Gelo"
L.shadow = "Sombra"
L.nature = "Natureza"
L.arcane = "Arcano"

-- Autotalk
L.autotalk = "Interação automática com NPC"
L.autotalk_boss_desc = "Seleciona automaticamente as opções de diálogo do NPC que iniciam o encontro com o chefe."
L.autotalk_generic_desc = "Seleciona automaticamente as opções de diálogo do NPC que permitem você progredir para o próximo estágio da masmorra."
L.autotalk_notice = "Interagindo automaticamente com NPC %s."

-- Auto Player Choice
--L.autoPlayerChoice = "Automatic Player Choice"
--L.autoPlayerChoice_delve_power_desc = "Automatically select player powerups when they are dropped by creatures in the Delve."
--L.autoPlayerChoice_notice = "Automatically selecting: %s"

-- GUI notes
L.intermissionOnly = "Somente no Intervalo"
L.stage1Only = "Somente no Estágio 1"
L.stage2Only = "Somente no Estágio 2"
L.stage3Only = "Somente no Estágio 3"

-- GUI notes for renames
L.generalNote = "Este é o texto que será geralmente usado"
L.timerNote = "Este texto será usado para temporizadores"
L.castTimerNote = "Este texto será usado apenas para temporizadores de lançamento"
--L.messageCastOverNote = "This text will be used for showing a message when the cast ends"
--L.messageCastStartNote = "This text will be used for showing a message when the cast starts"
--L.messageBeforeCastStartNote = "This text will be used for showing a message before a cast starts"
--L.messageDuringCastNote = "This text will be used for showing messages during the cast"
L.messageNote = "Este texto será usado para mensagens"
L.messageOnYouNote = "A mensagem exibida quando esta habilidade estiver em você"
--L.messageOnOtherNote = "The message shown when this ability is on other people"
--L.messageTauntNowNote = "The message shown when you're a tank and you need to taunt"
--L.messageSpecificHealth = "The message shown when the boss is at %d%% health"
L.timerOnYouNote = "O texto exibido no temporizador quando esta habilidade estiver em você"
L.mythicOnlyNote = "Este texto será usado apenas no Mítico"
L.otherDifficultiesNote = "Este texto será usado em todas as outras dificuldades"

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
L.arrow = "Flecha" -- Any type of ability that looks like an arrow, or has "arrow" in the name. Like an archer's arrow.
L.arrows = "Flechas" -- Plural of L.arrow
L.ball = "Bola" -- A ball, like a football, basketball, etc
L.balls = "Bolas" -- Plural of L.ball
L.beam = "Feixe" -- Similar to "Laser" (a beam from boss to player/boss to area) but can be used to better describe certain abilities that don't look like a Laser
L.beams = "Feixes" -- Plural of L.beam
L.blind = "Cegar" -- Any ability that blinds or disorientates you. Usually an ability a boss casts and you need to turn away from the boss or it will blind you.
L.blood = "Sangue" -- Short for any ability with the name "Blood" in it e.g. "Blood Infusion" (1293969) or "Blood Hunter" (1225274)
L.bomb = "Bomba" -- Used for debuffs that make players explode
L.bombs = "Bombas" -- Plural of L.bomb
L.bouncing_ball = "Bola Quicante" -- A ball, but it bounces, usually you need to prevent it touching the ground so it bounces to a different location
L.bouncing_balls = "Bolas Quicantes" -- Plural of L.bouncing_ball
L.breath = "Sopro" -- When a boss breathes fire/frost/etc on to a player or the raid e.g. a Dragon breathing fire on everyone
L.chakram = "Chakram" -- Short for any ability with the name "Chakram" in it e.g. "Wind Chakram" (1258152) or "Solar Chakram" (186046)
L.charge = "Investida" -- When a boss selects a new target and charges at it quickly, in the same way someone playing a warrior can charge at a target
L.dodge = "Esquiva" -- When you need to continually run around to dodge abilities, like missiles landing on the ground under you
L.enrage = "Enfurecer" -- Any enrage buff that can be removed by players using abilities like Soothe (Druid), Tranquilizing Shot (Hunter) and Shiv (Rogue)
L.explosion = "Explosão" -- When the explosion from a bomb-like ability will occur
L.explosions = "Explosões" -- Plural of L.explosion
L.fear = "Medo" -- Similar to a warlock or priest ability, when a boss casts a fear on a player or multiple players, that makes them run around out of control
L.fixate = "Fixação" -- Used when a boss or add is chasing/fixated on a player
L.fixates = "Fixados" -- Plural of L.fixate
L.frontal = "Frontal" -- Usually a bad Area-of-Effect ability cast by the boss in front of them
L.frontal_cone = "Cone Frontal" -- Usually a bad Area-of-Effect ability cast by the boss in a cone/triangle/pizza shape in front of them, don't stand in front of the boss!
L.full_energy = "Energia Cheia" -- When a boss reaches full/maximum energy, usually the boss will cast something big and powerful when this happens
L.grip = "Agarrão" -- When a boss grapples a player towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense
L.grips = "Agarrões" -- Plural of L.grip
L.group_damage = "Dano no Grupo" -- Any ability that causes damage to every player in the 5 player group
L.health_drain = "Dreno de Vida" -- Any ability that drains health from the player
L.immune = "Imune" -- When a boss becomes immune to all damage and you can no longer hurt it
L.knockback = "Empurrão" -- Used when an ability knocks players away from a certain point, like a "smash" type ability that knocks you back 10 meters
L.knockbacks = "Empurrões" -- Plural of L.knockback
L.laser = "Laser" -- Used for abilities that act like a laser. Usually from the boss to a player, or, from the boss to a specific area
L.lasers = "Lasers" -- Plural of L.laser
L.leap = "Salto" -- When a boss leaps through the air from one location to another location, or from a location to a player, etc
L.madness = "Loucura" -- Any ability that contains the word "Madness" in it e.g. "Rift Madness" (1264756) or "Burning Madness" (307013)
L.mark = "Marca" -- Short name for abilities with "Mark" in the name, for example "Mark of Death" or "Toxic Mark" or "Mark of Frost" etc.
L.marks = "Marcas" -- Plural of L.mark
L.meteor = "Meteoro" -- This one will probably only ever be used for actual meteors
L.miasma = "Miasma" -- Any ability that contains the word "Miasma" in it e.g. "Consuming Miasma" (1257087) or "Black Miasma" (1275059)
L.mind_control = "Controle Mental" -- Any kind of Mind Control ability, where a player loses control of their character
L.mind_control_short = "CM" -- Short version of Mind Control, mainly for bars
L.missile = "Míssil" -- Short for any ability with the name "Missile" in it e.g. "Fey Missile" (188046) or "Water Missile" (68250)
L.missiles = "Mísseis" -- Plural of L.missile
L.orb = "Orbe" -- A ball/sphere object usually moving and you need to avoid it
L.orbs = "Orbes" -- Plural of L.orb
L.parasite = "Parasita" -- Any ability where a parasite is involved e.g. "Parasitic Infection", "Parasitic Growth", etc
L.parasites = "Parasitas" -- Plural of L.parasite
L.pool = "Poça" -- A pool or puddle on the ground, usually something bad that you should avoid standing in
L.pools = "Poças" -- Plural of L.pool
L.portal = "Portal" -- A portal somewhere, usually leading to a different location
L.portals = "Portais" -- Plural of L.portal
L.pull_in = "Arrastar para Perto" -- An ability that pulls you in towards the boss against your will
L.pushback = "Repulsão" -- Used when an ability slowly and continually pushes a player away, like winds gradually pushing you away over time
L.quills = "Cálamos" -- Short for any ability with the name "Quills" in it e.g. "Searing Quills" (159382) or "Infused Quills" (1242260)
L.raid_damage = "Dano na Raid" -- Any ability that causes damage to every player in the raid
L.rift = "Fenda" -- Can be used in a similar way as a portal e.g. "Time Rift" but can also be used as a debuff/pool underneath you that you need to run through to remove/despawn it e.g. "Dread Rift"
L.rifts = "Fendas" -- Plural of L.rift
L.roar = "Rugido" -- When a boss opens their mouth to let out a loud roar, sometimes used to inflict damage on the raid
L.rooted = "Enraizado" -- Any ability that roots you in place, preventing you from moving
L.silence = "Silêncio" -- Any ability that silences a player, preventing their spells being cast
L.smash = "Esmagamento" -- Short for any ability with the name "smash" in it e.g. "Darkrift Smash" or "Seismic Smash" or "Arcing Smash"
L.soak = "Soak" -- Abilities you have to stand in on purpose to soak the damage, like a sponge soaks water. Commonly for abilities that split damage between everyone standing in them.
L.soaks = "Soaks" -- Plural of L.soak
L.spell_reflection = "Reflexão de Feitiço" -- Any ability that reflects spells
L.spike = "Espinho" -- Short for any ability with the name "spike" in it e.g. "Glacial Spike" or "Fel Spike" or "Volatile Spike"
L.spikes = "Espinhos" -- Plural of L.spike
L.spirit = "Espírito" -- Sometimes a boss will summon spirits, similar to ghosts, but not exactly, although you might have the same word for both. e.g. "Spirits of X" or "Wild Spirits"
L.spirits = "Espíritos" -- Plural of L.spirit
L.spread = "Espalhar" -- An ability that forces you to spread out away from other players, or you might damage them
L.stomp = "Pisada" -- Short for any ability with the name "Stomp" in it e.g. "Cryostomp" (1261847) or "Powerful Stomp" (296691)
L.stunned = "Atordoado" -- When a boss becomes stunned and cannot cast abilities or move
L.teleport = "Teleporte" -- A boss/add/etc teleported somewhere
L.tentacle = "Tentáculo" -- Used for bosses that summon tentacles
L.tentacles = "Tentáculos" -- Plural of L.tentacle
L.tomb = "Tumba" -- Used for abilities that trap a player inside a tomb e.g. "Frost Tomb" (42672) or "Silken Tomb" (439825)
L.tombs = "Tumbas" -- Plural of L.tomb
L.tornado = "Tornado" -- 'A tornado is a violently rotating column of air that is in contact with both the surface of the Earth and a cloud' - Wikipedia
L.tornadoes = "Tornados" -- Plural of L.tornado
L.totem = "Totem" -- A totem, usually summoned by a boss, the same thing that shamans summon
L.totems = "Totens" -- Plural of L.totem
L.traps = "Armadilhas" -- Used for abilities that act like traps on the floor e.g. move into it and something bad happens like you die, or are rooted, etc.
L.vines = "Vinhas" -- Short for any ability with the name "Vines" in it e.g. "Festering Vines" (1222088) or "Choking Vines" (238593)
L.waves = "Ondas" -- Multiple waves of a bad ability coming from a boss, like waves in the ocean
L.weakened = "Enfraquecido" -- When a boss becomes weakened and sometimes takes extra damage, usually the "hit all your cooldowns" part of the fight
L.web = "Teia" -- A spider web, e.g. "Web Wrap" (28622) or "Sticky Web" (446349)
L.webs = "Teias" -- Plural of L.web
L.whelp = "Dragonete" -- Short for Whelpling, a baby dragonkin (Dragon Whelp)
L.whelps = "Dragonetes" -- Plural of L.whelp
L.winds = "Ventos" -- Short for any ability with the name "Winds" in it e.g. "Winds of Change" (381517)

-- Absorb / Shield related spell renames
L.absorb = "Absorção" -- Used for shield-like abilities that absorb damage or healing
L.heal_absorb = "Absorção de Cura" -- Used for shield-like abilities that absorb healing only
L.heal_absorbs = "Absorções de Cura" -- Plural of L.heal_absorb
L.break_shield = "Quebrar Escudo" -- When you need to do something to break an absorb shield on the boss.
L.break_shields = "Quebrar Escudos" -- Plural of L.break_shield
L.shield = "Escudo" -- Abilities that absorb damage/healing creating a "shield" around the boss/player e.g. "Shield on boss" or "Shield remaining"

-- Debuff-related spell renames
L.debuff = "Debuff"
L.debuffs = "Debuffs" -- Plural of L.debuff
L.fire_debuffs = "Debuffs de Fogo"

-- Dispel-related spell renames
L.curse = "Maldição" -- Any curse-type dispellable debuff, or debuffs called "Curse of XYZ", etc.
L.curses = "Maldições" -- Plural of L.curse
L.disease = "Doença" -- Any disease-type dispellable debuff, or debuffs called "Disease of XYZ", etc.
L.dispel = "Dissipável" -- General term for any debuff that is dispellable
L.dispels = "Dissipáveis" -- Plural of L.dispel
L.dispel_boss = "Dissipar Chefe" -- When the boss gains a buff (magic or enrage) that you need to dispel
L.poison = "Veneno" -- Any poison-type dispellable debuff, or debuffs called "Poison of XYZ", etc.
L.bleed = "Sangramento" -- Any bleed-type debuff
L.bleeds = "Sangramentos" -- Plural of L.bleed

-- Clearing-related spell renames (when you get a buff that allows you to clear/cleanse/remove other objects in the world, like pools on the ground, traps, or bombs)
L.clear_bombs = "Limpar Bombas"
L.clear_pools = "Limpar Poças"

-- Interrupt-related spell renames
L.interrupts = "Interrupções" -- General term used when a player needs to interrupt a spell being cast
L.kick = "Chute" -- General term used when a player needs to interrupt a spell being cast, named after spell "Kick" (1766) from the Rogue class
L.kicks = "Chutes" -- Plural of L.kick

-- Tank-related spell renames
L.tank_bomb = "Bomba no Tanque" -- Similar to L.bomb but only applies to tanks
L.tank_combo = "Combo de Tanque" -- Used for tank swap mechanics where the boss casts a sequence of tank buster attacks
L.tank_debuff = "Debuff do Tanque" -- Used for debuffs that only apply to tanks, usually an indicator that you need to taunt
L.tank_frontal = "Frontal do Tanque" -- Similar to L.frontal_cone but only applies to tanks
L.tank_hit = "Golpe no Tanque" -- An attack that will only target the tank, usually a spell that does a lot of heavy damage to the tank
L.tank_knockback = "Empurrão no Tanque" -- Similar to L.knockback but only applies to tanks
L.tank_soak = "Soak Tanque" -- Similar to L.soak but only applies to tanks
L.tank_grip = "Agarrão no Tanque" -- When a boss grapples the tank towards them. We use "Grip" because of the Death Knight ability "Death Grip" (49576) but you can use "Grapple" if it makes more sense

-- Aura Sections
L.important = "Importante" -- High priority debuffs
L.achievement = "Conquista: \"%s\"" -- Debuff related to an achievement
L.damage = "Dano" -- Debuff is just damage
L.failed = "Falhou" -- Debuff indicates a mechanics failure
