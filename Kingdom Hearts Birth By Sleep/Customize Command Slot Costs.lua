LUAGUI_NAME = "Customize Command Slot Costs"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Customize Command Slot Costs"

IsEpicGLVersion = 0x68D229
IsSteamGLVersion = 0x68D451
IsSteamJPVersion = 0x68C401


function _OnInit()
	if ENGINE_TYPE == "BACKEND" then
	epicgames = 0
	stmgames = 0
	stmjpgames = 0
	end
end

function _OnFrame()
	if ReadLong(IsEpicGLVersion) == 0x7265737563697065 and epicgames == 0 then
		epicgames = 1
		ConsolePrint("Customize Command Slot Costs (EPIC GL) - installed")
	end
	
	if ReadLong(IsSteamGLVersion) == 0x7265737563697065 and stmgames == 0 then
		stmgames = 1
		ConsolePrint("Customize Command Slot Costs (Steam GL) - installed")
	end
	
	if ReadLong(IsSteamJPVersion) == 0x7265737563697065 and stmjpgames == 0 then
		stmjpgames = 1
		ConsolePrint("Customize Command Slot Costs (Steam JP) - installed")
	end

---------- Epic Games Version
if epicgames == 1 then
	CommandTable = 0x812080
	None = CommandTable+0x3884
	Attack = CommandTable+0x389C
	Blitz01 = CommandTable+0x38B4
	Blitz02 = CommandTable+0x38CC
	Blitz03 = CommandTable+0x38E4
	Blitz04 = CommandTable+0x38FC
	Blitz05 = CommandTable+0x3914
	Blitz06 = CommandTable+0x392C
	Barrage07 = CommandTable+0x3944
	Barrage08 = CommandTable+0x395C
	Barrage09 = CommandTable+0x3974
	Barrage10 = CommandTable+0x398C
	Barrage11 = CommandTable+0x39A4
	Barrage12 = CommandTable+0x39BC
	Barrage13 = CommandTable+0x39D4
	Barrage14 = CommandTable+0x39EC
	Combo15 = CommandTable+0x3A04
	Finish = CommandTable+0x3A1C
	CriticalImpact = CommandTable+0x3A34
	Spellweaver = CommandTable+0x3A4C
	SpeedRave = CommandTable+0x3A64
	FireBlazer = CommandTable+0x3A7C
	DiamondDust = CommandTable+0x3A94
	ThunderBolt = CommandTable+0x3AAC
	Cyclone = CommandTable+0x3AC4
	BladeCharge = CommandTable+0x3ADC
	SkyRider = CommandTable+0x3AF4
	RockBreaker = CommandTable+0x3B0C
	GhostDrive = CommandTable+0x3B24
	RhythmMixer = CommandTable+0x3B3C
	DarkImpulse = CommandTable+0x3B54
	WingBlade = CommandTable+0x3B6C
	IceBlast = CommandTable+0x3B84
	DLink1 = CommandTable+0x3B9C
	DLink2 = CommandTable+0x3BB4
	DLink3 = CommandTable+0x3BCC
	DLink4 = CommandTable+0x3BE4
	DLink5 = CommandTable+0x3BFC
	DLink6 = CommandTable+0x3C14
	DLink7 = CommandTable+0x3C2C
	DLink8 = CommandTable+0x3C44
	DLink9 = CommandTable+0x3C5C
	DLink10 = CommandTable+0x3C74
	DLink11 = CommandTable+0x3C8C
	DLink12 = CommandTable+0x3CA4
	DLink13 = CommandTable+0x3CBC
	Combo17 = CommandTable+0x3CD4
	DLink17 = CommandTable+0x3CEC
	DLink1R = CommandTable+0x3D04
	DLink2R = CommandTable+0x3D1C
	DLink3R = CommandTable+0x3D34
	DLink4R = CommandTable+0x3D4C
	DLink5R = CommandTable+0x3D64
	DLink6R = CommandTable+0x3D7C
	DLink7R = CommandTable+0x3D94
	DLink8R = CommandTable+0x3DAC
	DLink9R = CommandTable+0x3DC4
	DLink10R = CommandTable+0x3DDC
	DLink11R = CommandTable+0x3DF4
	DLink12R = CommandTable+0x3E0C
	DLink13R = CommandTable+0x3E24
	FinishV01 = CommandTable+0x3E3C
	FinishA02 = CommandTable+0x3E54
	FinishT03 = CommandTable+0x3E6C
	FinishV11 = CommandTable+0x3E84
	FinishA12 = CommandTable+0x3E9C
	FinishT13 = CommandTable+0x3EB4
	FinishC14 = CommandTable+0x3ECC
	FinishC15 = CommandTable+0x3EE4
	FinishV21 = CommandTable+0x3EFC
	FinishA22 = CommandTable+0x3F14
	FinishT23 = CommandTable+0x3F2C
	FinishC24 = CommandTable+0x3F44
	FinishC25 = CommandTable+0x3F5C
	FinishC26 = CommandTable+0x3F74
	FinishC27 = CommandTable+0x3F8C
	FinishV31 = CommandTable+0x3FA4
	FinishA32 = CommandTable+0x3FBC
	FinishT33 = CommandTable+0x3FD4
	FinishC34 = CommandTable+0x3FEC
	FinishC35 = CommandTable+0x4004
	FinishC36 = CommandTable+0x401C
	FinishV41 = CommandTable+0x4034
	FinishA42 = CommandTable+0x404C
	FinishT43 = CommandTable+0x4064
	FinishC44 = CommandTable+0x407C
	FinishC45 = CommandTable+0x4094
	FinishC46 = CommandTable+0x40AC
	Celestial = CommandTable+0x40C4
	TeleportBlast = CommandTable+0x40DC
	DestroyArts = CommandTable+0x40F4
	QuickBlitz = CommandTable+0x410C
	Blitz = CommandTable+0x4124
	MagicHour = CommandTable+0x413C
	MeteorBurst = CommandTable+0x4154
	SlidingDash = CommandTable+0x416C
	FireDash = CommandTable+0x4184
	DarkHaze = CommandTable+0x419C
	SonicRave = CommandTable+0x41B4
	ChaosRave = CommandTable+0x41CC
	Zantetsuken = CommandTable+0x41E4
	StrikeRaid = CommandTable+0x41FC
	FreezeRaid = CommandTable+0x4214
	TreasureRaid = CommandTable+0x422C
	SparkRaid = CommandTable+0x4244
	WindRaid = CommandTable+0x425C
	FireSurge = CommandTable+0x4274
	BarrierSurge = CommandTable+0x428C
	ThunderSurge = CommandTable+0x42A4
	AerialSlam = CommandTable+0x42BC
	SoloArcanum = CommandTable+0x42D4
	LastArcanum = CommandTable+0x42EC
	TimeSplicer = CommandTable+0x4304
	PoisonBlade = CommandTable+0x431C
	WishBlade = CommandTable+0x4334
	BlizzardBlade = CommandTable+0x434C
	StunBlade = CommandTable+0x4364
	SlotBlade = CommandTable+0x437C
	FireStrike = CommandTable+0x4394
	ConfuseStrike = CommandTable+0x43AC
	BindStrike = CommandTable+0x43C4
	TornadoStrike = CommandTable+0x43DC
	BrutalForce = CommandTable+0x43F4
	MagneSpiral = CommandTable+0x440C
	Salvation = CommandTable+0x4424
	Kamaitachi = CommandTable+0x443C
	Kishikaisei = CommandTable+0x4454
	MagneBreaker = CommandTable+0x446C
	GaiaImpact = CommandTable+0x4484
	Sutemi = CommandTable+0x449C
	BreakTime = CommandTable+0x44B4
	Fire = CommandTable+0x44CC
	Fira = CommandTable+0x44E4
	Firaga = CommandTable+0x44FC
	DarkFiraga = CommandTable+0x4514
	FiragaStorm = CommandTable+0x452C
	TripleFiraga = CommandTable+0x4544
	SlowFiraga = CommandTable+0x455C
	Blizzard = CommandTable+0x4574
	Blizzara = CommandTable+0x458C
	Blizzaga = CommandTable+0x45A4
	TripleBlizzaga = CommandTable+0x45BC
	Thunder = CommandTable+0x45D4
	Thundra = CommandTable+0x45EC
	Thundaga = CommandTable+0x4604
	ThundagaShot = CommandTable+0x461C
	Cure = CommandTable+0x4634
	Cura = CommandTable+0x464C
	Curaga = CommandTable+0x4664
	Esuna = CommandTable+0x467C
	DetoneShield = CommandTable+0x4694
	DetoneSquare = CommandTable+0x46AC
	DetoneChaser = CommandTable+0x46C4
	ZeroGravity = CommandTable+0x46DC
	ZeroGravira = CommandTable+0x46F4
	ZeroGraviga = CommandTable+0x470C
	Magne = CommandTable+0x4724
	Magnera = CommandTable+0x473C
	Magnega = CommandTable+0x4754
	MunnyMagne = CommandTable+0x476C
	HpMagne = CommandTable+0x4784
	FocusMagne = CommandTable+0x479C
	Aero = CommandTable+0x47B4
	Aera = CommandTable+0x47CC
	Aeroga = CommandTable+0x47E4
	Degenerate = CommandTable+0x47FC
	Holy = CommandTable+0x4814
	Freeze = CommandTable+0x482C
	GlacialArts = CommandTable+0x4844
	IceBarrage = CommandTable+0x485C
	FiragaBurst = CommandTable+0x4874
	RagingStorm = CommandTable+0x488C
	MegaFlare = CommandTable+0x48A4
	Quake = CommandTable+0x48BC
	Tornado = CommandTable+0x48D4
	Meteor = CommandTable+0x48EC
	Transcendence = CommandTable+0x4904
	Minimum = CommandTable+0x491C
	BlackOut = CommandTable+0x4934
	FiragaSpark = CommandTable+0x494C
	Confuse = CommandTable+0x4964
	Bind = CommandTable+0x497C
	Poison = CommandTable+0x4994
	Slow = CommandTable+0x49AC
	Stop = CommandTable+0x49C4
	Stopra = CommandTable+0x49DC
	Stopga = CommandTable+0x49F4
	Sleple = CommandTable+0x4A0C
	Potion = CommandTable+0x4A24
	HiPotion = CommandTable+0x4A3C
	MegePotion = CommandTable+0x4A54
	Ether = CommandTable+0x4A6C
	MegaEther = CommandTable+0x4A84
	Remedy = CommandTable+0x4A9C
	Elixir = CommandTable+0x4AB4
	LastElixir = CommandTable+0x4ACC
	BalloonLetter = CommandTable+0x4AE4
	Ice1 = CommandTable+0x4AFC
	Ice2 = CommandTable+0x4B14
	Ice3 = CommandTable+0x4B2C
	Ice4 = CommandTable+0x4B44
	Ice5 = CommandTable+0x4B5C
	Ice6 = CommandTable+0x4B74
	Ice7 = CommandTable+0x4B8C
	Ice8 = CommandTable+0x4BA4
	Ice9 = CommandTable+0x4BBC
	Ice10 = CommandTable+0x4BD4
	Ice11 = CommandTable+0x4BEC
	Ice12 = CommandTable+0x4C04
	Ice13 = CommandTable+0x4C1C
	Ice14 = CommandTable+0x4C34
	FriendCure = CommandTable+0x4C4C
	FriendCura = CommandTable+0x4C64
	FriendCuraga = CommandTable+0x4C7C
	FriendEsuna = CommandTable+0x4C94
	Confetti = CommandTable+0x4CAC
	Cracker = CommandTable+0x4CC4
	Provoke = CommandTable+0x4CDC
	GutsPose = CommandTable+0x4CF4
	DeckScramble = CommandTable+0x4D0C
	Banish = CommandTable+0x4D24
	RagingCharge = CommandTable+0x4D3C
	Voltage = CommandTable+0x4D54
	TrinityLimit = CommandTable+0x4D6C
	Gold = CommandTable+0x4D84
	Black = CommandTable+0x4D9C
	DeckFinish = CommandTable+0x4DB4
	DeckDarkVolley = CommandTable+0x4DCC
	HolyStorm = CommandTable+0x4DE4
	WishTurn = CommandTable+0x4DFC
	FairyStep = CommandTable+0x4E14
	WishShot = CommandTable+0x4E2C
	FairyCure = CommandTable+0x4E44
	DwarfDoc = CommandTable+0x4E5C
	DwarfGrumpy = CommandTable+0x4E74
	DwarfSneezy = CommandTable+0x4E8C
	DwarfHappy = CommandTable+0x4EA4
	DwarfSleepy = CommandTable+0x4EBC
	DwarfBashful = CommandTable+0x4ED4
	DwarfDopey = CommandTable+0x4EEC
	DarkAxis = CommandTable+0x4F04
	DarkSplicer = CommandTable+0x4F1C
	Illusion1 = CommandTable+0x4F34
	Illusion2 = CommandTable+0x4F4C
	Illusion3 = CommandTable+0x4F64
	Illusion4 = CommandTable+0x4F7C
	Illusion5 = CommandTable+0x4F94
	DeckEnd = CommandTable+0x4FAC
	Slide = CommandTable+0x4FC4
	Jump = CommandTable+0x4FDC
	HiJump = CommandTable+0x4FF4
	DodgeRoll = CommandTable+0x500C
	ThunderRoll = CommandTable+0x5024
	QuickRoll = CommandTable+0x503C
	FireRoll = CommandTable+0x5054
	AirSlide = CommandTable+0x506C
	IceSlide = CommandTable+0x5084
	SlideTurn = CommandTable+0x509C
	Glide = CommandTable+0x50B4
	SuperGlide = CommandTable+0x50CC
	FireGlide = CommandTable+0x50E4
	HomingSlide = CommandTable+0x50FC
	Tereport = CommandTable+0x5114
	SonicImpact = CommandTable+0x512C
	SkyVault = CommandTable+0x5144
	Guard = CommandTable+0x515C
	HealGuard = CommandTable+0x5174
	FocusGuard = CommandTable+0x518C
	ShockGuard = CommandTable+0x51A4
	PoisonGuard = CommandTable+0x51BC
	Reflect = CommandTable+0x51D4
	HealReflect = CommandTable+0x51EC
	FocusReflect = CommandTable+0x5204
	ConfuseReflect = CommandTable+0x521C
	StopReflect = CommandTable+0x5234
	GuardSlash = CommandTable+0x524C
	GuardImpact = CommandTable+0x5264
	BackBreaker = CommandTable+0x527C
	ReflectPulse = CommandTable+0x5294
	CounterRaid = CommandTable+0x52AC
	CounterBlitz = CommandTable+0x52C4
	CounterCharge = CommandTable+0x52DC
	AirRecovery = CommandTable+0x52F4
	ShootLock = CommandTable+0x530C
	StarBurst = CommandTable+0x5324
	FlameSpark = CommandTable+0x533C
	ChaosGunner = CommandTable+0x5354
	BubbleBlaster = CommandTable+0x536C
	DarkVolley = CommandTable+0x5384
	Ragnarock = CommandTable+0x539C
	StormShock = CommandTable+0x53B4
	BioBarrage = CommandTable+0x53CC
	RainbowShower = CommandTable+0x53E4
	PsychicsPulse = CommandTable+0x53FC
	PhotonCharge = CommandTable+0x5414
	IceSlider = CommandTable+0x542C
	WarpDrive = CommandTable+0x5444
	ShadowRunner = CommandTable+0x545C
	DarkCannon = CommandTable+0x5474
	UltimaCannon = CommandTable+0x548C
	ShinyBloom = CommandTable+0x54A4
	BladeBallista = CommandTable+0x54BC
	Save = CommandTable+0x54D4
	Talk = CommandTable+0x54EC
	Open = CommandTable+0x5504
	Check = CommandTable+0x551C
	Shop = CommandTable+0x5534
	action5 = CommandTable+0x554C
	Cover = CommandTable+0x5564
	Goto = CommandTable+0x557C
	Goal = CommandTable+0x5594
	Call = CommandTable+0x55AC
	LastDance = CommandTable+0x55C4
	BraveRescue = CommandTable+0x55DC
	BraveRevenge = CommandTable+0x55F4
	BraveSlash = CommandTable+0x560C
	WhiteSilence = CommandTable+0x5624
	BoulderBreaker = CommandTable+0x563C
	SwingSlash = CommandTable+0x5654
	StitchShoot = CommandTable+0x566C
	StitchStrike = CommandTable+0x5684
	HolyFlood = CommandTable+0x569C
	DualLimit = CommandTable+0x56B4
	HangOn = CommandTable+0x56CC
	PunishKitty = CommandTable+0x56E4
	FairyMagic = CommandTable+0x56FC
	TurnOver = CommandTable+0x5714
	action25 = CommandTable+0x572C
	action26 = CommandTable+0x5744
	HealLight = CommandTable+0x575C
	NetAccess = CommandTable+0x5774
	NetWarp = CommandTable+0x578C
	NetReady = CommandTable+0x57A4
	NetCancel = CommandTable+0x57BC
	NetExchange = CommandTable+0x57D4
	NetStart = CommandTable+0x57EC
	DebugJump = CommandTable+0x5804
	StyleNormal = CommandTable+0x581C
	StyleFatalMode = CommandTable+0x5834
	StyleMagicWish = CommandTable+0x584C
	StyleSpeedRave = CommandTable+0x5864
	StyleFireBlazer = CommandTable+0x587C
	StyleDiamondDust = CommandTable+0x5894
	StyleThunderBolt = CommandTable+0x58AC
	StyleCyclone = CommandTable+0x58C4
	StyleBladeCharge = CommandTable+0x58DC
	StyleSkyRider = CommandTable+0x58F4
	StyleRockBreaker = CommandTable+0x590C
	StyleGhostDrive = CommandTable+0x5924
	StyleRhythmMixer = CommandTable+0x593C
	StyleDarkImpulse = CommandTable+0x5954
	StyleWingBlade = CommandTable+0x596C
	StyleIceBlast = CommandTable+0x5984
	StyleEnd = CommandTable+0x599C
	LinkNull = CommandTable+0x59B4
	LinkKing = CommandTable+0x59CC
	LinkDonald = CommandTable+0x59E4
	LinkGoofy = CommandTable+0x59FC
	LinkStitch = CommandTable+0x5A14
	LinkPan = CommandTable+0x5A2C
	LinkMaleficent = CommandTable+0x5A44
	LinkCinderella = CommandTable+0x5A5C
	LinkSnowWhite = CommandTable+0x5A74
	LinkZack = CommandTable+0x5A8C
	LinkPete = CommandTable+0x5AA4
	LinkAqua = CommandTable+0x5ABC
	LinkVentus = CommandTable+0x5AD4
	LinkTerra = CommandTable+0x5AEC
	LinkArmoredAqua = CommandTable+0x5B04
	LinkArmoredVentus = CommandTable+0x5B1C
	LinkArmoredTerra = CommandTable+0x5B34
	LinkVanitas = CommandTable+0x5B4C
	LinkKingR = CommandTable+0x5B64
	LinkDonaldR = CommandTable+0x5B7C
	LinkGoofyR = CommandTable+0x5B94
	LinkStitchR = CommandTable+0x5BAC
	LinkPanR = CommandTable+0x5BC4
	LinkMaleficentR = CommandTable+0x5BDC
	LinkCinderellaR = CommandTable+0x5BF4
	LinkSnowWhiteR = CommandTable+0x5C0C
	LinkZackR = CommandTable+0x5C24
	LinkPeteR = CommandTable+0x5C3C
	LinkAquaR = CommandTable+0x5C54
	LinkVentusR = CommandTable+0x5C6C
	LinkTerraR = CommandTable+0x5C84
	LinkPC1 = CommandTable+0x5C9C
	LinkPC2 = CommandTable+0x5CB4
	LinkPC3 = CommandTable+0x5CCC
	LinkPC4 = CommandTable+0x5CE4
	LinkPC5 = CommandTable+0x5CFC
	LinkPC6 = CommandTable+0x5D14
	LinkPC7 = CommandTable+0x5D2C
	LinkPC8 = CommandTable+0x5D44
	LinkEnd = CommandTable+0x5D5C
	IllusionNull = CommandTable+0x5D74
	IllusionTypeM = CommandTable+0x5D8C
	IllusionTypeS = CommandTable+0x5DA4
	IllusionTypeB = CommandTable+0x5DBC
	IllusionTypeP = CommandTable+0x5DD4
	IllusionTypeI = CommandTable+0x5DEC
	IllusionEnd = CommandTable+0x5E04
	IllusionAttack1 = CommandTable+0x5E1C
	IllusionAttack2 = CommandTable+0x5E34
	IllusionAttack3 = CommandTable+0x5E4C
	IllusionAttack4 = CommandTable+0x5E64
	IllusionAttack5 = CommandTable+0x5E7C
	IllusionFinish1 = CommandTable+0x5E94
	IllusionFinish2 = CommandTable+0x5EAC
	IllusionFinish3 = CommandTable+0x5EC4
	IllusionFinish4 = CommandTable+0x5EDC
	IllusionFinish5 = CommandTable+0x5EF4
	IllusionDeck1 = CommandTable+0x5F0C
	IllusionDeck2 = CommandTable+0x5F24
	IllusionDeck3 = CommandTable+0x5F3C
	IllusionDeck4 = CommandTable+0x5F54
	IllusionDeck5 = CommandTable+0x5F6C
	IllusionAction1 = CommandTable+0x5F84
	IllusionAction2 = CommandTable+0x5F9C
	IllusionAction3 = CommandTable+0x5FB4
	IllusionAction4 = CommandTable+0x5FCC
	IllusionAction5 = CommandTable+0x5FE4
	Enchant_None = CommandTable+0x5FFC
	QuickReload = CommandTable+0x6014
	Haste = CommandTable+0x602C
	Protect = CommandTable+0x6044
	Shell = CommandTable+0x605C
	AttackUp = CommandTable+0x6074
	MagicUp = CommandTable+0x608C
	Regeneration = CommandTable+0x60A4
	MunnyUp = CommandTable+0x60BC
	Berserk = CommandTable+0x60D4
	MagicBarrier = CommandTable+0x60EC
	AttackBarrier = CommandTable+0x6104
	Levitate = CommandTable+0x611C
	Reraise = CommandTable+0x6134
	AutoTeleport = CommandTable+0x614C
	AutoRecovery = CommandTable+0x6164
	Steal = CommandTable+0x617C
	Drain = CommandTable+0x6194
	DoubleHit = CommandTable+0x61AC
	ShootRave = CommandTable+0x61C4
	OverDrive = CommandTable+0x61DC
	BurnStrike = CommandTable+0x61F4
	GaugeBoost = CommandTable+0x620C
	AutoCounter = CommandTable+0x6224
	StunStrike = CommandTable+0x623C
	EXPx2 = CommandTable+0x6254
	CPx2 = CommandTable+0x626C
	AutoGuard = CommandTable+0x6284
	Unknown = CommandTable+0x629C
	Random = CommandTable+0x62B4
	Ability_None = CommandTable+0x62CC
	TreasureMagnet = CommandTable+0x62E4
	HpPrizeUp = CommandTable+0x62FC
	LinkPrizeUp = CommandTable+0x6314
	LuckyStrike = CommandTable+0x632C
	HpUp = CommandTable+0x6344
	Exp0 = CommandTable+0x635C
	FireUp = CommandTable+0x6374
	BlizzardUp = CommandTable+0x638C
	ThunderUp = CommandTable+0x63A4
	CureUp = CommandTable+0x63BC
	ItemUp = CommandTable+0x63D4
	AttackHaste = CommandTable+0x63EC
	MagicHaste = CommandTable+0x6404
	ComboFBoost = CommandTable+0x641C
	FinishBoost = CommandTable+0x6434
	ComboPlus = CommandTable+0x644C
	AirComboPlus = CommandTable+0x6464
	FireGuard = CommandTable+0x647C
	BlizzardGuard = CommandTable+0x6494
	ThunderGuard = CommandTable+0x64AC
	DarkGuard = CommandTable+0x64C4
	ReloadBoost = CommandTable+0x64DC
	Defender = CommandTable+0x64F4
	ExpChance = CommandTable+0x650C
	WalkingExp = CommandTable+0x6524
	DamageSyphon = CommandTable+0x653C
	SecondChance = CommandTable+0x6554
	OnceMore = CommandTable+0x656C
	Scan = CommandTable+0x6584
	LeafBracer = CommandTable+0x659C
	PRIZE_START = CommandTable+0x65B4
	PRIZE_483 = CommandTable+0x65CC
	PRIZE_484 = CommandTable+0x65E4
	PRIZE_485 = CommandTable+0x65FC
	PRIZE_486 = CommandTable+0x6614
	PRIZE_487 = CommandTable+0x662C
	PRIZE_488 = CommandTable+0x6644
	PRIZE_489 = CommandTable+0x665C
	PRIZE_490 = CommandTable+0x6674
	PRIZE_491 = CommandTable+0x668C
	PRIZE_492 = CommandTable+0x66A4
	PRIZE_493 = CommandTable+0x66BC
	PRIZE_494 = CommandTable+0x66D4
	PRIZE_495 = CommandTable+0x66EC
	PRIZE_496 = CommandTable+0x6704
	PRIZE_END = CommandTable+0x671C
	SetCommands()
