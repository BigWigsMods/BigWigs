local _, addonTbl = ...
local L = addonTbl.API:NewLocale("BigWigs", "koKR")
if not L then return end

L.tempRenameFeat = "이제 고급 설정(>>)을 열고 |cFF436EEE이름 변경|r 탭을 클릭하여 모든 보스 능력의 이름을 바꿀 수 있습니다."

-- API.lua
L.showAddonBar = "'|cFF436EEE%s|r' 애드온이 '%s' 바를 생성했습니다."
L.requestAddonProfile = "'|cFF436EEE%s|r' 애드온이 방금 |cFF33FF99'%s'|r 프로필에 대해 프로필 내보내기 문자열의 복사본을 생성했습니다."
L.shortMinutesAndSeconds = "%d 분 %d 초" -- 1 Minute 2 Seconds
L.shortSecondsOnly = "%d 초" -- 28 Seconds
L.shortSubTenSeconds = "%.1f 초" -- 3.2 Seconds
L.accept = "수락"
L.cancel = "취소"
L.confirm_profile_swap = "|cFF436EEE\"%s\"|r 애드온이 BigWigs 프로필을 다음 이름의 다른 프로필로 자동 교체하려고 합니다::\n\n|cFF33FF99\"%s\"|r\n\n정말 이 작업을 진행하시겠습니까?"

-- Core.lua
L.berserk = "광폭화"
L.berserk_desc = "보스가 언제 광폭화하는지 바와 시간 경고를 표시합니다."
L.altpower = "보조 자원 표시"
L.altpower_desc = "보조 자원 창을 표시합니다. 이 창은 파티/공격대원의 보조 자원 수치를 보여줍니다."
L.infobox = "정보 상자"
L.infobox_desc = "보스 전투와 관련된 정보를 담은 상자를 표시합니다."
L.stages = "단계"
L.stages_desc = "단계 변경 경고, 단계 지속 시간 타이머 바 등 보스 전투의 다양한 단계와 관련된 기능을 활성화합니다."
L.warmup = "준비"
L.warmup_desc = "보스와의 전투가 시작되기까지의 시간입니다."
L.proximity = "근접 디스플레이"
L.proximity_desc = "이 전투에 적합한 경우 근접 창을 표시하여, 플레이어와 너무 가까이 있는 플레이어를 나열합니다."
L.adds = "추가 몹"
L.adds_desc = "보스 전투 중 소환되는 다양한 추가 몹들과 관련된 기능들을 활성화합니다."
L.health = "체력"
L.health_desc = "보스와의 전투 중 다양한 체력 정보를 표시하는 기능을 활성화합니다."
L.energy = "기력"
L.energy_desc = "보스와의 전투 중 다양한 기력 정보를 표시하는 기능을 활성화합니다."

L.already_registered = "|cffff0000경고:|r |cff00ff00%s|r (|cffffff00%s|r)|1은;는; 이미 BigWigs 내에 모듈로 존재합니다, 하지만 무엇인가 다시 등록하려고 시도했습니다. 이는 일반적으로 몇몇 애드온 업데이터 오류로 인해 애드온 폴더 내에 이 모듈의 사본을 가지고 있다는 것을 의미합니다. 설치된 모든 BigWigs 폴더를 삭제한 후 처음부터 다시 설치하는 것을 권장합니다."

-- Loader / Options.lua
L.okay = "확인"
L.officialRelease = "당신은 BigWigs %s (%s)의 공식 배포 버전을 실행 중입니다."
L.alphaRelease = "당신은 BigWigs %s (%s)의 알파 릴리스 버전을 실행 중입니다."
L.sourceCheckout = "당신은 저장소로부터 직접 가져온 BigWigs %s의 소스를 실행 중입니다."
L.littlewigsOfficialRelease = "당신은 LittleWigs (%s)의 공식 배포 버전을 실행 중입니다."
L.littlewigsAlphaRelease = "당신은 LittleWigs (%s)의 알파 릴리스 버전을 실행 중입니다."
L.littlewigsSourceCheckout = "당신은 저장소로부터 직접 가져온 LittleWigs 의 소스를 실행 중입니다."
L.guildRelease = "당신은 %2$d 버전 공식 애드온을 바탕으로한 길드용 %1$d 버전의 BigWigs를 사용하고 있습니다."
L.getNewRelease = "당신의 BigWigs는 구버전이지만 (/bwv) CurseForge 클라이언트를 사용해 쉽게 업데이트할 수 있습니다. 또는 curseforge.com이나 addons.wago.io에서 직접 업데이트할 수 있습니다."
L.warnTwoReleases = "당신의 BigWigs는 최신 버전보다 2번 앞서 배포된 구버전입니다! 당신의 버전은 오류가 있거나, 기능이 누락됐거나, 완전히 틀린 타이머를 가지고 있을 수 있습니다. 업데이트를 강력히 권장합니다."
L.warnSeveralReleases = "|cffff0000당신의 BigWigs는 최신 버전보다 %d번 앞서 배포된 구버전입니다!! 다른 플레이어와 동기화 문제를 방지하기 위해 업데이트를 강력히 권장합니다!|r"
L.warnOldBase = "당신은 길드 버전의 BigWigs(%d) 를 사용하고 있지만, 당신의 기본 버전 (%d) 은 %d번 뒤처져 있습니다. 문제가 발생할 수 있습니다."

L.tooltipHint = "옵션에 접근하려면 |cffeda55f오른쪽 클릭|r하세요."
L.activeBossModules = "활성화된 보스 모듈:"

L.oldVersionsInGroup = "그룹에 BigWigs의 |cffff0000이전 버전|r을 가진 사람들이 있습니다. 자세한 내용은 /bwv로 확인할 수 있습니다."
L.upToDate = "최신 버전:"
L.outOfDate = "구버전:"
L.dbmUsers = "DBM 사용자:"
L.noBossMod = "보스 모듈 없음:"
L.offline = "오프라인"

L.missingAddOnPopup = "|cFF436EEE%s|r 애드온이 없습니다!"
L.missingAddOnRaidWarning = "|cFF436EEE%s|r 애드온이 없습니다! 이 지역에는 타이머가 표시되지 않습니다!"
L.outOfDateAddOnPopup = "|cFF436EEE%s|r 애드온이 오래되었습니다!"
L.outOfDateAddOnRaidWarning = "|cFF436EEE%s|r 애드온이 오래되었습니다! v%d.%d.%d가 있지만 최신 버전은 v%d.%d.%d입니다!"
L.disabledAddOn = "|cFF436EEE%s|r 애드온이 비활성화 중이므로 타이머를 표시할 수 없습니다."
L.removeAddOn = "'|cFF436EEE%s|r'|1이;가; '|cFF436EEE%s|r'|1으로;로; 대체되었으므로 제거해주세요."
L.outOfDateContentPopup = "경고!\n |cFF436EEE%s|r을 업데이트했지만 기본 |cFF436EEEBigWigs|r 애드온도 업데이트해야 합니다.\n이를 무시하면 기능이 손상될 수 있습니다."
L.outOfDateContentRaidWarning = "|cFF436EEE%s|r이 올바르게 작동하려면 기본 |cFF436EEEBigWigs|r 애드온의 %d 버전이 필요하지만 %d 버전을 사용 중입니다."
L.addOnLoadFailedWithReason = "BigWigs에서 애드온 |cFF436EEE%s|r을 로드하는 데 실패했습니다. 이유는 %q입니다. BigWigs 개발팀에 알려주세요!"
L.addOnLoadFailedUnknownError = "BigWigs에서 애드온 |cFF436EEE%s|r을 로드하는 중 오류가 발생했습니다. BigWigs 개발팀에 알려주세요!"
L.newFeatures = "새로운 BigWigs 기능:"
L.parentheses = "%s (%s)"

L.expansionNames = {
	"오리지널", -- Classic
	"불타는 성전", -- The Burning Crusade
	"리치 왕의 분노", -- Wrath of the Lich King
	"대격변", -- Cataclysm
	"판다리아의 안개", -- Mists of Pandaria
	"드레노어의 전쟁군주", -- Warlords of Draenor
	"군단", -- Legion
	"격전의 아제로스", -- Battle for Azeroth
	"어둠땅", -- Shadowlands
	"용군단", -- Dragonflight
	"내부 전쟁", -- The War Within
	"한밤", -- Midnight
}
--L.forever = "Forever" -- WoW Forever
L.littleWigsExtras = {
	["LittleWigs_Delves"] = "구렁",
	["LittleWigs_CurrentSeason"] = "현재 시즌",
}
L.dayNamesShort = {
	"일요일", -- Sunday
	"월요일", -- Monday
	"화요일", -- Tuesday
	"수요일", -- Wednesday
	"목요일", -- Thursday
	"금요일", -- Friday
	"토요일", -- Saturday
}
L.dayNames = {
	"일요일",
	"월요일",
	"화요일",
	"수요일",
	"목요일",
	"금요일",
	"토요일",
}
L.monthNames = {
	"1월",
	"2월",
	"3월",
	"4월",
	"5월",
	"6월",
	"7월",
	"8월",
	"9월",
	"10월",
	"11월",
	"12월",
}
L.dateFormat = "%s %d %s %d" -- Date format: "Monday 1 January 2025"

-- Media.lua (These are the names of the sounds in the dropdown list in the "sounds" section)
L.Beware = "조심해라 (알갈론)"
L.FlagTaken = "깃발 뺏김 (PvP)"
L.Destruction = "파괴 (킬제덴)"
L.RunAway = "도망쳐라 꼬마야 달아나라 (커다란 나쁜 늑대)"
L.spell_on_you = "BigWigs: 당신에게 주문"
L.spell_under_you = "BigWigs: 발밑에 바닥"
L.simple_no_voice = "심플 (음성 없음)"

-- Options.lua
L.options = "옵션"
L.optionsKey = "ID: %s" -- The ID that messages/bars/options use
L.raidBosses = "공격대 보스"
L.dungeonBosses = "던전 보스"
L.introduction = "BigWigs에 오신 것을 환영합니다! 이곳은 보스들이 자유롭게 돌아다니는 곳입니다. 안전벨트를 착용하시고, 땅콩도 드시면서 여정을 즐겨주세요. BigWigs는 여러분의 아이들을 잡아먹진 않지만, 새로운 보스 공략을 레이드 팀을 위한 7코스 만찬처럼 완벽하게 준비할 수 있도록 도와드립니다."
L.sound = "소리"
L.minimapIcon = "미니맵 아이콘"
L.minimapToggle = "미니맵 아이콘의 표시/숨기기를 전환합니다."
L.compartmentMenu = "애드온 묶음에 아이콘 표시 안 함"
L.compartmentMenu_desc = "이 옵션을 끄면 BigWigs 아이콘이 애드온 묶음 메뉴에 표시됩니다. 이 옵션을 켜두는 것을 권장합니다."
L.configure = "구성"
L.resetPositions = "위치 초기화"
L.selectEncounter = "보스 전투 선택"
L.primary_aura_spellId = "주 주문 ID: %d"
L.secondary_aura_spellIds = "보조 주문 ID: %s"
L.auraDispelType = "해제 유형: %s"
L.auraDispel_magic = "마법"
L.auraDispel_curse = "저주"
L.auraDispel_disease = "질병"
L.auraDispel_poison = "독"
L.auraDispel_bleed = "출혈"
L.auraMechanic = "기술: %s"
L.auraMechanic_charmed = "지배"
L.auraMechanic_disoriented = "방향 감각 상실"
L.auraMechanic_disarmed = "무장 해제"
L.auraMechanic_distracted = "혼란"
L.auraMechanic_fleeing = "도망"
L.auraMechanic_knockbacked = "밀쳐내기"
L.auraMechanic_rooted = "이동 불가"
L.auraMechanic_slowed = "감속"
L.auraMechanic_silenced = "침묵"
L.auraMechanic_asleep = "수면"
L.auraMechanic_snared = "감속"
L.auraMechanic_stunned = "기절"
L.auraMechanic_frozen = "얼어 붙음"
L.auraMechanic_incapacitated = "행동 불가"
L.auraMechanic_bleeding = "출혈"
L.auraMechanic_healing = "치유"
L.auraMechanic_polymorphed = "변이"
L.auraMechanic_banished = "소멸"
L.auraMechanic_shielded = "방패 막기"
L.auraMechanic_shackled = "속박됨"
L.auraMechanic_mounted = "탈것에 탐"
L.auraMechanic_infected = "감염됨"
L.auraMechanic_turned = "퇴치당함"
L.auraMechanic_horrified = "극심한 공포"
L.auraMechanic_invulnerable = "무적"
L.auraMechanic_interrupted = "방해 받음"
L.auraMechanic_dazed = "멍해짐"
L.auraMechanic_discovery = "발견"
L.auraMechanic_sapped = "의식 불명"
L.auraMechanic_enraged = "광포해짐"
L.auraMechanic_wounded = "부상당함"
L.auraMechanic_taunted = "도발당함"
L.onApplied = "적용 시"
L.onDose = "효과 발동 시"
L.onRemoved = "제거 시"
L.listAbilities = "파티/공격대 대화에 능력 나열하기"
L.parenthesesID = "%s |cffA5A5A5(ID: %s)|r"

L.dbmFaker = "DBM을 사용 중인 것처럼 위장하기"
L.dbmFakerDesc = "DBM 사용자가 DBM의 버전을 확인하여 누가 DBM을 사용하는지 확인할 때 DBM 사용자 명단에 당신을 표시합니다. DBM 사용을 강제하는 길드에서 유용합니다."
L.zoneMessages = "지역 메시지 표시"
L.zoneMessagesDesc = "비활성화하면 설치하지 않았지만 BigWigs에 타이머가 있는 지역에 입장했을 때 메시지 표시를 중지합니다. 당신이 유용하다고 느끼는 새로운 지역에 대한 타이머를 우리가 갑자기 만들었을 때 받을 수 있는 유일한 알림이기 때문에 이 기능을 사용하는 걸 권장합니다."
L.englishSayMessages = "영어 전용 메시지"
L.englishSayMessagesDesc = "보스 전투중 당신이 채팅창에 보내는 모든 '말하기'와 '외치기' 메시지는 항상 영어로 나타납니다. 당신이 혼용된 언어의 사용자들과 함께 할 경우 유용할 수 있습니다."

L.slashDescTitle = "|cFFFED000슬래시 명령어:|r"
L.slashDescPull = "|cFFFED000/pull:|r 공격대에 전투 예정 초읽기를 보냅니다."
L.slashDescBreak = "|cFFFED000/break:|r 공격대에 휴식 타이머를 보냅니다."
L.slashDescRaidBar = "|cFFFED000/raidbar:|r 공격대에 사용자 설정 바를 보냅니다."
L.slashDescLocalBar = "|cFFFED000/localbar:|r 자신만 볼 수 있는 사용자 설정 바를 만듭니다."
L.slashDescRange = "|cFFFED000/range:|r 거리 표시기를 엽니다."
L.slashDescVersion = "|cFFFED000/bwv:|r BigWigs 버전 확인을 수행합니다."
L.slashDescConfig = "|cFFFED000/bw:|r BigWigs 구성을 엽니다."

L.gitHubDesc = "|cFF33FF99BigWigs은 GitHub에 호스트되는 오픈 소스 소프트웨어입니다. 우리는 우리를 도와줄 새로운 사람들을 항상 찾고 있으며 우리의 코드를 누구나 살펴보는 것을 환영합니다, 기고를 만들고 오류 보고를 제출하세요. BigWigs이 오늘날과 같이 훌륭한 것은 대부분 와우 커뮤니티의 도움 덕분입니다.|r"

L.BAR = "바"
L.MESSAGE = "메시지"
L.ICON = "공격대 징표"
L.SAY = "일반 대화"
L.FLASH = "깜빡임"
L.EMPHASIZE = "강조"
L.ME_ONLY = "나에게 걸렸을 때만"
L.ME_ONLY_desc = "이 옵션을 활성화하면 이 능력이 자신에게 영향을 끼칠때만 메시지를 표시합니다. 예를 들어, 나에게 걸렸을 때만 '폭탄: 플레이어'를 표시합니다."
L.PULSE = "맥박"
L.PULSE_desc = "화면을 깜빡이는 것과 더불어, 당신의 주의를 끌기 위해 특정 능력과 연관된 아이콘을 화면 중앙에 즉시 표시하도록 할 수 있습니다."
L.MESSAGE_desc = "대부분의 보스 능력에는 BigWigs이 화면에 표시하는 하나 이상의 메시지가 포함되어 있습니다. 이 옵션을 비활성화하면, 해당 옵션에 연결된 메시지(있는 경우)는 모두 표시되지 않습니다."
L.BAR_desc = "몇몇 보스 전투 능력에 대한 바가 적절한 때에 표시됩니다. 이 능력이 따르는 바를 숨기고 싶다면 이 옵션을 비활성화하세요."
L.FLASH_desc = "몇몇 능력은 다른 능력보다 더 중요합니다. 이 능력이 임박하거나 사용됐을 때 화면을 깜빡이고 싶다면 이 옵션을 체크하세요."
L.ICON_desc = "BigWigs은 능력에 영향을 받는 캐릭터를 징표로 표시할 수 있습니다. 이렇게 하면 캐릭터를 더 쉽게 찾을 수 있습니다."
L.SAY_desc = "대화 말풍선은 눈에 잘 띕니다. BigWigs은 자신에게 걸린 효과에 대하여 주위 사람에게 알리는데 일반 대화 메시지를 사용합니다."
L.EMPHASIZE_desc = "활성화하면 이 능력과 연관된 모든 메시지를 강조합니다, 더 크고 더 잘 보이게 만듭니다. 강조된 메시지의 크기와 글꼴을 주 옵션의 \"메시지\"에서 설정할 수 있습니다."
L.PROXIMITY = "근접 표시"
L.PROXIMITY_desc = "일부 능력은 종종 산개 진형을 요구합니다. 이럴 때 BigWigs은 해당 능력에 맞춰 거리 표시창을 띄워주어, 한눈에 안전한지 아닌지 바로 확인할 수 있게 해줍니다."
L.ALTPOWER = "보조 자원 표시"
L.ALTPOWER_desc = "몇몇 보스 전투는 파티 내의 플레이어에게 보조 자원 메커니즘을 사용합니다. 보조 자원 표시는 최소/최대 보조 자원을 가진 사람을 간략하게 보여줍니다, 특정 공략이나 전술에 유용할 수 있습니다."
L.TANK = "방어 전담만"
L.TANK_desc = "몇몇 능력은 방어 전담에게만 중요합니다. 이 능력에 대한 경고를 역할에 관계없이 보고싶다면, 이 옵션을 비활성화하세요."
L.HEALER = "치유 전담만"
L.HEALER_desc = "몇몇 능력은 치유 전담에게만 중요합니다. 이 능력에 대한 경고를 역할에 관계없이 보고싶다면, 이 옵션을 비활성화하세요."
L.TANK_HEALER = "방어 & 치유 전담만"
L.TANK_HEALER_desc = "몇몇 능력은 방어와 치유 전담에게만 중요합니다. 이 능력에 대한 경고를 역할에 관계없이 보고싶다면, 이 옵션을 비활성화하세요."
L.DISPEL = "무효화 시전자만"
L.DISPEL_desc = "이 능력에 대한 경고를 무효화할 수 없을때라도 보고싶다면, 이 옵션을 비활성화하세요."
L.VOICE = "음성"
L.VOICE_desc = "음성 플러그인을 설치하고, 이 옵션을 활성화하면 이 경고를 소리내어 말해주는 소리 파일을 재생합니다."
L.COUNTDOWN = "초읽기"
L.COUNTDOWN_desc = "활성화하면, 마지막 5초에 음성과 시각적 초읽기가 추가됩니다. 화면 가운데에 \"5... 4... 3... 2... 1...\"의 큰 숫자와 함께 초읽기를 해줍니다."
L.CASTBAR_COUNTDOWN = "초읽기(시전바만)"
L.CASTBAR_COUNTDOWN_desc = "활성화하면 시전바의 마지막 5초동안 음성 및 시각적 효과가 추가됩니다."
L.INFOBOX = L.infobox
L.INFOBOX_desc = L.infobox_desc
L.SOUND = L.sound
L.SOUND_desc = "보스의 능력들을 소리를 통해서 알려줍니다. 이 옵션을 비활성화 한다면 이 능력에 해당하는 소리가 들리지 않을 것입니다."
L.CASTBAR = "시전 바"
L.CASTBAR_desc = "주로 특정 중요 능력들을 시전하는 보스들을 상대할 때는 시전바가 표시됩니다. 이 능력에 해당하는 시전바를 숨기고 싶다면 이 옵션을 비활성화하세요."
L.SAY_COUNTDOWN = "카운트 표시"
L.SAY_COUNTDOWN_desc = "말풍선은 매우 알아보기 쉽습니다. BigWigs은 여러가지 말풍선으로 주위 사람들에게 어떤 능력이 만료된다는 것을 알려줍니다."
L.ME_ONLY_EMPHASIZE = "강조(나에게 걸렸을 때만)"
L.ME_ONLY_EMPHASIZE_desc = "이 옵션을 활성화하면 이 능력이 자신에게 영향을 끼칠때 메세지를 더 크고 눈에 띄게 표시합니다."
L.NAMEPLATE = "이름표"
L.NAMEPLATE_desc = "활성화하면 특정 능력에 대한 아이콘과 텍스트와 같은 기능이 이름표에 표시됩니다. 이는 여러 NPC가 동일한 능력을 사용할 때 어떤 NPC가 능력을 사용하는지 더 쉽게 인식할 수 있게 합니다."
L.PRIVATE = "비공개 오라"
L.PRIVATE_desc = "이 설정은 일반 시전 알림과 바에만 적용됩니다!\n\n이 능력에 대상이 될 때 재생할 소리는 우측 상단의 \"보스 전투 선택\" 드롭다운에서 \"비공개 오라 소리\"를 선택하여 변경할 수 있습니다."

L.advanced_options = "고급 옵션"
L.back = "<< 뒤로"

L.tank = "|cFFFF0000방어 전담만 경보합니다.|r "
L.healer = "|cFFFF0000치유 전담만 경보합니다.|r "
L.tankhealer = "|cFFFF0000방어 & 치유 전담만 경보합니다.|r "
L.dispeller = "|cFFFF0000무효화 시전자만 경보합니다.|r "

L.renames = "이름 변경"
L.noteLabel = "%s (|cFFFFFF99%s|r)"
L.renameLabel = "%s (|cFF3366FF%s|r)"
L.renameHeader = "능력에 사용자 지정 이름을 설정합니다. 이 텍스트는 모든 메시지와 바에서 주문 이름 대신 사용됩니다.\n\n"
L.spellName = "주문 이름"
L.spellNameResetDesc = "이 능력은 기본적으로 사용자 지정 이름이 설정되어 있습니다. 이 버튼을 클릭하면 원래 이름(일반적으로 주문 이름)을 사용합니다."