end

---------- Steam Version
if stmgames == 1 then
	CommandTable = 0x811080
	None = CommandTable+0x3884
	Attack = CommandTable+0x389C
	Blitz01 = CommandTable+0x38B4
	Blitz02 = CommandTable+0x38CC
	Blitz03 = CommandTable+0x38E4
	Blitz04 = CommandTable+0x38FC
	Blitz05 = CommandTable+0x3914
	Blitz06 = CommandTable+0x392C
	Barrage07 = CommandTable+0x3944
	Barrage08 = CommandTable+0x395C
	Barrage09 = CommandTable+0x3974
	Barrage10 = CommandTable+0x398C
	Barrage11 = CommandTable+0x39A4
	Barrage12 = CommandTable+0x39BC
	Barrage13 = CommandTable+0x39D4
	Barrage14 = CommandTable+0x39EC
	Combo15 = CommandTable+0x3A04
	Finish = CommandTable+0x3A1C
	CriticalImpact = CommandTable+0x3A34
	Spellweaver = CommandTable+0x3A4C
	SpeedRave = CommandTable+0x3A64
	FireBlazer = CommandTable+0x3A7C
	DiamondDust = CommandTable+0x3A94
	ThunderBolt = CommandTable+0x3AAC
	Cyclone = CommandTable+0x3AC4
	BladeCharge = CommandTable+0x3ADC
	SkyRider = CommandTable+0x3AF4
	RockBreaker = CommandTable+0x3B0C
	GhostDrive = CommandTable+0x3B24
	RhythmMixer = CommandTable+0x3B3C
	DarkImpulse = CommandTable+0x3B54
	WingBlade = CommandTable+0x3B6C
	IceBlast = CommandTable+0x3B84
	DLink1 = CommandTable+0x3B9C
	DLink2 = CommandTable+0x3BB4
	DLink3 = CommandTable+0x3BCC
	DLink4 = CommandTable+0x3BE4
	DLink5 = CommandTable+0x3BFC
	DLink6 = CommandTable+0x3C14
	DLink7 = CommandTable+0x3C2C
	DLink8 = CommandTable+0x3C44
	DLink9 = CommandTable+0x3C5C
	DLink10 = CommandTable+0x3C74
	DLink11 = CommandTable+0x3C8C
	DLink12 = CommandTable+0x3CA4
	DLink13 = CommandTable+0x3CBC
	Combo17 = CommandTable+0x3CD4
	DLink17 = CommandTable+0x3CEC
	DLink1R = CommandTable+0x3D04
	DLink2R = CommandTable+0x3D1C
	DLink3R = CommandTable+0x3D34
	DLink4R = CommandTable+0x3D4C
	DLink5R = CommandTable+0x3D64
	DLink6R = CommandTable+0x3D7C
	DLink7R = CommandTable+0x3D94
	DLink8R = CommandTable+0x3DAC
	DLink9R = CommandTable+0x3DC4
	DLink10R = CommandTable+0x3DDC
	DLink11R = CommandTable+0x3DF4
	DLink12R = CommandTable+0x3E0C
	DLink13R = CommandTable+0x3E24
	FinishV01 = CommandTable+0x3E3C
	FinishA02 = CommandTable+0x3E54
	FinishT03 = CommandTable+0x3E6C
	FinishV11 = CommandTable+0x3E84
	FinishA12 = CommandTable+0x3E9C
	FinishT13 = CommandTable+0x3EB4
	FinishC14 = CommandTable+0x3ECC
	FinishC15 = CommandTable+0x3EE4
	FinishV21 = CommandTable+0x3EFC
	FinishA22 = CommandTable+0x3F14
	FinishT23 = CommandTable+0x3F2C
	FinishC24 = CommandTable+0x3F44
	FinishC25 = CommandTable+0x3F5C
	FinishC26 = CommandTable+0x3F74
	FinishC27 = CommandTable+0x3F8C
	FinishV31 = CommandTable+0x3FA4
	FinishA32 = CommandTable+0x3FBC
	FinishT33 = CommandTable+0x3FD4
	FinishC34 = CommandTable+0x3FEC
	FinishC35 = CommandTable+0x4004
	FinishC36 = CommandTable+0x401C
	FinishV41 = CommandTable+0x4034
	FinishA42 = CommandTable+0x404C
	FinishT43 = CommandTable+0x4064
	FinishC44 = CommandTable+0x407C
	FinishC45 = CommandTable+0x4094
	FinishC46 = CommandTable+0x40AC
	Celestial = CommandTable+0x40C4
	TeleportBlast = CommandTable+0x40DC
	DestroyArts = CommandTable+0x40F4
	QuickBlitz = CommandTable+0x410C
	Blitz = CommandTable+0x4124
	MagicHour = CommandTable+0x413C
	MeteorBurst = CommandTable+0x4154
	SlidingDash = CommandTable+0x416C
	FireDash = CommandTable+0x4184
	DarkHaze = CommandTable+0x419C
	SonicRave = CommandTable+0x41B4
	ChaosRave = CommandTable+0x41CC
	Zantetsuken = CommandTable+0x41E4
	StrikeRaid = CommandTable+0x41FC
	FreezeRaid = CommandTable+0x4214
	TreasureRaid = CommandTable+0x422C
	SparkRaid = CommandTable+0x4244
	WindRaid = CommandTable+0x425C
	FireSurge = CommandTable+0x4274
	BarrierSurge = CommandTable+0x428C
	ThunderSurge = CommandTable+0x42A4
	AerialSlam = CommandTable+0x42BC
	SoloArcanum = CommandTable+0x42D4
	LastArcanum = CommandTable+0x42EC
	TimeSplicer = CommandTable+0x4304
	PoisonBlade = CommandTable+0x431C
	WishBlade = CommandTable+0x4334
	BlizzardBlade = CommandTable+0x434C
	StunBlade = CommandTable+0x4364
	SlotBlade = CommandTable+0x437C
	FireStrike = CommandTable+0x4394
	ConfuseStrike = CommandTable+0x43AC
	BindStrike = CommandTable+0x43C4
	TornadoStrike = CommandTable+0x43DC
	BrutalForce = CommandTable+0x43F4
	MagneSpiral = CommandTable+0x440C
	Salvation = CommandTable+0x4424
	Kamaitachi = CommandTable+0x443C
	Kishikaisei = CommandTable+0x4454
	MagneBreaker = CommandTable+0x446C
	GaiaImpact = CommandTable+0x4484
	Sutemi = CommandTable+0x449C
	BreakTime = CommandTable+0x44B4
	Fire = CommandTable+0x44CC
	Fira = CommandTable+0x44E4
	Firaga = CommandTable+0x44FC
	DarkFiraga = CommandTable+0x4514
	FiragaStorm = CommandTable+0x452C
	TripleFiraga = CommandTable+0x4544
	SlowFiraga = CommandTable+0x455C
	Blizzard = CommandTable+0x4574
	Blizzara = CommandTable+0x458C
	Blizzaga = CommandTable+0x45A4
	TripleBlizzaga = CommandTable+0x45BC
	Thunder = CommandTable+0x45D4
	Thundra = CommandTable+0x45EC
	Thundaga = CommandTable+0x4604
	ThundagaShot = CommandTable+0x461C
	Cure = CommandTable+0x4634
	Cura = CommandTable+0x464C
	Curaga = CommandTable+0x4664
	Esuna = CommandTable+0x467C
	DetoneShield = CommandTable+0x4694
	DetoneSquare = CommandTable+0x46AC
	DetoneChaser = CommandTable+0x46C4
	ZeroGravity = CommandTable+0x46DC
	ZeroGravira = CommandTable+0x46F4
	ZeroGraviga = CommandTable+0x470C
	Magne = CommandTable+0x4724
	Magnera = CommandTable+0x473C
	Magnega = CommandTable+0x4754
	MunnyMagne = CommandTable+0x476C
	HpMagne = CommandTable+0x4784
	FocusMagne = CommandTable+0x479C
	Aero = CommandTable+0x47B4
	Aera = CommandTable+0x47CC
	Aeroga = CommandTable+0x47E4
	Degenerate = CommandTable+0x47FC
	Holy = CommandTable+0x4814
	Freeze = CommandTable+0x482C
	GlacialArts = CommandTable+0x4844
	IceBarrage = CommandTable+0x485C
	FiragaBurst = CommandTable+0x4874
	RagingStorm = CommandTable+0x488C
	MegaFlare = CommandTable+0x48A4
	Quake = CommandTable+0x48BC
	Tornado = CommandTable+0x48D4
	Meteor = CommandTable+0x48EC
	Transcendence = CommandTable+0x4904
	Minimum = CommandTable+0x491C
	BlackOut = CommandTable+0x4934
	FiragaSpark = CommandTable+0x494C
	Confuse = CommandTable+0x4964
	Bind = CommandTable+0x497C
	Poison = CommandTable+0x4994
	Slow = CommandTable+0x49AC
	Stop = CommandTable+0x49C4
	Stopra = CommandTable+0x49DC
	Stopga = CommandTable+0x49F4
	Sleple = CommandTable+0x4A0C
	Potion = CommandTable+0x4A24
	HiPotion = CommandTable+0x4A3C
	MegePotion = CommandTable+0x4A54
	Ether = CommandTable+0x4A6C
	MegaEther = CommandTable+0x4A84
	Remedy = CommandTable+0x4A9C
	Elixir = CommandTable+0x4AB4
	LastElixir = CommandTable+0x4ACC
	BalloonLetter = CommandTable+0x4AE4
	Ice1 = CommandTable+0x4AFC
	Ice2 = CommandTable+0x4B14
	Ice3 = CommandTable+0x4B2C
	Ice4 = CommandTable+0x4B44
	Ice5 = CommandTable+0x4B5C
	Ice6 = CommandTable+0x4B74
	Ice7 = CommandTable+0x4B8C
	Ice8 = CommandTable+0x4BA4
	Ice9 = CommandTable+0x4BBC
	Ice10 = CommandTable+0x4BD4
	Ice11 = CommandTable+0x4BEC
	Ice12 = CommandTable+0x4C04
	Ice13 = CommandTable+0x4C1C
	Ice14 = CommandTable+0x4C34
	FriendCure = CommandTable+0x4C4C
	FriendCura = CommandTable+0x4C64
	FriendCuraga = CommandTable+0x4C7C
	FriendEsuna = CommandTable+0x4C94
	Confetti = CommandTable+0x4CAC
	Cracker = CommandTable+0x4CC4
	Provoke = CommandTable+0x4CDC
	GutsPose = CommandTable+0x4CF4
	DeckScramble = CommandTable+0x4D0C
	Banish = CommandTable+0x4D24
	RagingCharge = CommandTable+0x4D3C
	Voltage = CommandTable+0x4D54
	TrinityLimit = CommandTable+0x4D6C
	Gold = CommandTable+0x4D84
	Black = CommandTable+0x4D9C
	DeckFinish = CommandTable+0x4DB4
	DeckDarkVolley = CommandTable+0x4DCC
	HolyStorm = CommandTable+0x4DE4
	WishTurn = CommandTable+0x4DFC
	FairyStep = CommandTable+0x4E14
	WishShot = CommandTable+0x4E2C
	FairyCure = CommandTable+0x4E44
	DwarfDoc = CommandTable+0x4E5C
	DwarfGrumpy = CommandTable+0x4E74
	DwarfSneezy = CommandTable+0x4E8C
	DwarfHappy = CommandTable+0x4EA4
	DwarfSleepy = CommandTable+0x4EBC
	DwarfBashful = CommandTable+0x4ED4
	DwarfDopey = CommandTable+0x4EEC
	DarkAxis = CommandTable+0x4F04
	DarkSplicer = CommandTable+0x4F1C
	Illusion1 = CommandTable+0x4F34
	Illusion2 = CommandTable+0x4F4C
	Illusion3 = CommandTable+0x4F64
	Illusion4 = CommandTable+0x4F7C
	Illusion5 = CommandTable+0x4F94
	DeckEnd = CommandTable+0x4FAC
	Slide = CommandTable+0x4FC4
	Jump = CommandTable+0x4FDC
	HiJump = CommandTable+0x4FF4
	DodgeRoll = CommandTable+0x500C
	ThunderRoll = CommandTable+0x5024
	QuickRoll = CommandTable+0x503C
	FireRoll = CommandTable+0x5054
	AirSlide = CommandTable+0x506C
	IceSlide = CommandTable+0x5084
	SlideTurn = CommandTable+0x509C
	Glide = CommandTable+0x50B4
	SuperGlide = CommandTable+0x50CC
	FireGlide = CommandTable+0x50E4
	HomingSlide = CommandTable+0x50FC
	Tereport = CommandTable+0x5114
	SonicImpact = CommandTable+0x512C
	SkyVault = CommandTable+0x5144
	Guard = CommandTable+0x515C
	HealGuard = CommandTable+0x5174
	FocusGuard = CommandTable+0x518C
	ShockGuard = CommandTable+0x51A4
	PoisonGuard = CommandTable+0x51BC
	Reflect = CommandTable+0x51D4
	HealReflect = CommandTable+0x51EC
	FocusReflect = CommandTable+0x5204
	ConfuseReflect = CommandTable+0x521C
	StopReflect = CommandTable+0x5234
	GuardSlash = CommandTable+0x524C
	GuardImpact = CommandTable+0x5264
	BackBreaker = CommandTable+0x527C
	ReflectPulse = CommandTable+0x5294
	CounterRaid = CommandTable+0x52AC
	CounterBlitz = CommandTable+0x52C4
	CounterCharge = CommandTable+0x52DC
	AirRecovery = CommandTable+0x52F4
	ShootLock = CommandTable+0x530C
	StarBurst = CommandTable+0x5324
	FlameSpark = CommandTable+0x533C
	ChaosGunner = CommandTable+0x5354
	BubbleBlaster = CommandTable+0x536C
	DarkVolley = CommandTable+0x5384
	Ragnarock = CommandTable+0x539C
	StormShock = CommandTable+0x53B4
	BioBarrage = CommandTable+0x53CC
	RainbowShower = CommandTable+0x53E4
	PsychicsPulse = CommandTable+0x53FC
	PhotonCharge = CommandTable+0x5414
	IceSlider = CommandTable+0x542C
	WarpDrive = CommandTable+0x5444
	ShadowRunner = CommandTable+0x545C
	DarkCannon = CommandTable+0x5474
	UltimaCannon = CommandTable+0x548C
	ShinyBloom = CommandTable+0x54A4
	BladeBallista = CommandTable+0x54BC
	Save = CommandTable+0x54D4
	Talk = CommandTable+0x54EC
	Open = CommandTable+0x5504
	Check = CommandTable+0x551C
	Shop = CommandTable+0x5534
	action5 = CommandTable+0x554C
	Cover = CommandTable+0x5564
	Goto = CommandTable+0x557C
	Goal = CommandTable+0x5594
	Call = CommandTable+0x55AC
	LastDance = CommandTable+0x55C4
	BraveRescue = CommandTable+0x55DC
	BraveRevenge = CommandTable+0x55F4
	BraveSlash = CommandTable+0x560C
	WhiteSilence = CommandTable+0x5624
	BoulderBreaker = CommandTable+0x563C
	SwingSlash = CommandTable+0x5654
	StitchShoot = CommandTable+0x566C
	StitchStrike = CommandTable+0x5684
	HolyFlood = CommandTable+0x569C
	DualLimit = CommandTable+0x56B4
	HangOn = CommandTable+0x56CC
	PunishKitty = CommandTable+0x56E4
	FairyMagic = CommandTable+0x56FC
	TurnOver = CommandTable+0x5714
	action25 = CommandTable+0x572C
	action26 = CommandTable+0x5744
	HealLight = CommandTable+0x575C
	NetAccess = CommandTable+0x5774
	NetWarp = CommandTable+0x578C
	NetReady = CommandTable+0x57A4
	NetCancel = CommandTable+0x57BC
	NetExchange = CommandTable+0x57D4
	NetStart = CommandTable+0x57EC
	DebugJump = CommandTable+0x5804
	StyleNormal = CommandTable+0x581C
	StyleFatalMode = CommandTable+0x5834
	StyleMagicWish = CommandTable+0x584C
	StyleSpeedRave = CommandTable+0x5864
	StyleFireBlazer = CommandTable+0x587C
	StyleDiamondDust = CommandTable+0x5894
	StyleThunderBolt = CommandTable+0x58AC
	StyleCyclone = CommandTable+0x58C4
	StyleBladeCharge = CommandTable+0x58DC
	StyleSkyRider = CommandTable+0x58F4
	StyleRockBreaker = CommandTable+0x590C
	StyleGhostDrive = CommandTable+0x5924
	StyleRhythmMixer = CommandTable+0x593C
	StyleDarkImpulse = CommandTable+0x5954
	StyleWingBlade = CommandTable+0x596C
	StyleIceBlast = CommandTable+0x5984
	StyleEnd = CommandTable+0x599C
	LinkNull = CommandTable+0x59B4
	LinkKing = CommandTable+0x59CC
	LinkDonald = CommandTable+0x59E4
	LinkGoofy = CommandTable+0x59FC
	LinkStitch = CommandTable+0x5A14
	LinkPan = CommandTable+0x5A2C
	LinkMaleficent = CommandTable+0x5A44
	LinkCinderella = CommandTable+0x5A5C
	LinkSnowWhite = CommandTable+0x5A74
	LinkZack = CommandTable+0x5A8C
	LinkPete = CommandTable+0x5AA4
	LinkAqua = CommandTable+0x5ABC
	LinkVentus = CommandTable+0x5AD4
	LinkTerra = CommandTable+0x5AEC
	LinkArmoredAqua = CommandTable+0x5B04
	LinkArmoredVentus = CommandTable+0x5B1C
	LinkArmoredTerra = CommandTable+0x5B34
	LinkVanitas = CommandTable+0x5B4C
	LinkKingR = CommandTable+0x5B64
	LinkDonaldR = CommandTable+0x5B7C
	LinkGoofyR = CommandTable+0x5B94
	LinkStitchR = CommandTable+0x5BAC
	LinkPanR = CommandTable+0x5BC4
	LinkMaleficentR = CommandTable+0x5BDC
	LinkCinderellaR = CommandTable+0x5BF4
	LinkSnowWhiteR = CommandTable+0x5C0C
	LinkZackR = CommandTable+0x5C24
	LinkPeteR = CommandTable+0x5C3C
	LinkAquaR = CommandTable+0x5C54
	LinkVentusR = CommandTable+0x5C6C
	LinkTerraR = CommandTable+0x5C84
	LinkPC1 = CommandTable+0x5C9C
	LinkPC2 = CommandTable+0x5CB4
	LinkPC3 = CommandTable+0x5CCC
	LinkPC4 = CommandTable+0x5CE4
	LinkPC5 = CommandTable+0x5CFC
	LinkPC6 = CommandTable+0x5D14
	LinkPC7 = CommandTable+0x5D2C
	LinkPC8 = CommandTable+0x5D44
	LinkEnd = CommandTable+0x5D5C
	IllusionNull = CommandTable+0x5D74
	IllusionTypeM = CommandTable+0x5D8C
	IllusionTypeS = CommandTable+0x5DA4
	IllusionTypeB = CommandTable+0x5DBC
	IllusionTypeP = CommandTable+0x5DD4
	IllusionTypeI = CommandTable+0x5DEC
	IllusionEnd = CommandTable+0x5E04
	IllusionAttack1 = CommandTable+0x5E1C
	IllusionAttack2 = CommandTable+0x5E34
	IllusionAttack3 = CommandTable+0x5E4C
	IllusionAttack4 = CommandTable+0x5E64
	IllusionAttack5 = CommandTable+0x5E7C
	IllusionFinish1 = CommandTable+0x5E94
	IllusionFinish2 = CommandTable+0x5EAC
	IllusionFinish3 = CommandTable+0x5EC4
	IllusionFinish4 = CommandTable+0x5EDC
	IllusionFinish5 = CommandTable+0x5EF4
	IllusionDeck1 = CommandTable+0x5F0C
	IllusionDeck2 = CommandTable+0x5F24
	IllusionDeck3 = CommandTable+0x5F3C
	IllusionDeck4 = CommandTable+0x5F54
	IllusionDeck5 = CommandTable+0x5F6C
	IllusionAction1 = CommandTable+0x5F84
	IllusionAction2 = CommandTable+0x5F9C
	IllusionAction3 = CommandTable+0x5FB4
	IllusionAction4 = CommandTable+0x5FCC
	IllusionAction5 = CommandTable+0x5FE4
	Enchant_None = CommandTable+0x5FFC
	QuickReload = CommandTable+0x6014
	Haste = CommandTable+0x602C
	Protect = CommandTable+0x6044
	Shell = CommandTable+0x605C
	AttackUp = CommandTable+0x6074
	MagicUp = CommandTable+0x608C
	Regeneration = CommandTable+0x60A4
	MunnyUp = CommandTable+0x60BC
	Berserk = CommandTable+0x60D4
	MagicBarrier = CommandTable+0x60EC
	AttackBarrier = CommandTable+0x6104
	Levitate = CommandTable+0x611C
	Reraise = CommandTable+0x6134
	AutoTeleport = CommandTable+0x614C
	AutoRecovery = CommandTable+0x6164
	Steal = CommandTable+0x617C
	Drain = CommandTable+0x6194
	DoubleHit = CommandTable+0x61AC
	ShootRave = CommandTable+0x61C4
	OverDrive = CommandTable+0x61DC
	BurnStrike = CommandTable+0x61F4
	GaugeBoost = CommandTable+0x620C
	AutoCounter = CommandTable+0x6224
	StunStrike = CommandTable+0x623C
	EXPx2 = CommandTable+0x6254
	CPx2 = CommandTable+0x626C
	AutoGuard = CommandTable+0x6284
	Unknown = CommandTable+0x629C
	Random = CommandTable+0x62B4
	Ability_None = CommandTable+0x62CC
	TreasureMagnet = CommandTable+0x62E4
	HpPrizeUp = CommandTable+0x62FC
	LinkPrizeUp = CommandTable+0x6314
	LuckyStrike = CommandTable+0x632C
	HpUp = CommandTable+0x6344
	Exp0 = CommandTable+0x635C
	FireUp = CommandTable+0x6374
	BlizzardUp = CommandTable+0x638C
	ThunderUp = CommandTable+0x63A4
	CureUp = CommandTable+0x63BC
	ItemUp = CommandTable+0x63D4
	AttackHaste = CommandTable+0x63EC
	MagicHaste = CommandTable+0x6404
	ComboFBoost = CommandTable+0x641C
	FinishBoost = CommandTable+0x6434
	ComboPlus = CommandTable+0x644C
	AirComboPlus = CommandTable+0x6464
	FireGuard = CommandTable+0x647C
	BlizzardGuard = CommandTable+0x6494
	ThunderGuard = CommandTable+0x64AC
	DarkGuard = CommandTable+0x64C4
	ReloadBoost = CommandTable+0x64DC
	Defender = CommandTable+0x64F4
	ExpChance = CommandTable+0x650C
	WalkingExp = CommandTable+0x6524
	DamageSyphon = CommandTable+0x653C
	SecondChance = CommandTable+0x6554
	OnceMore = CommandTable+0x656C
	Scan = CommandTable+0x6584
	LeafBracer = CommandTable+0x659C
	PRIZE_START = CommandTable+0x65B4
	PRIZE_483 = CommandTable+0x65CC
	PRIZE_484 = CommandTable+0x65E4
	PRIZE_485 = CommandTable+0x65FC
	PRIZE_486 = CommandTable+0x6614
	PRIZE_487 = CommandTable+0x662C
	PRIZE_488 = CommandTable+0x6644
	PRIZE_489 = CommandTable+0x665C
	PRIZE_490 = CommandTable+0x6674
	PRIZE_491 = CommandTable+0x668C
	PRIZE_492 = CommandTable+0x66A4
	PRIZE_493 = CommandTable+0x66BC
	PRIZE_494 = CommandTable+0x66D4
	PRIZE_495 = CommandTable+0x66EC
	PRIZE_496 = CommandTable+0x6704
	PRIZE_END = CommandTable+0x671C
	SetCommands()