-- Sharing.lua
L.import = "가져오기"
L.import_info = "문자열을 입력한 후 가져올 설정을 선택할 수 있습니다.\n가져오기 문자열에 설정이 포함되어 있지 않으면 선택할 수 없습니다."
L.import_info_active = "가져오고 싶은 부분을 선택한 후 가져오기 버튼을 클릭하세요."
L.import_info_none = "|cFFFF0000가져오기 문자열이 호환되지 않거나 오래되었습니다.|r"
L.export = "내보내기"
L.export_core = "핵심 내보내기"
L.export_info = "내보내고 다른 사람과 공유할 설정을 선택하세요.\n\n|cffff4411일반 설정만 공유할 수 있으며 보스별 설정에는 영향을 미치지 않습니다.|r"
L.export_string = "내보내기 문자열"
L.export_string_desc = "설정을 공유하려면 이 BigWigs 문자열을 복사하세요."
L.import_string = "가져오기 문자열"
L.import_string_desc = "가져오려는 BigWigs 문자열을 여기에 붙여넣으세요."
L.position = "위치"
L.settings = "설정"
L.other_settings = "기타 설정"
L.nameplate_settings_import_desc = "모든 이름표 설정 가져오기."
L.nameplate_settings_export_desc = "모든 이름표 설정 내보내기."
L.position_import_bars_desc = "바의 위치(앵커)를 가져옵니다."
L.position_import_messages_desc = "메시지의 위치(앵커)를 가져옵니다."
L.position_import_countdown_desc = "카운트다운의 위치(앵커)를 가져옵니다."
--L.position_import_auras_desc = "Import the position (anchors) of the auras."
L.position_export_bars_desc = "바의 위치(앵커)를 내보냅니다."
L.position_export_messages_desc = "메시지의 위치(앵커)를 내보냅니다."
L.position_export_countdown_desc = "카운트다운의 위치(앵커)를 내보냅니다."
--L.position_export_auras_desc = "Export the position (anchors) of the auras."
L.settings_import_bars_desc = "크기, 글꼴 등의 일반 바 설정을 가져옵니다."
L.settings_import_messages_desc = "크기, 글꼴 등의 일반 메시지 설정을 가져옵니다."
L.settings_import_countdown_desc = "음성, 크기, 글꼴 등의 일반 카운트다운 설정을 가져옵니다."
--L.settings_import_auras_desc = "Import the general aura settings such as size, font, etc."
L.settings_export_bars_desc = "크기, 글꼴 등의 일반 바 설정을 내보냅니다."
L.settings_export_messages_desc = "크기, 글꼴 등의 일반 메시지 설정을 내보냅니다."
L.settings_export_countdown_desc = "음성, 크기, 글꼴 등의 일반 카운트다운 설정을 내보냅니다."
--L.settings_export_auras_desc = "Export the general aura settings such as size, font, etc."
L.colors_import_bars_desc = "바의 색상을 가져옵니다."
L.colors_import_messages_desc = "메시지의 색상을 가져옵니다."
L.color_import_countdown_desc = "카운트다운의 색상을 가져옵니다."
L.colors_export_bars_desc = "바의 색상을 내보냅니다."
L.colors_export_messages_desc = "메시지의 색상을 내보냅니다."
L.color_export_countdown_desc = "카운트다운의 색상을 내보냅니다."
L.confirm_import = "선택한 설정이 현재 선택한 프로필의 설정을 덮어씁니다:\n\n|cFF33FF99\"%s\"|r\n\n이 작업을 진행하시겠습니까?"
L.confirm_import_addon = "애드온 |cFF436EEE\"%s\"|r이(가) 새로운 BigWigs 설정을 자동으로 가져와 현재 선택한 BigWigs 프로필의 설정을 덮어쓰려 합니다:\n\n|cFF33FF99\"%s\"|r\n\n이 작업을 진행하시겠습니까?"
L.confirm_import_addon_new_profile = "애드온 |cFF436EEE\"%s\"|r이(가) 새로운 BigWigs 프로필을 자동으로 생성하려 합니다:\n\n|cFF33FF99\"%s\"|r\n\n이 새로운 프로필을 수락하면 해당 프로필로 전환됩니다."
L.confirm_import_addon_edit_profile = "애드온 |cFF436EEE\"%s\"|r이(가) BigWigs 프로필 중 하나를 자동으로 수정하려 합니다:\n\n|cFF33FF99\"%s\"|r\n\n이 변경 사항을 수락하면 해당 프로필로 전환됩니다."
L.no_string_available = "가져올 가져오기 문자열이 없습니다. 먼저 문자열을 가져오세요."
L.no_import_message = "가져온 설정이 없습니다."
L.import_success = "가져오기 완료: %s" -- Imported: Bar Anchors, Message Colors
L.imported_bar_positions = "바 위치"
L.imported_bar_settings = "바 설정"
L.imported_bar_colors = "바 색상"
L.imported_message_positions = "메시지 위치"
L.imported_message_settings = "메시지 설정"
L.imported_message_colors = "메시지 색상"
L.imported_countdown_position = "카운트다운 위치"
L.imported_countdown_settings = "카운트다운 설정"
L.imported_countdown_color = "카운트다운 색상"
L.imported_nameplate_settings = "이름표 설정"
L.imported_mythicplus_settings = "신화+ 설정"
L.mythicplus_settings_import_desc = "모든 신화+ 설정 가져오기."
L.mythicplus_settings_export_desc = "모든 신화+ 설정 내보내기."
L.imported_battleres_settings = "전투 부활 설정"
L.battleres_settings_import_desc = "모든 전투 부활 설정을 가져옵니다."
L.battleres_settings_export_desc = "모든 전투 부활 설정을 내보냅니다."
--L.imported_auras_positions = "Auras Position"
--L.imported_auras_settings = "Auras Settings"
--L.imported_auras_sounds = "Auras Custom Sounds"
--L.auras_custom_sounds = "Custom Sounds"
--L.auras_custom_sounds_import_desc = "Import the custom aura sounds. This replaces all of your current custom aura sounds."
--L.auras_custom_sounds_export_desc = "Export the custom aura sounds."
L.imported_combattimer_settings = "전투 타이머 설정"
L.combattimer_settings_import_desc = "모든 전투 타이머 설정을 가져옵니다."
L.combattimer_settings_export_desc = "모든 전투 타이머 설정을 내보냅니다."
L.confirm_export_disabled_plugin = "|cFF33FF99\"%s\"|r 기능을 비활성화했습니다.\n\n이 문자열을 내보내면, |cffff8000사용자가 이 기능을 사용하고자 하더라도|r 이 문자열을 가져오는 모든 사용자에게 이 기능이 강제 비활성화됩니다.\n\n정말 이 작업을 진행하시겠습니까?"
L.confirm_import_disabled_plugin = "|cFF33FF99\"%s\"|r에 대해 가져오려는 설정에는 이 기능이 비활성화되어 있습니다.\n\n이 설정을 가져오면 귀하의 설정에서도 이 기능이 비활성화됩니다.\n\n정말 이 작업을 진행하시겠습니까?"
L.export_bosses = "보스 내보내기"
L.export_bosses_info = "아래에서 선택한 구역에 있는 모든 보스의 설정이 내보내집니다."
L.raids_section = "레이드"
L.expansion_dungeons_section = "확장팩 던전"
L.seasonal_dungeons_section = "시즌 던전"
L.confirm_import_addon_boss_settings = "애드온 |cFF436EEE\"%s\"|r이 다음 지역의 모든 보스에 대해 BigWigs 보스 설정을 자동으로 변경하려고 합니다:\n\n|cFFFFFF99%s|r\n\n 변경 사항은 다음 프로필에 적용됩니다:\n\n|cFF33FF99\"%s\"|r\n\n정말 이 작업을 진행하시겠습니까?"

-- InstanceSharing.lua
L.sharing_window_title = "보스 설정 공유"
L.sharing_flags = "일반 설정"
L.sharing_flags_desc = "바 표시, 사운드 재생, 메시지 표시 등의 설정을 가져옵니다.\n이것은 능력 설정의 대부분 체크박스를 포함합니다."
L.sharing_export_flags_desc = "바 표시, 사운드 재생, 메시지 표시 등의 설정을 내보냅니다.\n이것은 능력 설정의 대부분 체크박스를 포함합니다."
L.sharing_renames_desc = "구성된 사용자 지정 이름 변경 규칙을 가져옵니다."
L.sharing_export_renames_desc = "구성된 사용자 지정 이름 변경 규칙을 내보냅니다."
L.sharing_sounds_desc = "능력에 재생할 사운드를 가져옵니다."
L.sharing_export_sounds_desc = "능력에 재생할 사운드를 내보냅니다."
L.sharing_auras_desc = "설정된 오라 사운드를 가져옵니다."
--L.sharing_export_auras_desc = "Export the configured aura sounds."
L.sharing_colors_desc = "바와 메시지의 색상 설정을 가져옵니다."
L.sharing_export_colors_desc = "바와 메시지의 색상 설정을 내보냅니다."
L.confirm_instance_import = "가져올 선택된 설정이 현재 선택된 프로필을 덮어씁니다:\n\n|cFF33FF99\"%s\"|r\n\n인스턴스:\n|cFFBB66FF\"%s\"|r\n\n정말 하시겠습니까?"
L.status_text_paste_import = "유효한 가져오기 문자열 붙여넣기"
L.exporting_instance = "|cFFBB66FF%s|r 내보내기" -- Exporting Molten Core
L.importing_instance = "|cFFBB66FF%s|r 가져오기" -- Importing Molten Core
L.share = "공유"

-- Statistics
L.statistics = "통계"
L.defeat = "패배"
L.defeat_desc = "이 보스 전투에서 패배한 총 횟수입니다."
L.victory = "승리"
L.victory_desc = "이 보스 전투에서 승리한 총 횟수입니다."
L.fastest = "최고 기록"
L.fastest_desc = "최고 승리 시간과 그 날짜입니다 (년/월/일)."
L.first = "최초 승리"
L.first_desc = "이 보스 전투에서 처음 승리한 시간, 형식은 다음과 같습니다:\n[최초 승리 전 패배 횟수] - [전투 지속 시간] - [승리한 년/월/일]"

-- Difficulty levels for statistics display on bosses
L.unknown = "알 수 없음"
L.LFR = "공찾"
L.normal = "일반"
L.heroic = "영웅"
L.mythic = "신화"
L.LFR_timerun = "|A:timerunning-glues-icon:14:14|a공찾"
L.normal_timerun = "|A:timerunning-glues-icon:14:14|a일반"
L.heroic_timerun = "|A:timerunning-glues-icon:14:14|a영웅"
L.mythic_timerun = "|A:timerunning-glues-icon:14:14|a신화"
L.timewalk = "시간여행"
L.solotier8 = "솔플 8단계"
L.solotier11 = "솔플 11단계"
L.story = "스토리"
L.mplus = "신화+ %d"
L.SOD = "디스커버리 시즌"
L.hardcore = "하드코어"
L.level1 = "레벨 1"
L.level2 = "레벨 2"
L.level3 = "레벨 3"
L.N10 = "일반 10"
L.N25 = "일반 25"
L.H10 = "영웅 10"
L.H25 = "영웅 25"
L.titan = "티탄" -- Chinese-only "Titan Reforged" servers
L.mythic_flex = "신화 (탄력)" -- Mythic (Flexible 15-25 player raids)
L.world = "월드" -- World (The first difficulty for Lairs in Retail WoW, essentially the same as LFR since its World -> Normal -> Heroic -> Mythic)

-----------------------------------------------------------------------
-- TOOLS
-----------------------------------------------------------------------

L.tools = "도구"
L.toolsDesc = "BigWigs은 보스와의 전투를 더욱 빠르고 간편하게 만들어 주는 다양한 도구 또는 \"편의 기능\"을 제공합니다."

L.reloadUIWarning = "이 기능을 변경하면 UI가 재시작되며 잠시 로딩 화면이 표시됩니다. 정말로 변경하시겠습니까?"
L.qualityOfLife = "편의성(QoL)"
L.notYetImplemented = "아직 구현되지 않음" -- When a feature hasn't been implemented yet

-----------------------------------------------------------------------
-- AutoInvite.lua
--

L.autoInviteTitle = "자동 초대"
L.autoInviteDesc = "아래 목록에서 특정 키워드를 귓속말로 보내는 플레이어를 자동으로 그룹에 초대합니다."
L.yes = "예"
L.no = "아니오"
L.addWords = "단어 추가"
L.removeWords = "단어 제거 (클릭 삭제)"
L.invalidWordWarning = "단어는 소문자여야 하며 목록에 이미 없어야 합니다."
L.groupIsFullConvertToRaid = "파티가 꽉 찼습니다. 공격대로 전환하시겠습니까?"
L.whisperToPlayerMyGroupIsFull = "[BigWigs] 파티가 꽉 찼습니다."
L.keywordDetectedInvitingPlayer = "키워드가 감지되었습니다. %s님을 초대합니다."

-----------------------------------------------------------------------
-- AutoRole.lua
--

L.autoRoleTitle = "자동 역할"
L.autoRoleExplainer = "그룹에 가입하거나 그룹에 있는 동안 특성 전문화를 변경할 때마다 BigWigs이 자동으로 그룹 역할(탱커, 힐러, 딜러)을 그에 맞게 조정합니다.\n\n"

-----------------------------------------------------------------------
-- BattleRes.lua
--

L.battleResTitle = "전투 부활"
L.battleResDesc = "사용 가능한 전투 부활 충전 횟수와 다음 충전 획득까지 남은 시간을 표시하는 아이콘."
L.battleResDesc2 = "\n아이콘 마우스 오버 시 |cFF33FF99전투 부활 기록|r을 툴팁으로 확인할 수 있습니다.\n참고: 이 툴팁은 전투 중이 아닐 때만 표시됩니다.\n\n"
L.battleResHistory = "전투 부활 기록:"
L.battleResDurationText = "지속 시간 텍스트"
L.battleResChargesText = "충전량 텍스트"
L.battleResNoCharges = "충전량 0개"
L.battleResHasCharges = "충전량 1개 이상"
L.battleResPlaySound = "새로운 충전량이 획득될 때 소리를 재생합니다."
L.iconTextureSpellID = "|T%d:0:0:0:0:64:64:4:60:4:60|t 아이콘 텍스처(주문 ID)"
L.iconTextureSpellIDError = "아이콘 텍스처로 사용할 유효한 주문 ID를 입력해야 합니다."
L.battleResModeIcon = "모드: 아이콘"
L.battleResModeText = "모드: 텍스트만"
L.battleResModeTextTooltip = "전투 부활 기능을 이동하고 마우스 오버 영역을 확인하는 데 도움이 되도록 임시 배경을 표시합니다."

-----------------------------------------------------------------------
-- CombatTimer.lua
--

L.combatTimerTitle = "전투 타이머"
L.anyCombatTimer = "모든 전투 타이머"
L.anyCombatTimerDesc = "전투 시간을 표시하는 타이머이며, 툴팁을 통해 전투 기록을 확인할 수 있습니다."
L.anyCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t전투 기록"
L.bossCombatTimer = "보스 전투 타이머"
L.bossCombatTimerDesc = "보스 전투 시간을 표시하는 타이머이며, 툴팁을 통해 보스 전투 기록을 확인할 수 있습니다."
L.bossCombatTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t보스 전투 기록"
L.bossStagesTimer = "보스 단계 타이머"
L.bossStagesTimerDesc = "보스 전투가 단계가 바뀔 때마다 초기화되는 타이머로, 툴팁을 통해 보스 단계 이력을 확인할 수 있습니다. 여러 단계가 있는 보스에게만 활성화됩니다."
L.bossStagesTimerTooltip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t보스 단계 기록"
L.stage = "%s단계"

L.backgroundColor = "배경색"
L.inactive = "비활성화"
L.whenInactive = "비활성화 시"
L.doNothing = "아무것도 안 함"
L.hide = "숨기기"
L.colorFade = "색상/사라짐"
L.inProgress = "진행 중"
L.textFormat = "텍스트 형식"
L.tooltipHistoryMaxLines = "기록: 최대 줄 수"
L.tooltipHistoryMaxLinesDesc = "툴팁에 표시할 기록의 줄 수를 선택하세요."
L.tooltipHistoryResetConditions = "기록: 초기화 조건"
L.tooltipHistoryResetConditionsDesc = "툴팁 기록을 초기화할 조건을 선택하세요."
L.enteringRaid = "레이드 진입 중"
L.enteringDungeon = "던전 입장 중"
L.startingMythicKeystone = "신화+ 시작 중"
L.historyTimeFormat = "기록: 시간 형식"
L.twelveHour = "12시간제"
L.twentyFourHour = "24시간제"
L.hideTooltipInCombat = "전투 중 툴팁 숨기기"
L.customText = "사용자 지정 텍스트 (%s가 포함되어야 함)"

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

L.keys = "쐐기돌"

L.keystoneTitle = "BigWigs 쐐기돌"
L.keystoneHeaderParty = "파티"
L.keystoneRefreshParty = "파티 새로 고침"
L.keystoneHeaderGuild = "길드"
L.keystoneRefreshGuild = "길드 새로 고침"
L.keystoneLevelTooltip = "쐐기돌 레벨: |cFFFFFFFF%s|r"
L.keystoneMapTooltip = "던전: |cFFFFFFFF%s|r"
L.keystoneRatingTooltip = "신화+ 등급: |cFFFFFFFF%d|r"
L.keystoneHiddenTooltip = "플레이어가 이 정보를 숨기도록 선택했습니다."
L.keystoneTabOnline = "온라인"
L.keystoneTabAlts = "부캐"
L.keystoneTabTeleports = "순간이동"
L.keystoneHeaderMyCharacters = "내 캐릭터"
L.keystoneTeleportNotLearned = "'|cFFFFFFFF%s|r'순간이동 주문을 아직 |cFFFF4411배우지 않았습니다|r."
L.keystoneTeleportOnCooldown = "'|cFFFFFFFF%s|r'순간이동 주문은 현재 %d 시간 %d 분 동안 |cFFFF4411재사용 대기 중입니다|r."
L.keystoneTeleportReady = "'|cFFFFFFFF%s|r'순간이동 주문은 |cFF33FF99사용할 수 있습니다|r. 클릭하여 시전하세요."
L.keystoneTeleportInCombat = "전투 중에는 순간이동할 수 없습니다."
L.keystoneTabHistory = "기록"
L.keystoneHeaderThisWeek = "이번 주"
L.keystoneHeaderOlder = "이전 기록"
L.keystoneScoreGainedTooltip = "획득 점수: |cFFFFFFFF+%d|r\n던전 점수: |cFFFFFFFF%d|r"
L.keystoneCompletedTooltip = "제한 시간 내에 완료: |cFFFFFFFF%d분 %d초|r\n제한 시간: |cFFFFFFFF%d분 %d초|r"
L.keystoneFailedTooltip = "제한 시간 내에 완료하지 못함: |cFFFFFFFF%d분 %d초|r\n제한 시간: |cFFFFFFFF%d분 %d초|r"
L.keystoneExplainer = "신화+ 경험을 향상시키는 다양한 도구 모음입니다."
L.keystoneAutoSlot = "쐐기돌 자동 삽입"
L.keystoneAutoSlotDesc = "마력의 샘을 열 때 자동으로 쐐기돌을 넣습니다."
L.keystoneAutoSlotMessage = "%s 쐐기돌을 자동으로 넣었습니다."
L.keystoneAutoSlotFrame = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:14:14|t 쐐기돌 자동 삽입됨"
L.keystoneModuleName = "신화+"
L.keystoneStartBar = "%s +%d" -- Format is SHORT_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "ROOK +12"
L.keystoneStartMessage = "%s +%d 지금 시작합니다!" -- Format is LONG_DUNGEON_NAME +KEYSTONE_LEVEL e.g. "The Rookery +12 begins now!"
L.keystoneCountdownExplainer = "신화+ 던전을 시작하면 카운트다운이 재생됩니다. 듣고 싶은 음성과 카운트다운을 시작 시간을 선택하세요.\n\n"
L.keystoneCountdownBeginsDesc = "신화+ 시작 타이머에서 카운트다운 재생이 시작될 남은 시간을 선택하세요."
L.keystoneCountdownBeginsSound = "신화+ 카운트다운 시작 시 사운드 재생"
L.keystoneCountdownEndsSound = "신화+ 카운트다운 종료 시 사운드 재생"
L.keystoneViewerTitle = "쐐기돌 뷰어"
L.keystoneHideGuildTitle = "길드원에게 내 쐐기돌 숨기기"
L.keystoneHideGuildDesc = "|cffff4411권장하지 않습니다.|r 이 기능은 길드원들이 당신의 쐐기돌을 볼 수 없도록 합니다. 파티 내의 다른 멤버들은 여전히 이를 확인할 수 있습니다."
L.keystoneHideGuildWarning = "길드원이 당신의 쐐기돌을 볼 수 없도록 하는 것은 |cffff4411권장하지 않습니다|r.\n\n정말로 이 기능을 사용하시겠습니까?"
L.keystoneAutoShowEndOfRun = "신화+ 던전이 종료될 때 표시"
L.keystoneAutoShowEndOfRunDesc = "신화+ 던전이 종료될 때 자동으로 쐐기돌 뷰어를 표시합니다.\n\n|cFF33FF99이 기능을 사용하면 파티가 획득한 새로운 쐐기돌을 확인할 수 있습니다.|r"
L.keystoneViewerExplainer = "쐐기돌 뷰어를 열려면 |cFF33FF99/key|r 명령어를 사용하거나 아래 버튼을 클릭하세요.\n\n"
L.keystoneViewerOpen = "쐐기돌 뷰어 열기"
L.keystoneViewerKeybindingExplainer = "\n\n쐐기돌 뷰어를 열도록 단축키를 설정할 수도 있습니다:\n\n"
L.keystoneViewerKeybindingDesc = "단축키로 쐐기돌 뷰어를 엽니다."
L.keystoneClickToWhisper = "귓속말 대화 상자를 열려면 클릭"
L.keystoneClickToTeleportNow = "\n여기로 순간이동 하려면 클릭"
L.keystoneClickToTeleportCooldown = "\n순간이동 불가, 재사용 대기 중"
L.keystoneClickToTeleportNotLearned = "\n순간이동 불가, 주문 미습득"
L.keystoneHistoryRuns = "총 %d개"
L.keystoneHistoryRunsThisWeekTooltip = "이번 주 던전 총계: |cFFFFFFFF%d|r"
L.keystoneHistoryRunsOlderTooltip = "이번 주 이전까지 던전 총계: |cFFFFFFFF%d|r"
L.keystoneHistoryScore = "점수 +%d"
L.keystoneHistoryScoreThisWeekTooltip = "이번 주 획득 총 점수: |cFFFFFFFF+%d|r"
L.keystoneHistoryScoreOlderTooltip = "이번 주 이전에 획득한 총 점수: |cFFFFFFFF+%d|r"
L.keystoneTimeUnder = "|cFF33FF99-%02d:%02d|r"
L.keystoneTimeOver = "|cFFFF4411+%02d:%02d|r"
L.keystoneTeleportTip = "아래 던전 이름을 클릭하면 |cFF33FF99순간이동|r 던전 입구로 바로 이동합니다."
L.keystoneTimerunner = "|A:timerunning-glues-icon:14:14|a이것은 시간질주자 캐릭터입니다." -- Note: Timerunning is a mode like "Legion Remix", it is NOT the same as Timewalking
L.keystoneSlashKeys = "|cFF33FF99/keys|r 슬래시 명령어도 등록"
L.keystoneSlashKeystone = "|cFF33FF99/keystone|r 슬래시 명령어도 등록"
L.unavailableWhilstInCombat = "전투 중에는 사용할 수 없음"

-- It doesn't really matter what you call it as long as it's recognizable and limited to ~6 characters
L.keystoneShortName_TheRookery = "부화장"
L.keystoneShortName_DarkflameCleft = "어불동"
L.keystoneShortName_PrioryOfTheSacredFlame = "수도원"
L.keystoneShortName_CinderbrewMeadery = "양조장"
L.keystoneShortName_OperationFloodgate = "수문"
L.keystoneShortName_TheaterOfPain = "고투"
L.keystoneShortName_TheMotherlode = "왕노"
L.keystoneShortName_OperationMechagonWorkshop = "작업장"
L.keystoneShortName_EcoDomeAldani = "알다니"
L.keystoneShortName_HallsOfAtonement = "속죄"
L.keystoneShortName_AraKaraCityOfEchoes = "아라카라"
L.keystoneShortName_TazaveshSoleahsGambit = "소레아"
L.keystoneShortName_TazaveshStreetsOfWonder = "거리"
L.keystoneShortName_TheDawnbreaker = "새인호"
L.keystoneShortName_BlackRookHold = "검떼"
L.keystoneShortName_CourtOfStars = "별궁"
L.keystoneShortName_DarkheartThicket = "어숲"
L.keystoneShortName_EyeOfAzshara = "아즈"
L.keystoneShortName_HallsOfValor = "용맹"
L.keystoneShortName_MawOfSouls = "아귀"
L.keystoneShortName_NeltharionsLair = "넬둥"
L.keystoneShortName_TheArcway = "비전로"
L.keystoneShortName_VaultOfTheWardens = "금고"
L.keystoneShortName_ReturnToKarazhanLower = "하층"
L.keystoneShortName_ReturnToKarazhanUpper = "상층"
L.keystoneShortName_CathedralOfEternalNight = "대성당"
L.keystoneShortName_SeatOfTheTriumvirate = "삼두정"
L.keystoneShortName_WindrunnerSpire = "첨탑"
L.keystoneShortName_MagistersTerrace = "정원"
L.keystoneShortName_MaisaraCaverns = "마이사라"
L.keystoneShortName_NexusPointXenas = "제나스"
L.keystoneShortName_AlgetharAcademy = "대학"
L.keystoneShortName_Skyreach = "하늘탑"
L.keystoneShortName_PitOfSaron = "사론"
L.keystoneShortName_KingsRest = "왕안"
L.keystoneShortName_TempleOfSethraliss = "사원"
L.keystoneShortName_RubyLifePools = "루비"
L.keystoneShortName_TheBlindingVale = "골짜기"
L.keystoneShortName_VoidscarArena = "투기장"
L.keystoneShortName_DenOfNalorakk = "날로라크"
L.keystoneShortName_MurderRow = "골목"
L.keystoneShortName_AltarOfFangs = "제단"

-- These short names are for the bar that shows during the Mythic+ countdown
-- Use the real dungeon names but make them shorter to fit on the bar better
L.keystoneShortName_TheRookery_Bar = "부화장"
L.keystoneShortName_DarkflameCleft_Bar = "어불동"
L.keystoneShortName_PrioryOfTheSacredFlame_Bar = "수도원"
L.keystoneShortName_CinderbrewMeadery_Bar = "양조장"
L.keystoneShortName_OperationFloodgate_Bar = "수문"
L.keystoneShortName_TheaterOfPain_Bar = "고투"
L.keystoneShortName_TheMotherlode_Bar = "왕노"
L.keystoneShortName_OperationMechagonWorkshop_Bar = "작업장"
L.keystoneShortName_EcoDomeAldani_Bar = "알다니"
L.keystoneShortName_HallsOfAtonement_Bar = "속죄"
L.keystoneShortName_AraKaraCityOfEchoes_Bar = "아라카라"
L.keystoneShortName_TazaveshSoleahsGambit_Bar = "소레아"
L.keystoneShortName_TazaveshStreetsOfWonder_Bar = "거리"
L.keystoneShortName_TheDawnbreaker_Bar = "새인호"
L.keystoneShortName_BlackRookHold_Bar = "검떼"
L.keystoneShortName_CourtOfStars_Bar = "별궁"
L.keystoneShortName_DarkheartThicket_Bar = "어숲"
L.keystoneShortName_EyeOfAzshara_Bar = "아즈"
L.keystoneShortName_HallsOfValor_Bar = "용맹"
L.keystoneShortName_MawOfSouls_Bar = "아귀"
L.keystoneShortName_NeltharionsLair_Bar = "넬둥"
L.keystoneShortName_TheArcway_Bar = "비전로"
L.keystoneShortName_VaultOfTheWardens_Bar = "금고"
L.keystoneShortName_ReturnToKarazhanLower_Bar = "하층"
L.keystoneShortName_ReturnToKarazhanUpper_Bar = "상층"
L.keystoneShortName_CathedralOfEternalNight_Bar = "대성당"
L.keystoneShortName_SeatOfTheTriumvirate_Bar = "삼두정"
L.keystoneShortName_WindrunnerSpire_Bar = "첨탑"
L.keystoneShortName_MagistersTerrace_Bar = "정원"
L.keystoneShortName_MaisaraCaverns_Bar = "마이사라"
L.keystoneShortName_NexusPointXenas_Bar = "제나스"
L.keystoneShortName_AlgetharAcademy_Bar = "대학"
L.keystoneShortName_Skyreach_Bar = "하늘탑"
L.keystoneShortName_PitOfSaron_Bar = "사론"
L.keystoneShortName_KingsRest_Bar = "왕안"
L.keystoneShortName_TempleOfSethraliss_Bar = "사원"
L.keystoneShortName_RubyLifePools_Bar = "루비"
L.keystoneShortName_TheBlindingVale_Bar = "골짜기"
L.keystoneShortName_VoidscarArena_Bar = "투기장"
L.keystoneShortName_DenOfNalorakk_Bar = "날로라크"
L.keystoneShortName_MurderRow_Bar = "골목"
L.keystoneShortName_AltarOfFangs_Bar = "제단"