end

---------- Steam JP Version
if stmjpgames == 1 then
	CommandTable = 0x810080
	None = CommandTable+0x3884
	Attack = CommandTable+0x389C
	Blitz01 = CommandTable+0x38B4
	Blitz02 = CommandTable+0x38CC
	Blitz03 = CommandTable+0x38E4
	Blitz04 = CommandTable+0x38FC
	Blitz05 = CommandTable+0x3914
	Blitz06 = CommandTable+0x392C
	Barrage07 = CommandTable+0x3944
	Barrage08 = CommandTable+0x395C
	Barrage09 = CommandTable+0x3974
	Barrage10 = CommandTable+0x398C
	Barrage11 = CommandTable+0x39A4
	Barrage12 = CommandTable+0x39BC
	Barrage13 = CommandTable+0x39D4
	Barrage14 = CommandTable+0x39EC
	Combo15 = CommandTable+0x3A04
	Finish = CommandTable+0x3A1C
	CriticalImpact = CommandTable+0x3A34
	Spellweaver = CommandTable+0x3A4C
	SpeedRave = CommandTable+0x3A64
	FireBlazer = CommandTable+0x3A7C
	DiamondDust = CommandTable+0x3A94
	ThunderBolt = CommandTable+0x3AAC
	Cyclone = CommandTable+0x3AC4
	BladeCharge = CommandTable+0x3ADC
	SkyRider = CommandTable+0x3AF4
	RockBreaker = CommandTable+0x3B0C
	GhostDrive = CommandTable+0x3B24
	RhythmMixer = CommandTable+0x3B3C
	DarkImpulse = CommandTable+0x3B54
	WingBlade = CommandTable+0x3B6C
	IceBlast = CommandTable+0x3B84
	DLink1 = CommandTable+0x3B9C
	DLink2 = CommandTable+0x3BB4
	DLink3 = CommandTable+0x3BCC
	DLink4 = CommandTable+0x3BE4
	DLink5 = CommandTable+0x3BFC
	DLink6 = CommandTable+0x3C14
	DLink7 = CommandTable+0x3C2C
	DLink8 = CommandTable+0x3C44
	DLink9 = CommandTable+0x3C5C
	DLink10 = CommandTable+0x3C74
	DLink11 = CommandTable+0x3C8C
	DLink12 = CommandTable+0x3CA4
	DLink13 = CommandTable+0x3CBC
	Combo17 = CommandTable+0x3CD4
	DLink17 = CommandTable+0x3CEC
	DLink1R = CommandTable+0x3D04
	DLink2R = CommandTable+0x3D1C
	DLink3R = CommandTable+0x3D34
	DLink4R = CommandTable+0x3D4C
	DLink5R = CommandTable+0x3D64
	DLink6R = CommandTable+0x3D7C
	DLink7R = CommandTable+0x3D94
	DLink8R = CommandTable+0x3DAC
	DLink9R = CommandTable+0x3DC4
	DLink10R = CommandTable+0x3DDC
	DLink11R = CommandTable+0x3DF4
	DLink12R = CommandTable+0x3E0C
	DLink13R = CommandTable+0x3E24
	FinishV01 = CommandTable+0x3E3C
	FinishA02 = CommandTable+0x3E54
	FinishT03 = CommandTable+0x3E6C
	FinishV11 = CommandTable+0x3E84
	FinishA12 = CommandTable+0x3E9C
	FinishT13 = CommandTable+0x3EB4
	FinishC14 = CommandTable+0x3ECC
	FinishC15 = CommandTable+0x3EE4
	FinishV21 = CommandTable+0x3EFC
	FinishA22 = CommandTable+0x3F14
	FinishT23 = CommandTable+0x3F2C
	FinishC24 = CommandTable+0x3F44
	FinishC25 = CommandTable+0x3F5C
	FinishC26 = CommandTable+0x3F74
	FinishC27 = CommandTable+0x3F8C
	FinishV31 = CommandTable+0x3FA4
	FinishA32 = CommandTable+0x3FBC
	FinishT33 = CommandTable+0x3FD4
	FinishC34 = CommandTable+0x3FEC
	FinishC35 = CommandTable+0x4004
	FinishC36 = CommandTable+0x401C
	FinishV41 = CommandTable+0x4034
	FinishA42 = CommandTable+0x404C
	FinishT43 = CommandTable+0x4064
	FinishC44 = CommandTable+0x407C
	FinishC45 = CommandTable+0x4094
	FinishC46 = CommandTable+0x40AC
	Celestial = CommandTable+0x40C4
	TeleportBlast = CommandTable+0x40DC
	DestroyArts = CommandTable+0x40F4
	QuickBlitz = CommandTable+0x410C
	Blitz = CommandTable+0x4124
	MagicHour = CommandTable+0x413C
	MeteorBurst = CommandTable+0x4154
	SlidingDash = CommandTable+0x416C
	FireDash = CommandTable+0x4184
	DarkHaze = CommandTable+0x419C
	SonicRave = CommandTable+0x41B4
	ChaosRave = CommandTable+0x41CC
	Zantetsuken = CommandTable+0x41E4
	StrikeRaid = CommandTable+0x41FC
	FreezeRaid = CommandTable+0x4214
	TreasureRaid = CommandTable+0x422C
	SparkRaid = CommandTable+0x4244
	WindRaid = CommandTable+0x425C
	FireSurge = CommandTable+0x4274
	BarrierSurge = CommandTable+0x428C
	ThunderSurge = CommandTable+0x42A4
	AerialSlam = CommandTable+0x42BC
	SoloArcanum = CommandTable+0x42D4
	LastArcanum = CommandTable+0x42EC
	TimeSplicer = CommandTable+0x4304
	PoisonBlade = CommandTable+0x431C
	WishBlade = CommandTable+0x4334
	BlizzardBlade = CommandTable+0x434C
	StunBlade = CommandTable+0x4364
	SlotBlade = CommandTable+0x437C
	FireStrike = CommandTable+0x4394
	ConfuseStrike = CommandTable+0x43AC
	BindStrike = CommandTable+0x43C4
	TornadoStrike = CommandTable+0x43DC
	BrutalForce = CommandTable+0x43F4
	MagneSpiral = CommandTable+0x440C
	Salvation = CommandTable+0x4424
	Kamaitachi = CommandTable+0x443C
	Kishikaisei = CommandTable+0x4454
	MagneBreaker = CommandTable+0x446C
	GaiaImpact = CommandTable+0x4484
	Sutemi = CommandTable+0x449C
	BreakTime = CommandTable+0x44B4
	Fire = CommandTable+0x44CC
	Fira = CommandTable+0x44E4
	Firaga = CommandTable+0x44FC
	DarkFiraga = CommandTable+0x4514
	FiragaStorm = CommandTable+0x452C
	TripleFiraga = CommandTable+0x4544
	SlowFiraga = CommandTable+0x455C
	Blizzard = CommandTable+0x4574
	Blizzara = CommandTable+0x458C
	Blizzaga = CommandTable+0x45A4
	TripleBlizzaga = CommandTable+0x45BC
	Thunder = CommandTable+0x45D4
	Thundra = CommandTable+0x45EC
	Thundaga = CommandTable+0x4604
	ThundagaShot = CommandTable+0x461C
	Cure = CommandTable+0x4634
	Cura = CommandTable+0x464C
	Curaga = CommandTable+0x4664
	Esuna = CommandTable+0x467C
	DetoneShield = CommandTable+0x4694
	DetoneSquare = CommandTable+0x46AC
	DetoneChaser = CommandTable+0x46C4
	ZeroGravity = CommandTable+0x46DC
	ZeroGravira = CommandTable+0x46F4
	ZeroGraviga = CommandTable+0x470C
	Magne = CommandTable+0x4724
	Magnera = CommandTable+0x473C
	Magnega = CommandTable+0x4754
	MunnyMagne = CommandTable+0x476C
	HpMagne = CommandTable+0x4784
	FocusMagne = CommandTable+0x479C
	Aero = CommandTable+0x47B4
	Aera = CommandTable+0x47CC
	Aeroga = CommandTable+0x47E4
	Degenerate = CommandTable+0x47FC
	Holy = CommandTable+0x4814
	Freeze = CommandTable+0x482C
	GlacialArts = CommandTable+0x4844
	IceBarrage = CommandTable+0x485C
	FiragaBurst = CommandTable+0x4874
	RagingStorm = CommandTable+0x488C
	MegaFlare = CommandTable+0x48A4
	Quake = CommandTable+0x48BC
	Tornado = CommandTable+0x48D4
	Meteor = CommandTable+0x48EC
	Transcendence = CommandTable+0x4904
	Minimum = CommandTable+0x491C
	BlackOut = CommandTable+0x4934
	FiragaSpark = CommandTable+0x494C
	Confuse = CommandTable+0x4964
	Bind = CommandTable+0x497C
	Poison = CommandTable+0x4994
	Slow = CommandTable+0x49AC
	Stop = CommandTable+0x49C4
	Stopra = CommandTable+0x49DC
	Stopga = CommandTable+0x49F4
	Sleple = CommandTable+0x4A0C
	Potion = CommandTable+0x4A24
	HiPotion = CommandTable+0x4A3C
	MegePotion = CommandTable+0x4A54
	Ether = CommandTable+0x4A6C
	MegaEther = CommandTable+0x4A84
	Remedy = CommandTable+0x4A9C
	Elixir = CommandTable+0x4AB4
	LastElixir = CommandTable+0x4ACC
	BalloonLetter = CommandTable+0x4AE4
	Ice1 = CommandTable+0x4AFC
	Ice2 = CommandTable+0x4B14
	Ice3 = CommandTable+0x4B2C
	Ice4 = CommandTable+0x4B44
	Ice5 = CommandTable+0x4B5C
	Ice6 = CommandTable+0x4B74
	Ice7 = CommandTable+0x4B8C
	Ice8 = CommandTable+0x4BA4
	Ice9 = CommandTable+0x4BBC
	Ice10 = CommandTable+0x4BD4
	Ice11 = CommandTable+0x4BEC
	Ice12 = CommandTable+0x4C04
	Ice13 = CommandTable+0x4C1C
	Ice14 = CommandTable+0x4C34
	FriendCure = CommandTable+0x4C4C
	FriendCura = CommandTable+0x4C64
	FriendCuraga = CommandTable+0x4C7C
	FriendEsuna = CommandTable+0x4C94
	Confetti = CommandTable+0x4CAC
	Cracker = CommandTable+0x4CC4
	Provoke = CommandTable+0x4CDC
	GutsPose = CommandTable+0x4CF4
	DeckScramble = CommandTable+0x4D0C
	Banish = CommandTable+0x4D24
	RagingCharge = CommandTable+0x4D3C
	Voltage = CommandTable+0x4D54
	TrinityLimit = CommandTable+0x4D6C
	Gold = CommandTable+0x4D84
	Black = CommandTable+0x4D9C
	DeckFinish = CommandTable+0x4DB4
	DeckDarkVolley = CommandTable+0x4DCC
	HolyStorm = CommandTable+0x4DE4
	WishTurn = CommandTable+0x4DFC
	FairyStep = CommandTable+0x4E14
	WishShot = CommandTable+0x4E2C
	FairyCure = CommandTable+0x4E44
	DwarfDoc = CommandTable+0x4E5C
	DwarfGrumpy = CommandTable+0x4E74
	DwarfSneezy = CommandTable+0x4E8C
	DwarfHappy = CommandTable+0x4EA4
	DwarfSleepy = CommandTable+0x4EBC
	DwarfBashful = CommandTable+0x4ED4
	DwarfDopey = CommandTable+0x4EEC
	DarkAxis = CommandTable+0x4F04
	DarkSplicer = CommandTable+0x4F1C
	Illusion1 = CommandTable+0x4F34
	Illusion2 = CommandTable+0x4F4C
	Illusion3 = CommandTable+0x4F64
	Illusion4 = CommandTable+0x4F7C
	Illusion5 = CommandTable+0x4F94
	DeckEnd = CommandTable+0x4FAC
	Slide = CommandTable+0x4FC4
	Jump = CommandTable+0x4FDC
	HiJump = CommandTable+0x4FF4
	DodgeRoll = CommandTable+0x500C
	ThunderRoll = CommandTable+0x5024
	QuickRoll = CommandTable+0x503C
	FireRoll = CommandTable+0x5054
	AirSlide = CommandTable+0x506C
	IceSlide = CommandTable+0x5084
	SlideTurn = CommandTable+0x509C
	Glide = CommandTable+0x50B4
	SuperGlide = CommandTable+0x50CC
	FireGlide = CommandTable+0x50E4
	HomingSlide = CommandTable+0x50FC
	Tereport = CommandTable+0x5114
	SonicImpact = CommandTable+0x512C
	SkyVault = CommandTable+0x5144
	Guard = CommandTable+0x515C
	HealGuard = CommandTable+0x5174
	FocusGuard = CommandTable+0x518C
	ShockGuard = CommandTable+0x51A4
	PoisonGuard = CommandTable+0x51BC
	Reflect = CommandTable+0x51D4
	HealReflect = CommandTable+0x51EC
	FocusReflect = CommandTable+0x5204
	ConfuseReflect = CommandTable+0x521C
	StopReflect = CommandTable+0x5234
	GuardSlash = CommandTable+0x524C
	GuardImpact = CommandTable+0x5264
	BackBreaker = CommandTable+0x527C
	ReflectPulse = CommandTable+0x5294
	CounterRaid = CommandTable+0x52AC
	CounterBlitz = CommandTable+0x52C4
	CounterCharge = CommandTable+0x52DC
	AirRecovery = CommandTable+0x52F4
	ShootLock = CommandTable+0x530C
	StarBurst = CommandTable+0x5324
	FlameSpark = CommandTable+0x533C
	ChaosGunner = CommandTable+0x5354
	BubbleBlaster = CommandTable+0x536C
	DarkVolley = CommandTable+0x5384
	Ragnarock = CommandTable+0x539C
	StormShock = CommandTable+0x53B4
	BioBarrage = CommandTable+0x53CC
	RainbowShower = CommandTable+0x53E4
	PsychicsPulse = CommandTable+0x53FC
	PhotonCharge = CommandTable+0x5414
	IceSlider = CommandTable+0x542C
	WarpDrive = CommandTable+0x5444
	ShadowRunner = CommandTable+0x545C
	DarkCannon = CommandTable+0x5474
	UltimaCannon = CommandTable+0x548C
	ShinyBloom = CommandTable+0x54A4
	BladeBallista = CommandTable+0x54BC
	Save = CommandTable+0x54D4
	Talk = CommandTable+0x54EC
	Open = CommandTable+0x5504
	Check = CommandTable+0x551C
	Shop = CommandTable+0x5534
	action5 = CommandTable+0x554C
	Cover = CommandTable+0x5564
	Goto = CommandTable+0x557C
	Goal = CommandTable+0x5594
	Call = CommandTable+0x55AC
	LastDance = CommandTable+0x55C4
	BraveRescue = CommandTable+0x55DC
	BraveRevenge = CommandTable+0x55F4
	BraveSlash = CommandTable+0x560C
	WhiteSilence = CommandTable+0x5624
	BoulderBreaker = CommandTable+0x563C
	SwingSlash = CommandTable+0x5654
	StitchShoot = CommandTable+0x566C
	StitchStrike = CommandTable+0x5684
	HolyFlood = CommandTable+0x569C
	DualLimit = CommandTable+0x56B4
	HangOn = CommandTable+0x56CC
	PunishKitty = CommandTable+0x56E4
	FairyMagic = CommandTable+0x56FC
	TurnOver = CommandTable+0x5714
	action25 = CommandTable+0x572C
	action26 = CommandTable+0x5744
	HealLight = CommandTable+0x575C
	NetAccess = CommandTable+0x5774
	NetWarp = CommandTable+0x578C
	NetReady = CommandTable+0x57A4
	NetCancel = CommandTable+0x57BC
	NetExchange = CommandTable+0x57D4
	NetStart = CommandTable+0x57EC
	DebugJump = CommandTable+0x5804
	StyleNormal = CommandTable+0x581C
	StyleFatalMode = CommandTable+0x5834
	StyleMagicWish = CommandTable+0x584C
	StyleSpeedRave = CommandTable+0x5864
	StyleFireBlazer = CommandTable+0x587C
	StyleDiamondDust = CommandTable+0x5894
	StyleThunderBolt = CommandTable+0x58AC
	StyleCyclone = CommandTable+0x58C4
	StyleBladeCharge = CommandTable+0x58DC
	StyleSkyRider = CommandTable+0x58F4
	StyleRockBreaker = CommandTable+0x590C
	StyleGhostDrive = CommandTable+0x5924
	StyleRhythmMixer = CommandTable+0x593C
	StyleDarkImpulse = CommandTable+0x5954
	StyleWingBlade = CommandTable+0x596C
	StyleIceBlast = CommandTable+0x5984
	StyleEnd = CommandTable+0x599C
	LinkNull = CommandTable+0x59B4
	LinkKing = CommandTable+0x59CC
	LinkDonald = CommandTable+0x59E4
	LinkGoofy = CommandTable+0x59FC
	LinkStitch = CommandTable+0x5A14
	LinkPan = CommandTable+0x5A2C
	LinkMaleficent = CommandTable+0x5A44
	LinkCinderella = CommandTable+0x5A5C
	LinkSnowWhite = CommandTable+0x5A74
	LinkZack = CommandTable+0x5A8C
	LinkPete = CommandTable+0x5AA4
	LinkAqua = CommandTable+0x5ABC
	LinkVentus = CommandTable+0x5AD4
	LinkTerra = CommandTable+0x5AEC
	LinkArmoredAqua = CommandTable+0x5B04
	LinkArmoredVentus = CommandTable+0x5B1C
	LinkArmoredTerra = CommandTable+0x5B34
	LinkVanitas = CommandTable+0x5B4C
	LinkKingR = CommandTable+0x5B64
	LinkDonaldR = CommandTable+0x5B7C
	LinkGoofyR = CommandTable+0x5B94
	LinkStitchR = CommandTable+0x5BAC
	LinkPanR = CommandTable+0x5BC4
	LinkMaleficentR = CommandTable+0x5BDC
	LinkCinderellaR = CommandTable+0x5BF4
	LinkSnowWhiteR = CommandTable+0x5C0C
	LinkZackR = CommandTable+0x5C24
	LinkPeteR = CommandTable+0x5C3C
	LinkAquaR = CommandTable+0x5C54
	LinkVentusR = CommandTable+0x5C6C
	LinkTerraR = CommandTable+0x5C84
	LinkPC1 = CommandTable+0x5C9C
	LinkPC2 = CommandTable+0x5CB4
	LinkPC3 = CommandTable+0x5CCC
	LinkPC4 = CommandTable+0x5CE4
	LinkPC5 = CommandTable+0x5CFC
	LinkPC6 = CommandTable+0x5D14
	LinkPC7 = CommandTable+0x5D2C
	LinkPC8 = CommandTable+0x5D44
	LinkEnd = CommandTable+0x5D5C
	IllusionNull = CommandTable+0x5D74
	IllusionTypeM = CommandTable+0x5D8C
	IllusionTypeS = CommandTable+0x5DA4
	IllusionTypeB = CommandTable+0x5DBC
	IllusionTypeP = CommandTable+0x5DD4
	IllusionTypeI = CommandTable+0x5DEC
	IllusionEnd = CommandTable+0x5E04
	IllusionAttack1 = CommandTable+0x5E1C
	IllusionAttack2 = CommandTable+0x5E34
	IllusionAttack3 = CommandTable+0x5E4C
	IllusionAttack4 = CommandTable+0x5E64
	IllusionAttack5 = CommandTable+0x5E7C
	IllusionFinish1 = CommandTable+0x5E94
	IllusionFinish2 = CommandTable+0x5EAC
	IllusionFinish3 = CommandTable+0x5EC4
	IllusionFinish4 = CommandTable+0x5EDC
	IllusionFinish5 = CommandTable+0x5EF4
	IllusionDeck1 = CommandTable+0x5F0C
	IllusionDeck2 = CommandTable+0x5F24
	IllusionDeck3 = CommandTable+0x5F3C
	IllusionDeck4 = CommandTable+0x5F54
	IllusionDeck5 = CommandTable+0x5F6C
	IllusionAction1 = CommandTable+0x5F84
	IllusionAction2 = CommandTable+0x5F9C
	IllusionAction3 = CommandTable+0x5FB4
	IllusionAction4 = CommandTable+0x5FCC
	IllusionAction5 = CommandTable+0x5FE4
	Enchant_None = CommandTable+0x5FFC
	QuickReload = CommandTable+0x6014
	Haste = CommandTable+0x602C
	Protect = CommandTable+0x6044
	Shell = CommandTable+0x605C
	AttackUp = CommandTable+0x6074
	MagicUp = CommandTable+0x608C
	Regeneration = CommandTable+0x60A4
	MunnyUp = CommandTable+0x60BC
	Berserk = CommandTable+0x60D4
	MagicBarrier = CommandTable+0x60EC
	AttackBarrier = CommandTable+0x6104
	Levitate = CommandTable+0x611C
	Reraise = CommandTable+0x6134
	AutoTeleport = CommandTable+0x614C
	AutoRecovery = CommandTable+0x6164
	Steal = CommandTable+0x617C
	Drain = CommandTable+0x6194
	DoubleHit = CommandTable+0x61AC
	ShootRave = CommandTable+0x61C4
	OverDrive = CommandTable+0x61DC
	BurnStrike = CommandTable+0x61F4
	GaugeBoost = CommandTable+0x620C
	AutoCounter = CommandTable+0x6224
	StunStrike = CommandTable+0x623C
	EXPx2 = CommandTable+0x6254
	CPx2 = CommandTable+0x626C
	AutoGuard = CommandTable+0x6284
	Unknown = CommandTable+0x629C
	Random = CommandTable+0x62B4
	Ability_None = CommandTable+0x62CC
	TreasureMagnet = CommandTable+0x62E4
	HpPrizeUp = CommandTable+0x62FC
	LinkPrizeUp = CommandTable+0x6314
	LuckyStrike = CommandTable+0x632C
	HpUp = CommandTable+0x6344
	Exp0 = CommandTable+0x635C
	FireUp = CommandTable+0x6374
	BlizzardUp = CommandTable+0x638C
	ThunderUp = CommandTable+0x63A4
	CureUp = CommandTable+0x63BC
	ItemUp = CommandTable+0x63D4
	AttackHaste = CommandTable+0x63EC
	MagicHaste = CommandTable+0x6404
	ComboFBoost = CommandTable+0x641C
	FinishBoost = CommandTable+0x6434
	ComboPlus = CommandTable+0x644C
	AirComboPlus = CommandTable+0x6464
	FireGuard = CommandTable+0x647C
	BlizzardGuard = CommandTable+0x6494
	ThunderGuard = CommandTable+0x64AC
	DarkGuard = CommandTable+0x64C4
	ReloadBoost = CommandTable+0x64DC
	Defender = CommandTable+0x64F4
	ExpChance = CommandTable+0x650C
	WalkingExp = CommandTable+0x6524
	DamageSyphon = CommandTable+0x653C
	SecondChance = CommandTable+0x6554
	OnceMore = CommandTable+0x656C
	Scan = CommandTable+0x6584
	LeafBracer = CommandTable+0x659C
	PRIZE_START = CommandTable+0x65B4
	PRIZE_483 = CommandTable+0x65CC
	PRIZE_484 = CommandTable+0x65E4
	PRIZE_485 = CommandTable+0x65FC
	PRIZE_486 = CommandTable+0x6614
	PRIZE_487 = CommandTable+0x662C
	PRIZE_488 = CommandTable+0x6644
	PRIZE_489 = CommandTable+0x665C
	PRIZE_490 = CommandTable+0x6674
	PRIZE_491 = CommandTable+0x668C
	PRIZE_492 = CommandTable+0x66A4
	PRIZE_493 = CommandTable+0x66BC
	PRIZE_494 = CommandTable+0x66D4
	PRIZE_495 = CommandTable+0x66EC
	PRIZE_496 = CommandTable+0x6704
	PRIZE_END = CommandTable+0x671C
	SetCommands()