-- Instance Keys "Who has a key?"
L.instanceKeysTitle = "누가 쐐기돌을 가지고 있나요?"
L.instanceKeysDesc = "신화 던전에 입장하면 해당 던전의 쐐기돌을 가진 플레이어가 목록으로 표시됩니다.\n\n"
L.instanceKeysTest8 = "|cFF00FF98수도사:|r +8"
L.instanceKeysTest10 = "|cFFFF7C0A드루이드:|r +10"
L.instanceKeysDisplay = "|c%s%s:|r +%d" -- "PLAYER_NAME: +DUNGEON_LEVEL"
L.instanceKeysDisplayWithDungeon = "|c%s%s:|r +%d (%s)" -- "PLAYER_NAME: +DUNGEON_LEVEL (DUNGEON_NAME)"
L.instanceKeysShowAll = "모든 플레이어 항상 표시"
L.instanceKeysShowAllDesc = "이 옵션을 활성화하면 현재 있는 던전과 관련이 없는 쐐기돌을 가진 플레이어도 목록에 표시됩니다."
L.instanceKeysOtherDungeonColor = "다른 던전 색상"
L.instanceKeysOtherDungeonColorDesc = "현재 있는 던전과 관련이 없는 쐐기돌을 가진 플레이어의 글꼴 색상을 선택합니다."
L.instanceKeysEndOfRunDesc = "기본적으로 목록은 신화 던전에 들어갈 때만 표시됩니다. 이 옵션을 활성화하면 신화+가 끝난 후에도 목록이 표시됩니다."
L.instanceKeysHideTitle = "제목 숨기기"
L.instanceKeysHideTitleDesc = "\"누가 쐐기돌을 가지고 있나요?\" 제목을 숨깁니다."

-- Challenges UI Decoration
L.partyRatingHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t파티 평점"
L.dungeonScoreString = "|c%s%03d|r |cFFFFFFFF+%02d|r |cFF%s%02d:%02d|r |c%s(%s)|r"
L.dungeonScoreNoDataString = "|cFFFFFFFF데이터 없음|r |c%s(%s)|r"
L.dungeonTeleportHeader = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t순간이동"

-- Progress %
L.progressPercent = "진행률 %"
L.progressPercentDesc = "각 NPC를 처치할 때마다 획득할 수 있는 신화+ 진행률 수치를 계산하는 데 도움이 되는 도구입니다."
L.progressPercentTooltip = "적 NPC 위에 마우스를 올렸을 때 툴팁에 진행률 % 표시"
L.progressPercentTooltipText = {
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t진행률: %s%%",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t진행률: %s%% (%d)",
	"|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t진행률: %s%% (%d/%d)",
}
L.progressPercentNameplate = "적 NPC의 이름표에 진행률 % 표시"
L.progressCurrentPull = "현재 전투"
L.progressCurrentPullDesc = "현재 전투 중인 NPC 무리에서 얻을 수 있는 총 진행률을 표시합니다.\n\n아직 작동하지 않습니다!"
L.settingsForCurrentTarget = "현재 대상에 대한 설정"
L.settingsForOtherTargets = "다른 모든 대상에 대한 설정"

-----------------------------------------------------------------------
-- LFGTimer.lua
--

L.lfgTimerTitle = "파티 찾기 타이머"
L.lfgTimerExplainer = "파티 찾기 대기열 창이 표시될 때마다 BigWigs은 대기열을 수락하기까지 남은 시간을 표시하는 타이머 바를 생성합니다.\n\n"
L.lfgUseMaster = "'주 음량' 오디오 채널에서 파티 찾기 준비 완료 사운드 재생"
L.lfgUseMasterDesc = "이 옵션을 활성화하면 파티 찾기 준비 완료음이 '주 음량' 오디오 채널을 통해 재생됩니다. 이 옵션을 비활성화하면 '%s' 오디오 채널을 통해 재생됩니다."

-----------------------------------------------------------------------
-- PLUGINS
-----------------------------------------------------------------------

L.general = "일반"
L.advanced = "고급"
L.comma = ", "
L.reset = "초기화"
L.resetDesc = "위의 설정을 기본값으로 초기화합니다."
L.resetAll = "모두 초기화"
--L.resetAllDesc = "Reset all the settings related to '%s' including any anchor positioning."
L.startTest = "테스트 시작"
L.stopTest = "테스트 중지"
L.always = "항상"
L.never = "절대 안 함"

L.positionX = "X 위치"
L.positionY = "Y 위치"
L.positionExact = "정확한 위치"
L.positionDesc = "고정기로부터 정확한 위치를 원한다면 상자에 입력하거나 슬라이더를 움직이세요."
L.copyCustomAnchorWidth = "사용자 지정 너비 복사"
L.copyCustomAnchorWidthDesc = "현재 너비 설정을 사용자 지정 너비로 덮어씁니다."
L.width = "너비"
L.height = "높이"
L.size = "크기"
L.sizeDesc = "보통 고정기를 끌어서 크기를 조정합니다. 정확한 크기를 지정하고 싶다면 슬라이더를 사용하거나 직접 수치를 입력 상자안에 써넣으세요."
L.fontSizeDesc = "글씨 크기를 슬라이더를 이용해 조정하거나 직접 수치를 입력 상자안에 써넣으세요 (최대 200)."
L.disabled = "비활성화"
L.disableDesc = "'%s' 기능을 비활성화하려고 합니다. |cffff4411권장하지 않음|r.\n\n정말로 비활성화하시겠습니까?"
L.keybinding = "키 설정"
L.dragToResize = "드래그하여 크기 조정"
L.cannotMoveInCombat = "전투 중에는 이것을 움직일 수 없습니다."

-- Anchor Points
L.UP = "위"
L.DOWN = "아래"
L.TOP = "상단"
L.RIGHT = "우측"
L.BOTTOM = "하단"
L.LEFT = "좌측"
L.TOPRIGHT = "우측 상단"
L.TOPLEFT = "좌측 상단"
L.BOTTOMRIGHT = "우측 하단"
L.BOTTOMLEFT = "좌측 하단"
L.CENTER = "중앙"
L.CENTER_HORIZONTAL = "수평 중앙 정렬"
L.CENTER_VERTICAL = "수직 중앙 정렬"
L.customAnchorPoint = "고급: 사용자 지정 앵커 지점"
L.sourcePoint = "원본 지점"
L.destinationPoint = "대상 지점"
L.drawStrata = "계층"
L.medium = "중간"
L.low = "낮음"

-----------------------------------------------------------------------
-- AltPower.lua
--

L.altPowerTitle = "보조 자원"
L.altPowerDesc = "보조 자원 항목은 보스가 플레이어에게 보조 자원을 제공하는 매우 드문 보스에서만 발동합니다. 이 디스플레이는 당신과 당신의 파티가 얼만큼의 '보조 자원'이 있는지 리스트로 표시합니다. 이 디스플레이를 옮기려면, 아래의 테스트 버튼을 사용하십시오."
L.toggleDisplayPrint = "디스플레이가 다음에 표시됩니다. 이 보스 전투에서 완전히 비활성화하려면 보스 전투 옵션에서 끄도록 전환해야 합니다."
L.disabledDisplayDesc = "디스플레이를 사용하는 모든 모듈에서 디스플레이를 비활성화합니다."
L.test = "시험용"
L.altPowerTestDesc = "보조 자원 디스플레이를 표시해서 움직일수 있게 하고, 보스 전투에서 주로 어떻게 변화하는지를 보여줍니다."
L.yourPowerBar = "나의 자원 바"
L.barColor = "바 색"
L.barTextColor = "바 이름표 색깔"
L.additionalWidth = "추가 너비"
L.additionalHeight = "추가 높이"
L.additionalSizeDesc = "원래의 디스플레이에서 이 슬라이더로 크기를 추가하거나, 박스에 최대 100까지의 숫자를 입력해서 사이즈를 조절할 수 있습니다."
L.yourPowerTest = "나의 자원: %d" -- Your Power: 42
L.yourAltPower = "나의 %s: %d" -- e.g. Your Corruption: 42
L.player = "플레이어 %d" -- Player 7
L.disableAltPowerDesc = "전역 옵션으로 보조 자원 디스플레이를 비활성화하여, 어떠한 보스 전투에서도 보이지 않게 합니다."

-----------------------------------------------------------------------
-- Auras.lua
--

L.auras = "오라" -- Buffs/Debuffs
L.aurasDesc = "BigWigs는 보스 디버프가 적용되었을 때 이를 아이콘으로 표시하여 확인하는 데 도움을 줍니다.\n|cFF33FF99이를 통해 치명적인 디버프를 일반 디버프와 별도로 표시하여 유용하게 활용할 수 있습니다.|r\n\n"
--L.onlyActiveDuringBosses = "Only active during bosses"
--L.onlyActiveDuringBossesDesc = "Enabling this option means you will only ever see debuffs during a boss encounter, and not during trash fights."

L.createTestAura = "테스트 오라 생성"
L.showDispelType = "해제 유형 표시기 표시"
L.showDispelTypeDesc = "해제 유형이 있는 경우 오라에 아이콘을 표시합니다."
L.dispelType = "해제 유형 표시기"
L.iconSize = "아이콘 크기"
L.iconSpacing = "아이콘 간격"
L.showCooldown = "재사용 대기시간 표시"
L.showCooldownText = "재사용 대기시간 텍스트 표시"
L.cooldownDecimalsThreshold = "소수점 표시 기준값"
L.cooldownDecimalsThresholdDesc = "소수점이 표시되어야 하는 초 단위의 기준값."
L.cooldownTextScale = "재사용 대기시간 텍스트 크기"
L.growthDirection = "아이콘 성장 방향"
L.aurasOnYou = "본인에게 적용되는 오라"
L.aurasOnYouDesc = "본인에게 적용되는 오라 아이콘을 사용자 지정합니다.\n\n"
L.aurasOnAnother = "다른 플레이어에게 적용되는 오라"
L.aurasOnAnotherDesc = "특정 플레이어를 선택한 다음 해당 플레이어에게 적용되는 오라 아이콘을 사용자 지정합니다.\n\n"
L.chooseAPlayer = "플레이어 선택"
L.theOtherTank = "탱커 자동 찾기"
L.theOtherTankDesc = "자신을 제외한 파티 내 첫 번째 탱커에게 적용된 보스 디버프를 표시합니다. (현재: %s)"
L.onlyWhenYouAreTank = "자신도 탱커일 때만 표시"
L.playerInYourGroup = "그룹 내 플레이어"
L.tankIndicator = "탱커 표시기"
L.maxIcons = "최대 아이콘 수"
L.maxIconsDesc = "표시할 최대 아이콘 수"
L.aurasHelpTip = "|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|tBigWigs: 이제 보스 디버프를 아이콘으로 확인할 수 있으며, 다른 플레이어(예: 탱커)의 보스 디버프도 확인할 수 있습니다."

L.aurasTestAnchorText = "플레이어\n오라"
L.aurasTestTankAnchorText = "탱커\n오라"

L.auraSounds = "오라 효과음"
L.addAuraSpell = "주문 추가"
L.addAuraSpellDesc = "현재 알고 있는 주문을 이름으로 추가할 수 있지만, 로그에 표시된 주문 ID를 사용하는 것이 항상 가장 좋습니다."
L.invalidSpell = "유효하지 않은 주문"
L.bossDebuffsOnYou = "보스 디버프 적용됨"
L.bossDebuffsOnTank = "탱커에게 적용된 보스 디버프"
L.showCountText = "중첩 수 표시"
L.cooldownText = "재사용 대기 시간"
L.countText = "적용 횟수"
--L.target = "Target"
L.myself = "나"
L.trigger = "발동 조건"
L.remove = "추방"
L.throttle = "속도 조절"
L.throttleDesc = "오라가 활성화 될 때마다 이 소리가 재생되는 간격(초 단위). 0으로 설정하면 오라가 활성화 될 때마다 소리가 재생됩니다."
--L.auraSoundTankDesc = "Detects auras on the first player in your group with the \"tank\" role that isn't you. (현재: %s)"
--L.boss = "Boss"
--L.auraSoundBossDesc = "Detects auras on any unit shown on your boss frames during an encounter."
--L.enemy = "Enemy"
--L.auraSoundEnemyDesc = "Detects auras on visible nameplates (enemy nameplates must be enabled). Cannot distinguish between friendly and hostile nameplates."
--L.confirmRemoveAuraSound = "Are you sure you want to remove the aura sound for |cfffed000%s|r (%d)?"

-----------------------------------------------------------------------
-- AutoReply.lua
--

L.autoReply = "자동 응답"
L.autoReplyDesc = "보스와 전투 중일때 자동으로 귓속말에 응답합니다."
L.responseType = "응답 형식"
L.autoReplyFinalReply = "전투종료시 귓속말"
L.guildAndFriends = "길드원 및 친구들"
L.everyoneElse = "그 외 모두"

L.autoReplyBasic = "보스와 전투하느라 바쁩니다."
L.autoReplyNormal = "'%s'와(과) 전투하느라 바쁩니다."
L.autoReplyAdvanced = "'%s' (%s)와(과) 전투하느라 바쁩니다.현재 %d/%d 명이 생존 중입니다."
L.autoReplyExtreme = "'%s' (%s)와(과) 전투하느라 바쁩니다.현재 %d/%d 명이 생존 중입니다: %s"

L.autoReplyLeftCombatBasic = "더 이상 보스와 싸우고 있지 않습니다."
L.autoReplyLeftCombatNormalWin = "'%s'에게 승리하였습니다."
L.autoReplyLeftCombatNormalWipe = "'%s'에게 전멸하였습니다."
L.autoReplyLeftCombatAdvancedWin = "'%s'에게 %d/%d 명 생존한 채로 승리하였습니다."
L.autoReplyLeftCombatAdvancedWipe = "'%s'에게 %s 에서 전멸하였습니다."

-----------------------------------------------------------------------
-- Bars.lua
--

L.bars = "바"
L.style = "모양"
L.bigWigsBarStyleName_Default = "기본"
L.bigWigsBarStyleName_Blizzard = "블리자드"
L.testBarsBtn = "테스트 바 만들기"
L.testBarsBtn_desc = "당신의 현재 표시 설정으로 테스트용 바를 만듭니다."

L.toggleAnchorsBtnShow = "고정기 표시"
L.toggleAnchorsBtnHide = "고정기 숨김"
L.toggleAnchorsBtnHide_desc = "고정기를 모두 숨겨서 다 그자리에 고정시킵니다."
L.toggleBarsAnchorsBtnShow_desc = "모든 이동 앵커를 표시하여 바를 이동할 수 있게 합니다."

L.emphasizeAt = "다음에 강조... (초)"
L.growingUpwards = "위로 확장"
L.growingUpwardsDesc = "고정기로부터 위 또는 아래로 확장하도록 전환합니다."
L.texture = "텍스쳐"
L.emphasize = L.EMPHASIZE

L.enable = "활성화"
L.move = "이동"
--L.moveDesc = "Moves bars that are close to expiring to the expiring bars anchor. If this option is off, expiring bars will simply change size and color."
--L.moveAt = "Move at... (seconds)"
--L.normalBars = "Normal Bars"
--L.expiringBars = "Expiring Bars"
--L.expiringBarsDesc = "When a normal bar is close to expiring, it automatically becomes an expiring bar. Expiring bars can move to a separate anchor and change size and color to draw your attention."
L.align = "정렬"
L.alignText = "문자 정렬"
L.alignTime = "시간 정렬"
L.time = "시간"
L.timeDesc = "바에 남은 시간을 표시하거나 숨깁니다."
L.textDesc = "바에 문자를 표시하거나 숨깁니다."
L.icon = "아이콘"
L.iconDesc = "바 아이콘을 표시하거나 숨깁니다."
L.iconPosition = "아이콘 위치"
L.iconPositionDesc = "바의 어느 위치에 아이콘이 위치할지 지정합니다."
L.iconTooltip = "아이콘 툴팁"
L.iconTooltipDesc = "아이콘 위에 마우스를 올리면 보스 스킬에 대한 정보가 담긴 툴팁이 표시됩니다."
--L.detachedIcon = "Detached Icon"
--L.iconOffset = "Icon Offset"
--L.iconWidthOffset = "Icon Width Offset"
--L.barHeightOffset = "Bar Height Offset"
L.font = "글꼴"
L.restart = "다시 시작"
--L.restartDesc = "Restarts expiring bars so they start from a full bar again."
L.fill = "채우기"
L.fillDesc = "바를 비우는 대신 채워나갑니다."
L.spacing = "간격"
L.spacingDesc = "각 바 사이의 간격을 조절합니다."
L.visibleBarLimit = "표시되는 바의 수"
L.visibleBarLimitDesc = "동시에 표시할 바의 최대 개수를 설정합니다."

L.localTimer = "지역"
L.timerFinished = "%s: 타이머 [%s] 종료됨."
L.customBarStarted = "%2$s 사용자 %3$s|1이;가; 사용자 설정 바 '%1$s'|1을;를; 시작했습니다."
L.sendCustomBar = "BigWigs 및 DBM 사용자에게 사용자 설정 바 '%s'|1을;를; 보냅니다."

L.requiresLeadOrAssist = "이 기능은 공격대장이나 부공격대장 권한이 필요합니다."
L.encounterRestricted = "이 기능은 보스 전투 진행 중에 사용할 수 없습니다."
L.wrongCustomBarFormat = "잘못된 형식입니다. 올바른 예: /raidbar 20 문자"
L.wrongTime = "유효하지 않은 시간이 지정되었습니다. <시간>은 초 단위 숫자, 분:초 형식, 또는 분m으로 입력할 수 있습니다. 예제 5, 1:20 또는 2m."

L.wrongBreakFormat = "1분에서 60분 사이여야 합니다. 올바른 예제: /break 5"
L.sendBreak = "BigWigs 및 DBM 사용자에게 휴식 타이머를 보냅니다."
L.breakStarted = "%s 사용자 %s|1이;가; 휴식 타이머를 시작했습니다."
L.breakStopped = "%s|1이;가; 휴식 타이머를 취소했습니다."
L.breakBar = "휴식 시간"
L.breakMinutes = "%d분 후 휴식 종료!"
L.breakSeconds = "%d초 후 휴식 종료!"
L.breakFinished = "휴식 시간이 끝났습니다!"

L.indicatorTitle = "주문 표시기"
L.indicatorType_Deadly = "치명적"
L.indicatorType_Bleed = "출혈"
L.indicatorType_Magic = "마법"
L.indicatorType_Dispels = "무효화"
L.indicatorType_Tank = "방어 전담"
L.indicatorType_Healer = "치유 전담"
L.indicatorType_Damager = "딜러"

L.spellIndicatorsPosition = "주문 표시기 위치"
L.spellIndicatorsPositionDesc = "바에서 주문 표시기가 위치할 위치를 선택하세요."
L.spellIndicatorsOffset = "주문 표시기 위치 조정"
L.spellIndicatorSize = "주문 표시기 크기"
L.spellIndicatorSizeDropdown_Large1 = "큰 사이즈 (1개 표시)"
L.spellIndicatorSizeDropdown_Large2 = "큰 사이즈 (2개 표시"
L.spellIndicatorSizeDropdown_Large3 = "큰 사이즈 (3개 표시"
L.spellIndicatorSizeDropdown_Small4 = "작은 사이즈 (4개 표시)"
L.spellIndicatorSizeDropdown_Small2 = "작은 사이즈 (2개 표시)"

-----------------------------------------------------------------------
-- BossBlock.lua
--

L.bossBlock = "보스 기능 차단"
L.bossBlockDesc = "보스 전투 중 차단할 수 있는 다양한 기능들을 설정합니다.\n\n"
L.bossBlockAudioDesc = "보스 전투 중 음소거할 사운드를 설정합니다. \n\n|cff808080회색|r으로 표시된 옵션들은 게임 소리 설정에서 꺼져있습니다.\n\n"
L.movieBlocked = "이 동영상을 본적이 있으므로 건너뜁니다."
L.blockEmotes = "화면 중앙의 감정표현 차단"
L.blockEmotesDesc = "몇몇 보스는 특정 능력에 감정표현을 표시합니다, 이 메시지는 너무 길고 설명적입니다. 우리는 게임 플레이를 방해하지 않으면서 당신이 특별한 행동을 하지 않아도 되는, 작고 더 알맞은 메시지를 만들려고 노력합니다.\n\n참고하세요: 보스 감정표현를 읽고 싶다면 여전히 대화에서 확인할 수 있습니다."
L.blockMovies = "반복되는 동영상 차단"
L.blockMoviesDesc = "보스 전투 동영상이 한번만 재생되도록 허용합니다 (각 한번씩 볼수 있도록) 그 후엔 차단됩니다."
L.blockFollowerMission = "추종자 임무 알림 차단" -- Rename to follower mission
L.blockFollowerMissionDesc = "추종자 임무 알림은 여러가지를 표시하지만 주로 모험이 완료되었을 때 표시합니다.\n\n이 알림들은 보스 전투 중 UI의 중요한 부분을 가릴 수 있으므로 차단하는 것을 권장합니다."
L.blockGuildChallenge = "길드 도전 알림 차단"
L.blockGuildChallengeDesc = "길드 도전 알림은 여러가지를 표시하지만 주로 당신의 길드 파티의 영웅 던전이나 도전 모드 던전 완료를 표시합니다.\n\n이 알림들은 보스 전투 중 UI의 중요한 부분을 가릴 수 있으므로 차단하는 것을 권장합니다."
L.blockSpellErrors = "주문 실패 메시지 차단"
L.blockSpellErrorsDesc = "일반적으로 화면 상단에 표시되는 \"마법이 아직 준비되지 않았습니다\" 같은 메시지를 차단합니다."
L.blockZoneChanges = "지역 변경 메시지 차단"
L.blockZoneChangesDesc = "'|cFF33FF99스톰윈드|r' 또는 '|cFF33FF99오그리마|r'와 같이, 새로운 지역으로 이동할 경우 화면의 중상단에 나타나는 메시지를 차단합니다."
L.audio = "음성"
L.music = "배경음악"
L.ambience = "환경 소리"
L.sfx = "효과음"
L.errorSpeech = "오류 음성"
L.disableMusic = "배경음악 끄기 (권장)"
L.disableAmbience = "환경 소리 끄기 (권장)"
L.disableSfx = "효과음 끄기 (권장하지 않음)"
L.disableErrorSpeech = "오류 음성 음소거(권장)"
L.disableAudioDesc = "게임 소리 설정에서 '%s' 설정이 꺼지고 전투가 끝난 후에 다시 켜집니다. BigWigs의 알림 소리에 더 집중하는데 도움이 됩니다."
L.blockTooltipQuests = "툴팁에서 퀘스트 목표 표시를 숨깁니다."
L.blockTooltipQuestsDesc = "보스를 처치하는 퀘스트를 진행 중인 경우 해당 보스에 마우스를 올렸을 때 보통 '0/1 완료' 같은 문구가 툴팁에 표시됩니다. 전투 중에 이 문구들을 숨김으로써 툴팁의 크기가 너무 크게 확장되는 것을 방지합니다."
L.blockObjectiveTracker = "퀘스트 추적기 숨김"
L.blockObjectiveTrackerDesc = "보스 전투 중에 퀘스트 추적기를 숨겨서 화면의 여유 공간을 넓힙니다.\n\n신화 쐐기돌이나 업적을 추적 중일 때는 숨기지 않습니다."

L.blockTalkingHead = "'말하는 머리' NPC 대사 팝업 숨기기"
L.blockTalkingHeadDesc = "'말하는 머리' 는 npc머리를 가지고있는 팝업 대화 박스입니다. |cffff4411가끔|r NPC가 대사를 할때 화면 중앙 하단쪽에 표시됩니다.\n\n어떤 경우에 이 기능의 표시 기능을 숨길지 상황을 선택할수 있습니다.\n\n|cFF33FF99주의점:|r\n 1) 이 기능은 npc의 목소리는 끊기지 않고 재생할 것입니다.\n 2) 안전하게 특정 머리들만 안보이게 될 것입니다. 일회성 퀘스트같이 특별한 머리들은 계속 보일 것입니다."
L.blockTalkingHeadDungeons = "일반 및 명웅 던전"
L.blockTalkingHeadMythics = "신화 및 쐐기돌 던전"
L.blockTalkingHeadRaids = "레이드"
L.blockTalkingHeadTimewalking = "시간여행 (던전 및 레이드)"
L.blockTalkingHeadScenarios = "시나리오"
L.blockTalkingHeadDelves = "구렁"