end


end


--- Brother this is to Set this Bits Flag for the Slot Costs 
function Cost(addr, cost)
	if All ~= nil and cost > 0 then cost = All end
	local value = ReadByte(addr)
	WriteByte(addr, cost*16 + value%16)
end


--- Here you Set up Command Slot Costs
function SetCommands()
if CommandTable ~= nil and ReadByte(CommandTable+0x44C8) == 2 then
	Cost(None, 0)
	Cost(Attack, 0)
	Cost(Blitz01, 0)
	Cost(Blitz02, 0)
	Cost(Blitz03, 0)
	Cost(Blitz04, 0)
	Cost(Blitz05, 0)
	Cost(Blitz06, 0)
	Cost(Barrage07, 0)
	Cost(Barrage08, 0)
	Cost(Barrage09, 0)
	Cost(Barrage10, 0)
	Cost(Barrage11, 0)
	Cost(Barrage12, 0)
	Cost(Barrage13, 0)
	Cost(Barrage14, 0)
	Cost(Combo15, 0)
	Cost(Finish, 0)
	Cost(CriticalImpact, 0)
	Cost(Spellweaver, 0)
	Cost(SpeedRave, 0)
	Cost(FireBlazer, 0)
	Cost(DiamondDust, 0)
	Cost(ThunderBolt, 0)
	Cost(Cyclone, 0)
	Cost(BladeCharge, 0)
	Cost(SkyRider, 0)
	Cost(RockBreaker, 0)
	Cost(GhostDrive, 0)
	Cost(RhythmMixer, 0)
	Cost(DarkImpulse, 0)
	Cost(WingBlade, 0)
	Cost(IceBlast, 0)
	Cost(DLink1, 0)
	Cost(DLink2, 0)
	Cost(DLink3, 0)
	Cost(DLink4, 0)
	Cost(DLink5, 0)
	Cost(DLink6, 0)
	Cost(DLink7, 0)
	Cost(DLink8, 0)
	Cost(DLink9, 0)
	Cost(DLink10, 0)
	Cost(DLink11, 0)
	Cost(DLink12, 0)
	Cost(DLink13, 0)
	Cost(Combo17, 0)
	Cost(DLink17, 0)
	Cost(DLink1R, 0)
	Cost(DLink2R, 0)
	Cost(DLink3R, 0)
	Cost(DLink4R, 0)
	Cost(DLink5R, 0)
	Cost(DLink6R, 0)
	Cost(DLink7R, 0)
	Cost(DLink8R, 0)
	Cost(DLink9R, 0)
	Cost(DLink10R, 0)
	Cost(DLink11R, 0)
	Cost(DLink12R, 0)
	Cost(DLink13R, 0)
	Cost(FinishV01, 0)
	Cost(FinishA02, 0)
	Cost(FinishT03, 0)
	Cost(FinishV11, 0)
	Cost(FinishA12, 0)
	Cost(FinishT13, 0)
	Cost(FinishC14, 0)
	Cost(FinishC15, 0)
	Cost(FinishV21, 0)
	Cost(FinishA22, 0)
	Cost(FinishT23, 0)
	Cost(FinishC24, 0)
	Cost(FinishC25, 0)
	Cost(FinishC26, 0)
	Cost(FinishC27, 0)
	Cost(FinishV31, 0)
	Cost(FinishA32, 0)
	Cost(FinishT33, 0)
	Cost(FinishC34, 0)
	Cost(FinishC35, 0)
	Cost(FinishC36, 0)
	Cost(FinishV41, 0)
	Cost(FinishA42, 0)
	Cost(FinishT43, 0)
	Cost(FinishC44, 0)
	Cost(FinishC45, 0)
	Cost(FinishC46, 0)
	Cost(Celestial, 0)
	Cost(TeleportBlast, 0)
	Cost(DestroyArts, 0)
	Cost(QuickBlitz, 1)
	Cost(Blitz, 1)
	Cost(MagicHour, 1)
	Cost(MeteorBurst, 1)
	Cost(SlidingDash, 1)
	Cost(FireDash, 1)
	Cost(DarkHaze, 1)
	Cost(SonicRave, 1)
	Cost(ChaosRave, 1)
	Cost(Zantetsuken, 1)
	Cost(StrikeRaid, 1)
	Cost(FreezeRaid, 1)
	Cost(TreasureRaid, 1)
	Cost(SparkRaid, 1)
	Cost(WindRaid, 1)
	Cost(FireSurge, 1)
	Cost(BarrierSurge, 1)
	Cost(ThunderSurge, 1)
	Cost(AerialSlam, 1)
	Cost(SoloArcanum, 1)
	Cost(LastArcanum, 1)
	Cost(TimeSplicer, 1)
	Cost(PoisonBlade, 1)
	Cost(WishBlade, 1)
	Cost(BlizzardBlade, 1)
	Cost(StunBlade, 1)
	Cost(SlotBlade, 1)
	Cost(FireStrike, 1)
	Cost(ConfuseStrike, 1)
	Cost(BindStrike, 1)
	Cost(TornadoStrike, 1)
	Cost(BrutalForce, 1)
	Cost(MagneSpiral, 1)
	Cost(Salvation, 1)
	Cost(Kamaitachi, 1)
	Cost(Kishikaisei, 1)
	Cost(MagneBreaker, 1)
	Cost(GaiaImpact, 1)
	Cost(Sutemi, 1)
	Cost(BreakTime, 1)
	Cost(Fire, 1)
	Cost(Fira, 1)
	Cost(Firaga, 1)
	Cost(DarkFiraga, 1)
	Cost(FiragaStorm, 1)
	Cost(TripleFiraga, 1)
	Cost(SlowFiraga, 1)
	Cost(Blizzard, 1)
	Cost(Blizzara, 1)
	Cost(Blizzaga, 1)
	Cost(TripleBlizzaga, 1)
	Cost(Thunder, 1)
	Cost(Thundra, 1)
	Cost(Thundaga, 1)
	Cost(ThundagaShot, 1)
	Cost(Cure, 1)
	Cost(Cura, 1)
	Cost(Curaga, 1)
	Cost(Esuna, 1)
	Cost(DetoneShield, 1)
	Cost(DetoneSquare, 1)
	Cost(DetoneChaser, 1)
	Cost(ZeroGravity, 1)
	Cost(ZeroGravira, 1)
	Cost(ZeroGraviga, 1)
	Cost(Magne, 1)
	Cost(Magnera, 1)
	Cost(Magnega, 1)
	Cost(MunnyMagne, 1)
	Cost(HpMagne, 1)
	Cost(FocusMagne, 1)
	Cost(Aero, 1)
	Cost(Aera, 1)
	Cost(Aeroga, 1)
	Cost(Degenerate, 1)
	Cost(Holy, 1)
	Cost(Freeze, 1)
	Cost(GlacialArts, 1)
	Cost(IceBarrage, 1)
	Cost(FiragaBurst, 1)
	Cost(RagingStorm, 1)
	Cost(MegaFlare, 1)
	Cost(Quake, 1)
	Cost(Tornado, 1)
	Cost(Meteor, 1)
	Cost(Transcendence, 1)
	Cost(Minimum, 1)
	Cost(BlackOut, 1)
	Cost(FiragaSpark, 1)
	Cost(Confuse, 1)
	Cost(Bind, 1)
	Cost(Poison, 1)
	Cost(Slow, 1)
	Cost(Stop, 1)
	Cost(Stopra, 1)
	Cost(Stopga, 1)
	Cost(Sleple, 1)
	Cost(Potion, 1)
	Cost(HiPotion, 1)
	Cost(MegePotion, 1)
	Cost(Ether, 1)
	Cost(MegaEther, 1)
	Cost(Remedy, 1)
	Cost(Elixir, 1)
	Cost(LastElixir, 1)
	Cost(BalloonLetter, 1)
	Cost(Ice1, 1)
	Cost(Ice2, 1)
	Cost(Ice3, 1)
	Cost(Ice4, 1)
	Cost(Ice5, 1)
	Cost(Ice6, 1)
	Cost(Ice7, 1)
	Cost(Ice8, 1)
	Cost(Ice9, 1)
	Cost(Ice10, 1)
	Cost(Ice11, 1)
	Cost(Ice12, 1)
	Cost(Ice13, 1)
	Cost(Ice14, 1)
	Cost(FriendCure, 1)
	Cost(FriendCura, 1)
	Cost(FriendCuraga, 1)
	Cost(FriendEsuna, 1)
	Cost(Confetti, 1)
	Cost(Cracker, 1)
	Cost(Provoke, 1)
	Cost(GutsPose, 1)
	Cost(DeckScramble, 1)
	Cost(Banish, 1)
	Cost(RagingCharge, 1)
	Cost(Voltage, 1)
	Cost(TrinityLimit, 1)
	Cost(Gold, 1)
	Cost(Black, 1)
	Cost(DeckFinish, 1)
	Cost(DeckDarkVolley, 1)
	Cost(HolyStorm, 1)
	Cost(WishTurn, 1)
	Cost(FairyStep, 1)
	Cost(WishShot, 1)
	Cost(FairyCure, 1)
	Cost(DwarfDoc, 1)
	Cost(DwarfGrumpy, 1)
	Cost(DwarfSneezy, 1)
	Cost(DwarfHappy, 1)
	Cost(DwarfSleepy, 1)
	Cost(DwarfBashful, 1)
	Cost(DwarfDopey, 1)
	Cost(DarkAxis, 1)
	Cost(DarkSplicer, 1)
	Cost(Illusion1, 1)
	Cost(Illusion2, 1)
	Cost(Illusion3, 1)
	Cost(Illusion4, 1)
	Cost(Illusion5, 1)
	Cost(DeckEnd, 0)
	Cost(Slide, 0)
	Cost(Jump, 0)
	Cost(HiJump, 0)
	Cost(DodgeRoll, 0)
	Cost(ThunderRoll, 0)
	Cost(QuickRoll, 0)
	Cost(FireRoll, 0)
	Cost(AirSlide, 0)
	Cost(IceSlide, 0)
	Cost(SlideTurn, 0)
	Cost(Glide, 0)
	Cost(SuperGlide, 0)
	Cost(FireGlide, 0)
	Cost(HomingSlide, 0)
	Cost(Tereport, 0)
	Cost(SonicImpact, 0)
	Cost(SkyVault, 0)
	Cost(Guard, 0)
	Cost(HealGuard, 0)
	Cost(FocusGuard, 0)
	Cost(ShockGuard, 0)
	Cost(PoisonGuard, 0)
	Cost(Reflect, 0)
	Cost(HealReflect, 0)
	Cost(FocusReflect, 0)
	Cost(ConfuseReflect, 0)
	Cost(StopReflect, 0)
	Cost(GuardSlash, 0)
	Cost(GuardImpact, 0)
	Cost(BackBreaker, 0)
	Cost(ReflectPulse, 0)
	Cost(CounterRaid, 0)
	Cost(CounterBlitz, 0)
	Cost(CounterCharge, 0)
	Cost(AirRecovery, 0)
	Cost(ShootLock, 0)
	Cost(StarBurst, 0)
	Cost(FlameSpark, 0)
	Cost(ChaosGunner, 0)
	Cost(BubbleBlaster, 0)
	Cost(DarkVolley, 0)
	Cost(Ragnarock, 0)
	Cost(StormShock, 0)
	Cost(BioBarrage, 0)
	Cost(RainbowShower, 0)
	Cost(PsychicsPulse, 0)
	Cost(PhotonCharge, 0)
	Cost(IceSlider, 0)
	Cost(WarpDrive, 0)
	Cost(ShadowRunner, 0)
	Cost(DarkCannon, 0)
	Cost(UltimaCannon, 0)
	Cost(ShinyBloom, 0)
	Cost(BladeBallista, 0)
	Cost(Save, 0)
	Cost(Talk, 0)
	Cost(Open, 0)
	Cost(Check, 0)
	Cost(Shop, 0)
	Cost(action5, 0)
	Cost(Cover, 0)
	Cost(Goto, 0)
	Cost(Goal, 0)
	Cost(Call, 0)
	Cost(LastDance, 0)
	Cost(BraveRescue, 0)
	Cost(BraveRevenge, 0)
	Cost(BraveSlash, 0)
	Cost(WhiteSilence, 0)
	Cost(BoulderBreaker, 0)
	Cost(SwingSlash, 0)
	Cost(StitchShoot, 0)
	Cost(StitchStrike, 0)
	Cost(HolyFlood, 0)
	Cost(DualLimit, 0)
	Cost(HangOn, 0)
	Cost(PunishKitty, 0)
	Cost(FairyMagic, 0)
	Cost(TurnOver, 0)
	Cost(action25, 0)
	Cost(action26, 0)
	Cost(HealLight, 0)
	Cost(NetAccess, 0)
	Cost(NetWarp, 0)
	Cost(NetReady, 0)
	Cost(NetCancel, 0)
	Cost(NetExchange, 0)
	Cost(NetStart, 0)
	Cost(DebugJump, 0)
	Cost(StyleNormal, 0)
	Cost(StyleFatalMode, 0)
	Cost(StyleMagicWish, 0)
	Cost(StyleSpeedRave, 0)
	Cost(StyleFireBlazer, 0)
	Cost(StyleDiamondDust, 0)
	Cost(StyleThunderBolt, 0)
	Cost(StyleCyclone, 0)
	Cost(StyleBladeCharge, 0)
	Cost(StyleSkyRider, 0)
	Cost(StyleRockBreaker, 0)
	Cost(StyleGhostDrive, 0)
	Cost(StyleRhythmMixer, 0)
	Cost(StyleDarkImpulse, 0)
	Cost(StyleWingBlade, 0)
	Cost(StyleIceBlast, 0)
	Cost(StyleEnd, 0)
	Cost(LinkNull, 0)
	Cost(LinkKing, 0)
	Cost(LinkDonald, 0)
	Cost(LinkGoofy, 0)
	Cost(LinkStitch, 0)
	Cost(LinkPan, 0)
	Cost(LinkMaleficent, 0)
	Cost(LinkCinderella, 0)
	Cost(LinkSnowWhite, 0)
	Cost(LinkZack, 0)
	Cost(LinkPete, 0)
	Cost(LinkAqua, 0)
	Cost(LinkVentus, 0)
	Cost(LinkTerra, 0)
	Cost(LinkArmoredAqua, 0)
	Cost(LinkArmoredVentus, 0)
	Cost(LinkArmoredTerra, 0)
	Cost(LinkVanitas, 0)
	Cost(LinkKingR, 0)
	Cost(LinkDonaldR, 0)
	Cost(LinkGoofyR, 0)
	Cost(LinkStitchR, 0)
	Cost(LinkPanR, 0)
	Cost(LinkMaleficentR, 0)
	Cost(LinkCinderellaR, 0)
	Cost(LinkSnowWhiteR, 0)
	Cost(LinkZackR, 0)
	Cost(LinkPeteR, 0)
	Cost(LinkAquaR, 0)
	Cost(LinkVentusR, 0)
	Cost(LinkTerraR, 0)
	Cost(LinkPC1, 0)
	Cost(LinkPC2, 0)
	Cost(LinkPC3, 0)
	Cost(LinkPC4, 0)
	Cost(LinkPC5, 0)
	Cost(LinkPC6, 0)
	Cost(LinkPC7, 0)
	Cost(LinkPC8, 0)
	Cost(LinkEnd, 0)
	Cost(IllusionNull, 0)
	Cost(IllusionTypeM, 0)
	Cost(IllusionTypeS, 0)
	Cost(IllusionTypeB, 0)
	Cost(IllusionTypeP, 0)
	Cost(IllusionTypeI, 0)
	Cost(IllusionEnd, 0)
	Cost(IllusionAttack1, 0)
	Cost(IllusionAttack2, 0)
	Cost(IllusionAttack3, 0)
	Cost(IllusionAttack4, 0)
	Cost(IllusionAttack5, 0)
	Cost(IllusionFinish1, 0)
	Cost(IllusionFinish2, 0)
	Cost(IllusionFinish3, 0)
	Cost(IllusionFinish4, 0)
	Cost(IllusionFinish5, 0)
	Cost(IllusionDeck1, 0)
	Cost(IllusionDeck2, 0)
	Cost(IllusionDeck3, 0)
	Cost(IllusionDeck4, 0)
	Cost(IllusionDeck5, 0)
	Cost(IllusionAction1, 0)
	Cost(IllusionAction2, 0)
	Cost(IllusionAction3, 0)
	Cost(IllusionAction4, 0)
	Cost(IllusionAction5, 0)
	Cost(Enchant_None, 0)
	Cost(QuickReload, 0)
	Cost(Haste, 0)
	Cost(Protect, 0)
	Cost(Shell, 0)
	Cost(AttackUp, 0)
	Cost(MagicUp, 0)
	Cost(Regeneration, 0)
	Cost(MunnyUp, 0)
	Cost(Berserk, 0)
	Cost(MagicBarrier, 0)
	Cost(AttackBarrier, 0)
	Cost(Levitate, 0)
	Cost(Reraise, 0)
	Cost(AutoTeleport, 0)
	Cost(AutoRecovery, 0)
	Cost(Steal, 0)
	Cost(Drain, 0)
	Cost(DoubleHit, 0)
	Cost(ShootRave, 0)
	Cost(OverDrive, 0)
	Cost(BurnStrike, 0)
	Cost(GaugeBoost, 0)
	Cost(AutoCounter, 0)
	Cost(StunStrike, 0)
	Cost(EXPx2, 0)
	Cost(CPx2, 0)
	Cost(AutoGuard, 0)
	Cost(Unknown, 0)
	Cost(Random, 0)
	Cost(Ability_None, 0)
	Cost(TreasureMagnet, 0)
	Cost(HpPrizeUp, 0)
	Cost(LinkPrizeUp, 0)
	Cost(LuckyStrike, 0)
	Cost(HpUp, 0)
	Cost(Exp0, 0)
	Cost(FireUp, 0)
	Cost(BlizzardUp, 0)
	Cost(ThunderUp, 0)
	Cost(CureUp, 0)
	Cost(ItemUp, 0)
	Cost(AttackHaste, 0)
	Cost(MagicHaste, 0)
	Cost(ComboFBoost, 0)
	Cost(FinishBoost, 0)
	Cost(ComboPlus, 0)
	Cost(AirComboPlus, 0)
	Cost(FireGuard, 0)
	Cost(BlizzardGuard, 0)
	Cost(ThunderGuard, 0)
	Cost(DarkGuard, 0)
	Cost(ReloadBoost, 0)
	Cost(Defender, 0)
	Cost(ExpChance, 0)
	Cost(WalkingExp, 0)
	Cost(DamageSyphon, 0)
	Cost(SecondChance, 0)
	Cost(OnceMore, 0)
	Cost(Scan, 0)
	Cost(LeafBracer, 0)
	Cost(PRIZE_START, 0)
	Cost(PRIZE_483, 0)
	Cost(PRIZE_484, 0)
	Cost(PRIZE_485, 0)
	Cost(PRIZE_486, 0)
	Cost(PRIZE_487, 0)
	Cost(PRIZE_488, 0)
	Cost(PRIZE_489, 0)
	Cost(PRIZE_490, 0)
	Cost(PRIZE_491, 0)
	Cost(PRIZE_492, 0)
	Cost(PRIZE_493, 0)
	Cost(PRIZE_494, 0)
	Cost(PRIZE_495, 0)
	Cost(PRIZE_496, 0)
	Cost(PRIZE_END, 0)
end
end