L.redirectPopups = "BigWigs 메시지에 표시되는 팝업 배너"
L.redirectPopupsDesc = "화면 중앙에 나타나는 '|cFF33FF99금고 슬롯이 잠금 해제됨|r' 등의 팝업 배너가 대신 BigWigs 메시지로 표시됩니다. 이러한 배너는 크기가 크고, 오래 지속되며, 클릭을 방해할 수 있습니다."
L.redirectPopupsColor = "표시되는 팝업 배너의 색상"
L.blockDungeonPopups = "던전 팝업 배너 차단"
L.blockDungeonPopupsDesc = "던전에 입장할 때 표시되는 팝업 배너는 때때로 매우 긴 텍스트를 포함할 수 있습니다. 이 기능을 활성화하면 이러한 팝업 배너가 완전히 차단됩니다."
L.itemLevel = "아이템 레벨: %d"
L.newRespawnPoint = "새로운 부활 지점"
L.playerLevel = "%d 레벨"

L.userNotifySfx = "보스 기능 차단으로 비활성화된 사운드 효과를 강제로 다시 활성화합니다."
L.userNotifyMusic = "보스 기능 차단으로 비활성화된 배경음악를 강제로 다시 활성화합니다."
L.userNotifyAmbience = "보스 기능 차단으로 비활성화된 환경 소리를 강제로 다시 활성화합니다."
L.userNotifyErrorSpeech = "보스 기능 차단으로 비활성화된 오류 음성을 강제로 다시 활성화합니다."

L.subzone_grand_bazaar = "대시장" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_port_of_zandalar = "잔달라 항구" -- Battle of Dazar'alor raid (Battle for Azeroth)
L.subzone_eastern_transept = "동쪽 회랑" -- Auchindoun dungeon (Warlords of Draenor)

-----------------------------------------------------------------------
-- Colors.lua
--

L.colors = "색상"

L.text = "문자"
L.textShadow = "문자 그림자"
L.expiring_normal = "일반"
--L.expiring = "Expiring"
L.emphasized = "강조"

L.resetColorsDesc = "위의 색상을 기본 색상으로 초기화합니다."
L.resetAllColorsDesc = "보스 전투 설정에 사용자 설정 색상을 적용했다면, 이 버튼은 여기에 정의된 색상이 대신 사용되도록 모두 초기화합니다."

L.red = "빨강"
L.redDesc = "일반적인 경보"
L.blue = "파랑"
L.blueDesc = "디버프가 적용되는 등 자신에게 직접적으로 영향을 미치는 사항에 대한 경고."
L.orange = "주황"
L.yellow = "노랑"
L.green = "초록"
L.greenDesc = "디버프가 제거되는 등 좋은 일이 발생하면 경고."
L.cyan = "청록"
L.cyanDesc = "다음 단계로 넘어가는 등 전투 상태의 변화에 ​​대한 경고."
L.purple = "보라"
L.purpleDesc = "탱커 디버프 중첩 등 탱커 관련 능력에 대한 경고."

-----------------------------------------------------------------------
-- Countdown.lua
--

L.textCountdown = "문자 초읽기"
L.textCountdownDesc = "초읽기 중에 시각적 카운터를 표시합니다."
L.countdownColor = "초읽기 색상"
L.countdownVoice = "초읽기 음성"
L.countdownTest = "초읽기 테스트"
L.countdownAt = "초읽기 시작... (초)"
L.countdownAt_desc = "초읽기가 몇 초 전부터 시작될 지 선택하세요."
L.countdown = "초읽기"
L.countdownDesc = "음성과 텍스트 초읽기에 관련된 기능입니다. 기본적으로 활성화되어 있는 경우는 드물지만, 특정 보스 전투 설정에서 모든 보스 능력에 대해 카운트다운을 활성화할 수 있습니다."
L.countdownAudioHeader = "음성 초읽기"
L.countdownTextHeader = "문자 초읽기"
L.resetCountdownDesc = "위의 모든 초읽기 관련 설정들을 기본값으로 초기화합니다."
L.resetAllCountdownDesc = "위의 초읽기 관련 설정들은 물론 보스 별 설정에서 따로 사용자 지정된 초읽기 음성들 역시 기본값으로 초기화합니다."

-----------------------------------------------------------------------
-- InfoBox.lua
--

L.infobox_short = "정보 상자"

-----------------------------------------------------------------------
-- Messages.lua
--

L.sinkDescription = "이 애드온의 출력을 BigWigs 메시지 디스플레이에 출력합니다. 이 디스플레이는 아이콘과 색상, 그리고 동시에 4개의 메시지 출력을 지원합니다. 새롭게 삽입된 메시지는 사용자에게 알리기 위해 크기가 커졌다가 다시 빠르게 줄어듭니다."
L.emphasizedSinkDescription = "이 애드온의 출력을 BigWigs 강조 메시지 디스플레이에 출력합니다. 이 디스플레이는 문자와 색상, 그리고 동시에 하나의 메시지 출력을 지원합니다."
L.toggleMessagesAnchorsBtnShow_desc = "모든 이동 앵커를 표시하여 메시지를 이동할 수 있게 합니다."

L.testMessagesBtn = "테스트 메시지 생성"
L.testMessagesBtn_desc = "현재 디스플레이 설정을 테스트할 메시지를 생성합니다."

L.bwEmphasized = "BigWigs 강조"
L.messages = "메시지"
L.emphasizedMessages = "강조 메시지"
L.emphasizedDesc = "강조 메시지는 화면 중앙에 큰 메시지로 표시되어 플레이어의 주의를 끌기 위한 것입니다. 기본적으로 활성화되어 있는 경우는 드물지만, 특정 보스 전투 설정에서 모든 보스 능력에 대해 활성화할 수 있습니다."
L.uppercase = "대문자"
L.uppercaseDesc = "모든 강조 메시지들이 대문자로 표시됩니다."

L.useIcons = "아이콘 사용"
L.useIconsDesc = "메시지 옆에 아이콘을 표시합니다."
L.classColors = "직업 색상"
L.classColorsDesc = "메세지에 플레이어 이름이 포함될때가 있습니다. 이 옵션을 활성화하면 그 플레이어들의 이름을 직업 색상으로 표시합니다."
L.chatFrameMessages = "대화 창 메시지"
L.chatFrameMessagesDesc = "모든 BigWigs 메시지를 표시 설정과 더불어 기본 대화 창에도 출력합니다."
L.chatFrameChoice = "채팅 프레임 선택"
L.chatFrame = "채팅 프레임 %d: %s" -- "Chat Frame 1: General" or "Chat Frame 2: Combat Log" etc.

L.fontSize = "글꼴 크기"
L.none = "없음"
L.thin = "얇은"
L.thick = "두꺼운"
L.outline = "외곽선"
L.monochrome = "단색"
L.monochromeDesc = "단색 상태 사용을 전환하여, 글꼴 경계의 모든 다듬기를 제거합니다."
L.fontColor = "글꼴 색상"
L.slugRendering = "slug 렌더링"
L.slugRenderingDesc = "글꼴은 slug 라이브러리를 사용하여 렌더링됩니다. 이로 인해 글꼴이 큰 크기에서 더 선명하게 보일 수 있지만 윤곽선의 크기가 변경될 수 있습니다. |cFF33FF99자세한 내용은 sluglibrary.com을 참조하세요.|r"

L.displayTime = "표시 시간"
L.displayTimeDesc = "메시지를 표시할 시간, 초 단위"
L.fadeTime = "서서히 사라질 시간"
L.fadeTimeDesc = "메시지를 서서히 없앨 시간, 초 단위"

L.messagesOptInHeaderOff = "보스 모드 메시지 '선택 활성화' 모드: 이 옵션을 활성화하면 모든 보스 모듈에서 메시지가 비활성화됩니다.\n\n원하는 메시지만 각 모듈에서 수동으로 활성화해야 합니다.\n\n"
L.messagesOptInHeaderOn = "보스 모드 메시지 '선택 활성화' 모드가 |cFF33FF99활성화|r되었습니다. 보스 모드 메시지를 보려면 특정 보스 능력 설정에 들어가서 '|cFF33FF99메시지|r' 옵션을 활성화하세요.\n\n"
L.messagesOptInTitle = "보스 모드 메시지 '선택 활성화' 모드"
L.messagesOptInWarning = "|cffff4411경고!|r\n\n'선택 활성화' 모드를 활성화하면 모든 보스 모듈에서 메시지가 비활성화됩니다. 원하는 메시지만 각 모듈에서 수동으로 활성화해야 합니다.\n\nUI가 재시작됩니다. 계속하시겠습니까?"

-----------------------------------------------------------------------
-- Nameplates.lua
--

L.nameplates = "이름표"
L.testNameplateIconBtn = "테스트 아이콘 표시"
L.testNameplateIconBtn_desc = "현재 표시 설정을 테스트할 수 있도록 대상 이름표에 테스트 아이콘을 생성합니다."
L.testNameplateTextBtn = "텍스트 테스트 표시"
L.testNameplateTextBtn_desc = "현재 텍스트 설정을 테스트할 수 있도록 대상 이름표에 테스트 텍스트를 생성합니다."
L.stopTestNameplateBtn = "테스트 중지"
L.stopTestNameplateBtn_desc = "이름표의 아이콘 및 텍스트 테스트를 중지합니다."
L.noNameplateTestTarget = "이름표 기능을 테스트하려면 공격 가능한 적대적인 대상을 선택해야 합니다."
L.anchoring = "설정"
L.growStartPosition = "성장 시작 위치"
L.growStartPositionDesc = "첫 번째 아이콘의 시작 위치를 설정합니다."
L.growDirection = "성장 방향"
L.growDirectionDesc = "시작 위치에서 아이콘이 성장하는 방향을 설정합니다."
L.iconSpacingDesc = "각 아이콘 사이의 간격을 변경합니다."
L.nameplateIconSettings = "아이콘 설정"
L.keepAspectRatio = "비율 유지"
L.keepAspectRatioDesc = "아이콘의 비율을 1:1로 유지하여 프레임 크기에 맞게 늘어나지 않도록 합니다."
L.iconColor = "아이콘 색상"
L.iconColorDesc = "아이콘 텍스처의 색상을 변경합니다."
L.desaturate = "채도 감소"
L.desaturateDesc = "아이콘 텍스처의 채도를 감소시킵니다."
L.zoom = "줌"
L.zoomDesc = "아이콘 텍스처를 확대합니다."
L.showBorder = "테두리 표시"
L.showBorderDesc = "아이콘 주위에 테두리를 표시합니다."
L.border = "테두리"
L.borderColor = "테두리 색상"
L.borderSize = "테두리 크기"
L.borderOffset = "테두리 위치 조정"
L.borderName = "테두리 이름"
L.borderDispelColor = "해제 유형별 테두리 색상"
L.showNumbers = "숫자 표시"
L.showNumbersDesc = "아이콘에 숫자 표시."
L.cooldown = "쿨다운"
L.cooldownEmphasizeHeader = "기본적으로 강조 기능은 비활성화되어 있습니다(0초). 1초 이상으로 설정하면 강조 기능이 활성화됩니다. 이렇게 하면 해당 숫자에 다른 글꼴 색상과 글꼴 크기를 설정할 수 있습니다."
L.showCooldownSwipe = "회전 애니메이션 표시"
L.showCooldownSwipeDesc = "쿨다운이 활성화된 경우 아이콘에 회전 애니메이션을 표시합니다."
L.showCooldownEdge = "가장자리 표시"
L.showCooldownEdgeDesc = "쿨다운이 활성화된 경우 가장자리를 표시합니다."
L.inverse = "반전"
L.inverseSwipeDesc = "쿨다운 애니메이션을 반전시킵니다."
L.glow = "반짝임"
L.enableExpireGlow = "만료 반짝임 활성화"
L.enableExpireGlowDesc = "쿨다운이 만료된 경우 아이콘 주위에 반짝임를 표시합니다."
L.glowColor = "반짝임 색상"
L.glowType = "반짝임 유형"
L.glowTypeDesc = "아이콘 주위에 표시되는 반짝임 유형을 변경합니다."
L.nameplateTextSettings = "텍스트 설정"
L.fixate_test = "테스트 텍스트" -- Text that displays to test on the frame
L.glowAt = "반짝임 시작 (초)"
L.glowAt_desc = "반짝임이 시작될 때 재사용 대기시간이 몇 초 남았는지 선택합니다."
L.offsetX = "X 위치 조정"
L.offsetY = "Y 위치 조정"
L.headerIconSizeTarget = "현재 대상의 아이콘 크기"
L.headerIconSizeOthers = "다른 모든 대상의 아이콘 크기"
L.headerIconPositionTarget = "현재 대상의 아이콘 위치"
L.headerIconPositionOthers = "다른 모든 대상의 아이콘 위치"

-- Glow types as part of LibCustomGlow
L.pixelGlow = "픽셀 반짝임"
L.autocastGlow = "자동시전 반짝임"
L.buttonGlow = "버튼 반짝임"
L.procGlow = "발동 반짝임"
L.speed = "속도"
L.animation_speed_desc = "반짝임 애니메이션이 재생되는 속도."
L.lines = "선"
L.lines_glow_desc = "반짝임 애니메이션에서 선의 개수."
L.intensity = "강도"
L.intensity_glow_desc = "반짝임 효과의 강도. 높을수록 더 많은 반짝임이 나타납니다."
L.length = "길이"
L.length_glow_desc = "반짝임 애니메이션에서 선의 길이."
L.thickness = "굵기"
L.thickness_glow_desc = "반짝임 애니메이션에서 선의 굵기."
L.scale = "크기"
L.scale_glow_desc = "애니메이션에서 반짝임의 크기."
L.startAnimation = "애니메이션 시작"
L.startAnimation_glow_desc = "이 반짝임은 시작 애니메이션을 가지고 있으며, 애니메이션의 활성화/비활성화를 설정합니다."

L.nameplateOptInHeaderOff = "\n\n\n\n보스 모드 이름표 '선택 활성화' 모드: 이 옵션을 활성화하면 모든 보스 모듈에서 이름표가 비활성화됩니다.\n\n원하는 이름표만 각 모듈에서 수동으로 활성화해야 합니다.\n\n"
L.nameplateOptInHeaderOn = "\n\n\n\n보스 모드 이름표 '선택 활성화' 모드가 |cFF33FF99활성화|r되었습니다. 보스 모드 이름표를 보려면 특정 보스 능력 설정에 들어가서 '|cFF33FF99이름표|r' 옵션을 활성화하세요.\n\n"
L.nameplateOptInTitle = "보스 모드 이름표 '선택 활성화' 모드"
L.nameplateOptInWarning = "|cffff4411경고!|r\n\n'선택 활성화' 모드를 활성화하면 모든 보스 모듈에서 이름표가 비활성화됩니다. 원하는 이름표만 각 모듈에서 수동으로 활성화해야 합니다.\n\nUI가 재시작됩니다. 계속하시겠습니까?"

-----------------------------------------------------------------------
-- Proximity.lua
--

L.customRange = "사용자 설정 거리 표시기"
L.proximityTitle = "%d미터 / %d 플레이어" -- yd = yards (short)
L.proximity_name = "근접"
L.soundDelay = "소리 지연"
L.soundDelayDesc = "누군가 당신과 가까이 있을 때 BigWigs에 지정된 소리의 반복 재생 간격을 지정합니다."

L.close = "닫기"
L.closeProximityDesc = "근접 디스플레이를 닫습니다.\n\n모든 보스 전투에서 완전히 비활성화하려면, 관련 보스 모듈의 옵션에서 '근접' 옵션을 꺼야합니다."
L.lock = "잠그기"
L.lockDesc = "이동과 크기 변경을 방지하도록 디스플레이를 위치에 잠급니다."
L.title = "제목"
L.titleDesc = "제목을 표시하거나 숨깁니다."
L.background = "배경"
L.backgroundDesc = "배경을 표시하거나 숨깁니다."
L.toggleSound = "소리 사용 전환"
L.toggleSoundDesc = "다른 플레이어와 너무 가깝게 있을 때 근접 창의 알림음 사용 여부를 전환합니다."
L.soundButton = "소리 버튼"
L.soundButtonDesc = "소리 버튼을 표시하거나 숨깁니다."
L.closeButton = "닫기 버튼"
L.closeButtonDesc = "닫기 버튼을 표시하거나 숨깁니다."
L.showHide = "표시/숨기기"
L.abilityName = "능력 이름"
L.abilityNameDesc = "창 상단의 능력 이름을 표시하거나 숨깁니다."
L.tooltip = "툴팁"
L.tooltipDesc = "근접 디스플레이가 보스 전투 능력과 직접 연관되어 있을 때 주문 툴팁을 표시하거나 숨깁니다."

-----------------------------------------------------------------------
-- Pull.lua
--

L.countdownType = "초읽기 유형"
L.combatLog = "자동 전투 기록"
L.combatLogDesc = "전투 예정 타이머 시작부터 보스 전투 종료로 타이머가 끝날 때까지의 전투 기록을 자동으로 켭니다."

L.pull = "전투 예정"
L.engageSoundTitle = "보스 전투가 시작되면 사운드 재생"
L.pullStartedSoundTitle = "전투 예정 타이머가 시작되었을때 소리 재생"
L.pullStartedMessageTitle = "전투 예정 타이머가 시작될 때 메시지 표시"
L.pullFinishedSoundTitle = "전투 예정 타이머가 끝났을때 소리 재생"
L.pullStartedBy = "%s에 의해 풀 타이머가 시작되었습니다."
L.pullStopped = "%s|1이;가; 전투 예정 타이머를 취소했습니다."
L.pullStoppedCombat = "전투가 이미 시작되었기 때문에 전투 예정 타이머가 취소되었습니다."
L.pullIn = "%d초 후 전투 시작"
L.sendPull = "그룹에 풀 타이머를 전송합니다."
L.wrongPullFormat = "잘못된 풀 타이머 형식입니다. 올바른 예: /pull 5"
L.countdownBegins = "초읽기 시작"
L.countdownBegins_desc = "전투 시작 초읽기가 몇 초 전부터 시작될 지 선택하세요."
L.pullExplainer = "\n|cFF33FF99/pull|r은 일반적인 풀 타이머를 시작합니다.\n|cFF33FF99/pull 7|r은 7초 풀 타이머를 시작합니다. 원하는 숫자를 사용할 수 있습니다.\n또는 아래에 키 설정을 할 수도 있습니다.\n\n"
L.pullKeybindingDesc = "풀 타이머를 시작하기 위한 키 설정을 선택하세요."

-----------------------------------------------------------------------
-- RaidIcon.lua
--

L.icons = "징표"
L.raidIconsDescription = "일부 보스 전투에서는 폭탄형 능력처럼 특정 플레이어를 지정하거나, 쫓기는 플레이어, 혹은 다른 방식으로 주목해야 하는 플레이어가 있을 수 있습니다. 이곳에서는 이런 플레이어를 표시할 때 사용할 공격대 징표를 직접 지정할 수 있습니다.\n\n|cffff4411참고: 플레이어가 이미 수동으로 표시된 경우 BigWigs은 해당 플레이어의 징표를 변경하지 않습니다.|r"
L.primary = "첫번째"
L.primaryDesc = "첫 번째로 사용할 공격대 징표."
L.secondary = "두번째"
L.secondaryDesc = "두 번째로 사용할 공격대 징표."

-----------------------------------------------------------------------
-- Sound.lua
--

L.Sounds = "소리"
L.soundsDesc = "BigWigs은 '주 음량' 소리 채널로 모든 소리를 재생합니다. 소리가 너무 작거나 너무 크다면, 와우의 소리 설정에 들어가서 '주 음량' 을 알맞게 조정하십시오.\n\n아래에선 특별한 상황에서 나오는 다양한 소리들을 설정하거나, '없음'으로 설정해서 비활성화 할 수 있습니다. 특성 보스의 능력의 소리만 바꾸고 싶다면, 보스 전투 설정에서 바꾸십시오.\n\n"
L.oldSounds = "예전 소리들"

L.Alarm = "알람"
L.Info = "정보"
L.Alert = "경보"
L.Long = "길게"
L.Warning = "경고"
L.onyou = "나에게 적용되는 주문, 강화 효과, 약화 효과"
L.underyou = "내 밑의 \"바닥\"을 피해야 할 때"
L.privateaura = "'비공개 오라'가 당신에게 있을 때"

L.customSoundDesc = "모듈이 제공한 소리 대신에 선택된 사용자 설정 소리를 재생합니다."
L.resetSoundDesc = "소리에 관련된 모든 설정을 기본값으로 초기화합니다."
L.resetAllCustomSound = "보스 전투 설정에 대해 사운드를 사용자 지정한 경우, 이 버튼을 누르면 모든 사운드가 재설정되어 여기에 정의된 사운드가 대신 사용됩니다."
L.soundResetPrint = "모듈 '|cFF436EEE%s|r'에서 더 이상 존재하지 않는 '|cFF436EEE%s|r'이라는 사용자 지정 사운드를 사용하고 있습니다. 기본값으로 재설정합니다."

-----------------------------------------------------------------------
-- Statistics.lua
--

L.bossStatistics = "보스 통계"
L.bossStatsDescription = "승리 횟수, 패배 횟수, 첫 승리 날짜, 가장 빠른 승리 등 다양한 보스 관련 통계가 기록됩니다. 이러한 통계는 각 보스의 설정 화면에서 확인할 수 있지만, 기록된 통계가 없는 보스의 경우 숨겨집니다."
L.createTimeBar = "'최고 기록' 바 표시"
L.bestTimeBar = "최고 기록"
L.healthPrint = "생명력: %s."
L.healthFormat = "%s (%.1f%%)"
L.chatMessages = "대화 메시지"
L.newFastestVictoryOption = "새로운 가장 빠른 승리"
L.victoryOption = "당신이 승리했습니다"
L.defeatOption = "당신이 패배했습니다"
L.bossHealthOption = "보스 생명력"
L.bossVictoryPrint = "'%s'에게 %s 후 승리했습니다." -- You were victorious against 'BOSS_NAME' after COMBAT_DURATION.
L.bossDefeatPrint = "'%s'에게 %s 후 패배했습니다." -- You were defeated by 'BOSS_NAME' after COMBAT_DURATION.
L.newFastestVictoryPrint = "새로운 최고 승리 시간: (-%s)" -- New fastest victory: (-COMBAT_DURATION)

-----------------------------------------------------------------------
-- Timeline.lua
--

L.timeline = "타임라인"
L.blizzTimelineSettings = "블리자드 타임라인 설정"
L.blizzTimelineSettingsNote = "|cffff4411이 옵션은 블리자드 설정을 제어하며 편의를 위해 제공됩니다.|r"
L.enableBlizzTimeline = "블리자드 타임라인 활성화"
L.enableBlizzTimelineDesc = "이 옵션을 활성화하면 모든 보스 전투 타이머가 블리자드 타임라인에 표시됩니다."
L.show_bars = "바 표시"
L.bigwigsEnhancedTimers = "BigWigs 향상된 타이머를 BigWigs 바 형태로 표시 |cFF33FF99(권장)|r"
L.blizzBasicAsBars = "블리자드 기본 타이머를 BigWigs 바 형태로 표시"
L.blizzBasicAsBlizzTimeline = "블리자드 기본 타이머를 블리자드 타임라인에 표시"
L.developerMode = "개발자 모드"
L.enhancedModeWarning = "경고!\n\n고급 모드를 비활성화하면 다음과 같은 BigWigs의 많은 기능이 사용 불가능해집니다:\n\n바 색상, 주문 이름 변경, 카운터, 사용자 지정 사운드/음성, 카운트다운, 바 표시/숨기기, 추가 메시지 등."
L.blizzTimelineEnhancedWarning = "경고!\n\n블리자드 타임라인은 BigWigs의 고급 기능을 지원하지 않습니다. 주문 이름이 변경되지 않으며, 타이머가 정확하게 표시되지 않을 수 있습니다.\n\n정말 활성화하시겠습니까?"

-----------------------------------------------------------------------
-- Victory.lua
--

L.Victory = "승리"
L.victoryHeader = "보스와의 전투에서 승리한 후 취해야 할 작업을 구성합니다."
L.victorySound = "승리 소리 재생하기"
L.victoryMessages = "보스 처치 메시지 표시"
L.victoryMessageBigWigs = "BigWigs 메시지 표시"
L.victoryMessageBigWigsDesc = "BigWigs 메시지는 단순한 \"보스를 처치했습니다\" 메시지입니다."
L.victoryMessageBlizzard = "블리자드 메시지 표시"
L.victoryMessageBlizzardDesc = "블리자드 메시지는 화면 중앙의 아주 큰 \"보스 처치\" 애니메이션입니다."
L.defeated = "%s|1을;를; 처치했습니다"

-----------------------------------------------------------------------
-- Wipe.lua
--

L.wipe = "전멸"
L.wipeSoundTitle = "전멸했을 때 소리 재생"
L.respawn = "재생성"
L.showRespawnBar = "재생성 바 표시"
L.showRespawnBarDesc = "보스에서 전멸 후에 보스 재생성까지 남은 시간을 보여주는 바를 표시합니다."
