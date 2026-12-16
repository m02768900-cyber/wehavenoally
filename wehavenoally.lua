-- HASMORD.HUB Logo Entegrasyonu (Sol Üst Logo Rozeti, Radar Merkez Logosu, Sandık Paneli Logosu & ESP Logosu)
-- HasmordRBX_HUB v3.0 PRO | Wukashi Classic Full Hub (HasmordRBX Combat Pattern UI)
-- Pure Luau / Roblox LocalScript (Executor / StarterPlayerScripts)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local UIS = game:GetService("UserInputService")
local UserInputService = UIS
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local StatsService = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer
local lp = LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local existingHub = PlayerGui:FindFirstChild("HasmordRBX_HUB")
if existingHub then
	existingHub:Destroy()
end

local Config = {
	Version = "3.0 PRO",
	ToggleKeys = {Enum.KeyCode.RightControl, Enum.KeyCode.RightAlt},
	StreamerKey = Enum.KeyCode.F8,
	ScrollSaveKey = Enum.KeyCode.K,
	QuickTpNearestKey = Enum.KeyCode.B,
	NoFallDamageEnabled = false,
	AntiAfkEnabled = true,
	SmartCombatStick = true,
	CombatOrbitRadius = 3.6,
	CombatOrbitSpeed = 5.5,
	ChestTpKeyIndex = 0,
	ScrollFolder = "WukashiScroll",
	ScrollAutoOpenLast = true,
	ScrollAutoName = "Konum",
	ScrollTeleportOffset = Vector3.new(0, 3, 0),
	ChestTeleportOffset = Vector3.new(0, 3.5, 0),
	CarryDeliverPos = Vector3.new(-932, 472, 4427),
	CarryDeliverOffset = Vector3.new(0, 3, 0),
	LockedChestSuffix = "LockedChest",
	SelectedLockedPartName = "MistLockedChest",
	ExactChestName = "chestModel",
	MaxChestDistance = 20000,
	ChestSafePlayerRadius = 100,
	ChestClickCooldown = 0.15,
	CarryWaitTimeout = 2.0,
	DeliverSettleDelay = 0.25,
	RouteLocStayDelay = 10,
	VisitedCoordTolerance = 5.0,
	AvoidPdEnabled = true,
	AvoidPdDistance = 120,
	AutoChestInterval = 0.15,
	Width = 390,
	Height = 700,
	AutoRefreshInterval = 3.5,
	DiscordWebhookUrl = "",

	VillageCoords = {
		Leaf = Vector3.new(-5019, 1024, 1337),
		Sand = Vector3.new(-3263, 1107, 5375),
		Stone = Vector3.new(3554, 1350, -1225),
		Cloud = Vector3.new(2334, 2224, 1019),
		Rain = Vector3.new(2288, 1227, -3717),
		Mist = Vector3.new(-340.1650390625, 700.0808715820313, 4659.89453125),
		Snow = Vector3.new(-5794.607421875, 1791.759033203125, 1717.721923828125),
		Rogue = Vector3.new(-932, 472, 4427),
		Sound = Vector3.new(2953.811279296875, 1460.251220703125, -4349.97021484375),
	},

	VillageDeliverCoords = {
		Leaf = Vector3.new(-5794.607421875, 1791.759033203125, 1717.721923828125),
		Sand = Vector3.new(-3545.718017578125, 1149.906494140625, -5195.82861328125),
		Stone = Vector3.new(3942.08642578125, 1752.157958984375, -1665.3779296875),
		Cloud = Vector3.new(2259.827392578125, 2536.859375, 1288.8409423828126),
		Rain = Vector3.new(2953.811279296875, 1460.251220703125, -4349.97021484375),
		Mist = Vector3.new(-340.1650390625, 700.0808715820313, 4659.89453125),
		Snow = Vector3.new(-5794.607421875, 1791.759033203125, 1717.721923828125),
		Rogue = Vector3.new(-932, 472, 4427),
		Sound = Vector3.new(2953.811279296875, 1460.251220703125, -4349.97021484375),
	},

	VillageStatProfiles = {
		Leaf = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Sand = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Stone = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Cloud = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Rain = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Mist = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Snow = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Rogue = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
		Sound = {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0},
	},

	MenuFontName = "GothamBold",
	CustomTextHex = "#F2E8CD",
	CustomAccentHex = "#D4AF37",
	CustomBgHex = "#1C160E",
	CustomPanelHex = "#221C14",
	LogoImageId = "rbxassetid://7072718362",
	LogoToggleVisible = true,

	LobbyPlaceId = 93336680616145,
	IngamePlaceIds = {
		93336680616145,
	},

	ChestRouteCoords = {
		{n = "Outpost", x = -642.025634765625, y = 1420.5545654296876, z = 656.5108642578125},
		{n = "Sand", x = -3545.718017578125, y = 1149.906494140625, z = -5195.82861328125},
		{n = "sand2", x = -2912.883056640625, y = 1486.8275146484376, z = -1729.409423828125},
		{n = "outpost2", x = -2795.604248046875, y = 1416.851318359375, z = 869.7391357421875},
		{n = "Sasuke2", x = -4031.871826171875, y = 1397.8095703125, z = 3670.5234375},
		{n = "leaf", x = -5794.607421875, y = 1791.759033203125, z = 1717.721923828125},
		{n = "Mist", x = -340.1650390625, y = 700.0808715820313, z = 4659.89453125},
		{n = "Clooud", x = 2259.827392578125, y = 2536.859375, z = 1288.8409423828126},
		{n = "Stone", x = 3942.08642578125, y = 1752.157958984375, z = -1665.3779296875},
		{n = "rain", x = 2953.811279296875, y = 1460.251220703125, z = -4349.97021484375},
		{n = "waterfall", x = -592.7725830078125, y = 1885.88916015625, z = -1557.865478515625},
	},

	RadarAlertEnabled = true,
	StreamerMode = false,
	AutoExecute = true,
	AutoLoad = true,
	AutoResumeChestOnJoin = true,

	VoiceEnabled = true,
	SoundVolume = 2.0,
	AlertVolume = 1.8,

	SoundIds = {
		TabSwitch = "rbxassetid://101484492730073",
		MenuClick = "rbxassetid://105767502455945",
		AlertLoop = "rbxassetid://5603534974",
		TrollGiveAll = "rbxassetid://82719020266339",
	},

	RankKeywords = {
		"rank", "rütbe", "rutbe", "rankup", "rank_up", "promotion", "promote",
		"cooldown", "cd", "wait", "timer", "delay", "exam", "graduation", "nextrank"
	},
	RankActionKeywords = {
		"rankup", "rank_up", "rank up", "promote", "promotion", "nextrank",
		"next_rank", "rankexam", "graduation", "advance", "tierup", "tier_up"
	},
	JinchurikiKeywords = {
		"jinchuriki", "jinchūriki", "tailedbeast", "tailed beast",
		"bijuu", "biju", "kyuubi", "kurama", "shukaku"
	},
	TailedBeastVariants = {
		"1 Tail", "1Tail", "One Tail", "OneTail", "1-Tail", "Shukaku",
		"2 Tails", "2Tails", "Two Tails", "TwoTails", "2-Tail", "2-Tails", "Matatabi", "Nibi",
		"3 Tails", "3Tails", "Three Tails", "ThreeTails", "3-Tail", "3-Tails", "Isobu", "Sanbi",
		"4 Tails", "4Tails", "Four Tails", "FourTails", "4-Tail", "Son Goku", "SonGoku", "Yonbi",
		"5 Tails", "5Tails", "Five Tails", "FiveTails", "5-Tail", "Kokuo", "Gobi",
		"6 Tails", "6Tails", "Six Tails", "SixTails", "6-Tail", "Saiken", "Rokubi",
		"7 Tails", "7Tails", "Seven Tails", "SevenTails", "7-Tail", "Chomei", "Nanabi",
		"8 Tails", "8Tails", "Eight Tails", "EightTails", "8-Tail", "Gyuki", "Hachibi",
		"9 Tails", "9Tails", "Nine Tails", "NineTails", "9-Tail", "Kurama", "Kyuubi", "Kyubi",
		"10 Tails", "10Tails", "Ten Tails", "TenTails", "Juubi", "Jubi",
	},
	JinModeVariants = {
		"Baryon Mode", "BaryonMode", "Baryon",
		"Six Paths", "SixPaths", "SO6P",
		"Kurama Link", "KuramaLink", "Kurama Mode", "KuramaMode", "KCM2", "KCM 2", "KCM1", "KCM 1", "KCM",
		"Chakra Mode", "ChakraMode", "Chakra Cloak", "ChakraCloak",
		"Version 2", "Version2", "V2",
		"Version 1", "Version1", "V1",
		"Partial Transformation", "PartialTransformation",
		"Full Transformation", "FullTransformation", "Full Beast", "FullBeast", "Beast Mode", "BeastMode",
		"Tailed Beast Cloak", "Bijuu Mode", "Bijuu Cloak",
	},
	KnownEyes = {
		"Byakugan", "Pure Byakugan", "PureByakugan", "Tenseigan", "Sekeigan", "Seigan",
		"Ketsuryugan", "Enhanced Ketsuryugan", "EnhancedKetsuryugan", "Maruigan",
		"Pure Maruigan", "PureMaruigan", "Shokogan", "Rinnegan",
		"1 Tomoe Sharingan", "1TomoeSharingan", "2 Tomoe Sharingan", "2TomoeSharingan",
		"3 Tomoe Sharingan", "3TomoeSharingan", "Mangekyo", "EternalMangekyo", "Eternal Mangekyo",
	},
	KnownClans = {
		"Uchiha", "Hyuga", "Senju", "Sarutobi", "Akimichi", "Kura", "Shimura", "Fuma", "Lee",
		"Yakushi", "Jugo", "Yotsuki", "Kinuta", "Rai", "Aburame", "Chinoike", "Kidomaru", "Hino",
		"Oribe", "Kazesuna", "Houki", "Shirogane", "Hasu", "Emi", "Jikanjin", "Inuzuka", "Kamizuru",
		"Surredo", "Akafura", "Kusa", "Omezo", "Uzumaki", "Kaguya", "Sanshuo", "Menma", "Momochi",
		"Yuki", "Karatachi", "Suzumura", "Ryu", "Hozuki", "Hoshigaki", "Izuno", "Ariki", "Ranmaru",
		"Kyokuketsu", "Gekko", "Yamanaka", "Hatake", "Tenshi", "Iburi", "Kujaki", "Kurama", "Shirogi",
		"Yota", "Kiri", "Nara", "Shinku", "Haruno", "Fubuki", "Kappa", "Kuroya", "Fu", "Ohnoki",
		"Zetsu", "Otsusuki", "Namikaze", "Mori", "Haunting", "Hallow", "Nima",
	},
	KnownTitles = {
		"Hokage Advisor", "Ronin", "Vagabond", "Wanderer", "Outlaw", "Student",
		"Genin", "Chuunin", "Jonin", "Amekage", "Raikage", "Mizukage", "Kazekage", "Anbu",
	},
	KageKeywords = {"kage", "hokage", "kazekage", "mizukage", "raikage", "tsuchikage", "amekage"},
	SilverSpoonKeywords = {"silver spoon", "silverspoon"},
	VillageKeywords = {
		"Leaf", "Konohagakure", "Konoha", "Snow", "Yukigakure",
		"Rain", "Amegakure", "Ame", "Sand", "Sunagakure", "Suna",
		"Stone", "Iwagakure", "Iwa", "Cloud", "Kumogakure", "Kumo",
		"Mist", "Kirigakure", "Kiri", "Rogue", "Missing-Nin", "Missing Nin", "Outlaw",
		"Sound", "Otogakure", "Oto",
	},
	NpcFolders = {},
	BossNames = {"Wood Golem", "Boss"},
	BossKeywords = {"golem", "wood golem", "boss", "raid", "lord", "king", "monster"},
	MinBossMaxHealth = 5000,
	TargetOffset = Vector3.new(0, 0, 3.5),
	Interval = 0.35,
	BurstHits = 6,
	HitDelay = 0.06,
	AttackRemote = "",
	AttackRemoteArgs = {"{TARGET}"},

	EyeKeywords = {"eye", "göz", "lefteye", "righteye", "sol göz", "sağ göz", "sharingan", "rinnegan", "byakugan", "jougan", "tenseigan", "sekeigan", "seigan", "ketsuryugan", "maruigan", "shokogan", "mangekyo", "tomoe"},
	ClanKeywords = {"clan", "klan", "guild", "faction", "family", "kabile"},
	TitleKeywords = {"title", "tittle", "unvan", "tag", "epithet", "prefix", "role", "rank"},
	RankFieldKeywords = {"rank", "rütbe", "rutbe", "level", "lvl", "seviye", "tier", "class", "grade"},
	VillageFieldKeywords = {"village", "köy", "koy", "nation", "land", "ülke", "ulke", "home", "origin"},
	RyoKeywords = {"ryo", "yen", "money", "cash", "gold", "bounty"},
	SoundVillageKeywords = {"sound", "sound village", "otogakure", "oto", "sound ninja"},
	StaffKeywords = {"admin", "staff", "mod", "moderator", "owner", "developer", "dev", "helper", "gm", "gamemaster", "anti-cheat", "anticheat"},
	PdKeywords = {"police", "military police", "mp", "patrol", "enforcer", "warden", "guard", "law", "sheriff"},
	AlertCheckInterval = 3.5,
}

local TR = {
	SubTitle = "Wukashi Classic • INGAME Hop • En Yakın Oyuncu • Full Map",
	Ready = "Hazır",
	TabScan = "Oyuncu",
	TabScroll = "Scroll",
	TabAuto = "Oto",
	TabCustom = "Ayar",
	TargetIdPh = "Roblox UserId gir (örn: 12345678)...",
	FindJoinBtn = "Wukashi'de Bul ve Join Ol",
	ScanSearchPh = "Oyuncu, klan, köy, göz, jin, stat veya title ara...",
	ScanRefreshBtn = "Listeyi Yenile (Oto Aktif)",
	NearestEmpty = "En Yakın Oyuncu: Sunucuda başka oyuncu yok",
	SelectPlayer = "Bir oyuncu seç",
	RoleMetaEmpty = "Title: -   |   Rank: -   |   Köy: -",
	JinEmpty = "Jinchuriki: Jin değil",
	EyesEmpty = "Sol Göz: -   |   Sağ Göz: -",
	StatsEmpty = "Fibre: -  |  Soul: -  |  Hearth: -  |  Haste: -",
	InvEmpty = "Inventory: -",
	RyoEmpty = "Ryo Miktarı: -",
	EspSingleOn = "ESP Kapat (Seçili)",
	EspSingleOff = "ESP (Seçili)",
	EspAllOn = "ESP All: AÇIK",
	EspAllOff = "ESP All: KAPALI",
	WhitelistAdd = "Whitelist Ekle",
	WhitelistRemove = "Whitelist Çıkar",
	WhitelistInputPh = "Whitelist için oyuncu adı veya UserId...",
	WhitelistToggleBtn = "Ekle / Çıkar",
	SpectateOn = "İzlemeyi Bırak",
	SpectateOff = "İzle (Spectate)",
	NoAnbuJin = "Sunucuda ANBU veya Jinchuriki yok.",
	ChestSearchPh = "Sadece chestModel filtrele...",
	ChestScanBtn = "chestModel Tara (%d)",
	ChestTpNearest = "En Yakın chestModel TP",
	ChestAutoOff = "Oto Chest TP: KAPALI",
	ChestAutoOn = "Oto Chest TP: AÇIK (Part Teslim)",
	NoChestFound = "20000m içinde uygun chestModel yok.",
	WebhookPh = "Discord Webhook URL yapıştır...",
	WebhookSaveBtn = "Webhook Kaydet ve Test Et",
	ChestFarmHeader = "CHEST FARM",
	ChestFarmIdle = "Beklemede...",
	TpBoss = "Wood Golem / Boss'a Işınlan",
	HitBoss = "Boss'a Vuruş Gönder (1 Kez)",
	AutoBossOff = "Oto Boss: KAPALI",
	AutoBossOn = "Oto Boss: AÇIK",
	RankBypassOff = "Rank Cooldown Temizle: KAPALI",
	RankBypassOn = "Rank Cooldown Temizle: AÇIK",
	RankTriggerBtn = "Köy Statlarını Yükle / Rank Atla",
	EmptyServer = "INGAME Server Hop",
	RejoinBtn = "Rejoin (Sunucuya Yeniden Gir)",
	InstantResetBtn = "Instant Reset (Anında Sıfırla)",
	GiveAll = "Kendine Herşeyi Ver",
	AutoExecOn = "Auto Execute: AÇIK",
	AutoExecOff = "Auto Execute: KAPALI",
	AutoLoadOn = "Auto Load: AÇIK",
	AutoLoadOff = "Auto Load: KAPALI",
	StreamerOff = "Streamer Mode (ESP/Alarm Gizle): KAPALI",
	StreamerOn = "Streamer Mode (ESP/Alarm Gizle): AÇIK",
	RadarOn = "Radar Alert: AÇIK",
	RadarOff = "Radar Alert: KAPALI",
	RadarMenuOff = "Radar Alert Menüsü: KAPALI",
	RadarMenuOn = "Radar Alert Menüsü: AÇIK",
	RadarMenuInfo = "Streamer Mode açıkken menü açık kalır; alarm ve ESP gizlenir.",
	RadarSilence = "Alarmı Sustur",
	RadarResetAck = "Uyarıyı Sıfırla",
	PotatoOff = "Patates Grafik: KAPALI",
	PotatoOn = "Patates Grafik: AÇIK",
	OptOff = "Optimizasyon Modu: KAPALI",
	OptOn = "Optimizasyon Modu: AÇIK",
	VoiceOn = "Sesler: AÇIK",
	VoiceOff = "Sesler: KAPALI",
	NoFallOn = "Fall Damage Kapatma: AÇIK",
	NoFallOff = "Fall Damage Kapatma: KAPALI",
	AntiAfkOn = "Anti-AFK: AÇIK",
	AntiAfkOff = "Anti-AFK: KAPALI",
	OrbitStickOn = "Combat Orbit: AÇIK",
	OrbitStickOff = "Combat Orbit: KAPALI",
	ChestKeyPrefix = "Oto Chest TP Tuşu: %s",
	ScaleDown = "Boyutu Küçült (-0.05)",
	ScaleUp = "Boyutu Büyüt (+0.05)",
	CornerStyle = "Köşe Stili: %s",
	ResetPos = "Konumları Sıfırla",
	AckBtn = "Biliyorum",
	None = "Yok",
	NoClan = "Klan Yok",
	NoVillage = "Köy Yok",
	EmptyInv = "Boş",
	NotJin = "Jin değil",
	NormalEye = "Normal",
	OnText = "AÇIK",
	OffText = "KAPALI",
}

local function L(key)
	return TR[key] or key
end

local function trim(s)
	return tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function normalizeAssetId(raw)
	local s = trim(raw)
	if s == "" then return "" end
	if not s:find("rbxassetid://", 1, true) and not s:find("rbxasset://", 1, true) and tonumber(s) then
		return "rbxassetid://" .. s
	end
	return s
end

-- FIX: attachHasmordLogo artık Config tanımlandıktan sonra ve normalizeAssetId ile güvenli çalışacak şekilde yukarı alındı
local function attachHasmordLogo(parent, sizeOffset, posUdim, zIdx, transparency, nameStr)
	if not parent or typeof(parent) ~= "Instance" then return nil end
	local badgeName = nameStr or "HasmordBrandLogo"
	local existing = parent:FindFirstChild(badgeName)
	if existing then pcall(function() existing:Destroy() end) end
	local assetStr = normalizeAssetId(Config.LogoImageId)
	if assetStr == "" then return nil end
	local ok, img = pcall(function()
		local el = Instance.new("ImageLabel")
		el.Name = badgeName
		el.BackgroundTransparency = 1
		el.Image = assetStr
		el.ImageTransparency = tonumber(transparency) or 0
		el.ScaleType = Enum.ScaleType.Fit
		el.Size = sizeOffset or UDim2.fromOffset(22, 22)
		el.Position = posUdim or UDim2.new(0, 6, 0.5, -11)
		el.ZIndex = tonumber(zIdx) or ((parent.ZIndex or 1) + 1)
		el.Parent = parent
		return el
	end)
	return ok and img or nil
end

local Palettes = {
	Gold = {
		BgTop = Color3.fromRGB(28, 22, 14), BgBot = Color3.fromRGB(11, 9, 7), Panel2 = Color3.fromRGB(34, 28, 20),
		Accent = Color3.fromRGB(212, 175, 55), AccentLight = Color3.fromRGB(247, 222, 126), AccentDark = Color3.fromRGB(128, 96, 22),
		Text = Color3.fromRGB(242, 232, 205), Muted = Color3.fromRGB(156, 141, 108), Dark = Color3.fromRGB(30, 20, 5),
	},
	Sakura = {
		BgTop = Color3.fromRGB(36, 18, 28), BgBot = Color3.fromRGB(15, 8, 12), Panel2 = Color3.fromRGB(46, 23, 36),
		Accent = Color3.fromRGB(244, 143, 177), AccentLight = Color3.fromRGB(255, 205, 224), AccentDark = Color3.fromRGB(150, 62, 96),
		Text = Color3.fromRGB(255, 238, 245), Muted = Color3.fromRGB(185, 145, 162), Dark = Color3.fromRGB(38, 12, 22),
	},
	Cyan = {
		BgTop = Color3.fromRGB(14, 26, 34), BgBot = Color3.fromRGB(7, 12, 16), Panel2 = Color3.fromRGB(20, 36, 46),
		Accent = Color3.fromRGB(78, 205, 196), AccentLight = Color3.fromRGB(165, 245, 240), AccentDark = Color3.fromRGB(32, 112, 110),
		Text = Color3.fromRGB(224, 245, 248), Muted = Color3.fromRGB(130, 168, 175), Dark = Color3.fromRGB(8, 24, 28),
	},
	Crimson = {
		BgTop = Color3.fromRGB(34, 14, 14), BgBot = Color3.fromRGB(13, 6, 6), Panel2 = Color3.fromRGB(46, 20, 20),
		Accent = Color3.fromRGB(224, 82, 82), AccentLight = Color3.fromRGB(255, 155, 155), AccentDark = Color3.fromRGB(130, 32, 32),
		Text = Color3.fromRGB(250, 230, 230), Muted = Color3.fromRGB(175, 132, 132), Dark = Color3.fromRGB(32, 8, 8),
	},
}

local AvailableFonts = {
	{label = "GothamBold", font = Enum.Font.GothamBold},
	{label = "GothamBlack", font = Enum.Font.GothamBlack},
	{label = "Gotham", font = Enum.Font.Gotham},
	{label = "FredokaOne", font = Enum.Font.FredokaOne},
	{label = "SourceSansBold", font = Enum.Font.SourceSansBold},
	{label = "RobotoMono", font = Enum.Font.RobotoMono},
	{label = "Code", font = Enum.Font.Code},
}

local function resolveFontEnum(fontName)
	local target = tostring(fontName or "GothamBold"):lower():gsub("%s+", "")
	for _, entry in ipairs(AvailableFonts) do
		if entry.label:lower() == target then return entry.font end
	end
	local ok, enumVal = pcall(function() return Enum.Font[tostring(fontName)] end)
	if ok and typeof(enumVal) == "EnumItem" then return enumVal end
	return Enum.Font.GothamBold
end

local function parseHexColor(hexStr, fallback)
	local s = tostring(hexStr or ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("^#", "")
	if #s == 3 then
		s = s:sub(1, 1):rep(2) .. s:sub(2, 2):rep(2) .. s:sub(3, 3):rep(2)
	end
	if #s == 6 and s:match("^[0-9a-fA-F]+$") then
		local r = tonumber(s:sub(1, 2), 16)
		local g = tonumber(s:sub(3, 4), 16)
		local b = tonumber(s:sub(5, 6), 16)
		if r and g and b then return Color3.fromRGB(r, g, b) end
	end
	return fallback
end

local function colorToHex(c)
	if typeof(c) ~= "Color3" then return "#F2E8CD" end
	local r = math.clamp(math.floor(c.R * 255 + 0.5), 0, 255)
	local g = math.clamp(math.floor(c.G * 255 + 0.5), 0, 255)
	local b = math.clamp(math.floor(c.B * 255 + 0.5), 0, 255)
	return string.format("#%02X%02X%02X", r, g, b)
end

local Theme = {
	BgTop = Palettes.Gold.BgTop, BgBot = Palettes.Gold.BgBot, Panel2 = Palettes.Gold.Panel2,
	Accent = Palettes.Gold.Accent, AccentLight = Palettes.Gold.AccentLight, AccentDark = Palettes.Gold.AccentDark,
	Text = Palettes.Gold.Text, Muted = Palettes.Gold.Muted, Dark = Palettes.Gold.Dark,
	Danger = Color3.fromRGB(176, 64, 52), AlertBg = Color3.fromRGB(54, 16, 14), WarnBg = Color3.fromRGB(56, 40, 12),
	Ok = Color3.fromRGB(110, 185, 115), Off = Color3.fromRGB(58, 48, 32),
}

local State = {
	SessionStartClock = os.clock(),
	ChestsCompletedSession = 0,
	LootEventsSession = 0,
	ServerHopsSession = 0,
	ThreatsDetectedSession = 0,
	Boss = false,
	ChestAutoTp = false,
	NoFallDamageEnabled = Config.NoFallDamageEnabled,
	AntiAfkEnabled = Config.AntiAfkEnabled,
	SmartCombatStick = Config.SmartCombatStick,
	ChestTpKeyIndex = Config.ChestTpKeyIndex,
	Whitelist = {},
	ThreatLog = {},
	ChestFarmActivity = "Beklemede...",
	ChestList = {},
	VisitedChestCoords = {},
	RouteIndex = 1,
	CurrentVillage = "Mist",
	VillageDetected = false,
	SelectedLockedPartName = Config.SelectedLockedPartName,
	MyData = nil,
	LastLoadedStatVillage = nil,
	ChestScanStats = {Parts = 0, Prompts = 0},
	SavedStreaming = nil,
	MapFullyLoaded = false,
	DiscoveredIngamePlaceIds = {},
	RankBypassEnabled = false,
	PotatoGraphics = false,
	OptimizeMode = false,
	RadarAlertEnabled = Config.RadarAlertEnabled,
	RadarMenuOpen = false,
	StreamerMode = Config.StreamerMode,
	AutoExecute = Config.AutoExecute,
	AutoLoad = Config.AutoLoad,
	Visible = true,
	Scale = 0.90,
	CornerIdx = 2,
	FontIdx = 1,
	ActivePalette = "Gold",
	ToggleKeyIndex = 1,
	LogoVisible = Config.LogoToggleVisible,
	ActiveTab = "scan",
	SelectedPlayer = nil,
	NearestPlayerInfo = nil,
	SpectatingPlayer = nil,
	EspAllEnabled = false,
	ActiveEspTarget = nil,
	CachedPlayers = {},
	DismissedAlertKey = "",
	LastAlertKey = "",
	ScrollCurrentName = nil,
	ScrollList = {},
	NpcCache = {},
	NpcCacheT = 0,
	PlayerCache = {},
	SavedLighting = nil,
	SavedEffects = {},
	SavedParts = {},
	SavedEmitters = {},
	ServerHopInProgress = false,
	KnownItemsSnapshot = {},
	TotalChestDropsLogged = 0,
	Connections = {},
}

local ToggleKeyChoices = {
	{label = "RightControl", key = Enum.KeyCode.RightControl},
	{label = "RightAlt", key = Enum.KeyCode.RightAlt},
	{label = "Insert", key = Enum.KeyCode.Insert},
	{label = "F4", key = Enum.KeyCode.F4},
	{label = "F6", key = Enum.KeyCode.F6},
	{label = "F9", key = Enum.KeyCode.F9},
}

local ChestTpKeyChoices = {
	{label = "Kapalı", key = nil},
	{label = "F1", key = Enum.KeyCode.F1},
	{label = "F2", key = Enum.KeyCode.F2},
	{label = "F3", key = Enum.KeyCode.F3},
	{label = "F5", key = Enum.KeyCode.F5},
	{label = "F7", key = Enum.KeyCode.F7},
	{label = "G", key = Enum.KeyCode.G},
	{label = "H", key = Enum.KeyCode.H},
	{label = "J", key = Enum.KeyCode.J},
}

local Refs = {
	EspAllEntries = {},
}

local function trackConn(conn)
	if conn then
		table.insert(State.Connections, conn)
	end
	return conn
end

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end

local function corner(o, r)
	return new("UICorner", {CornerRadius = UDim.new(0, r)}, o)
end

local function stroke(o, color, th, tr)
	return new("UIStroke", {
		Color = color, Thickness = th or 1, Transparency = tr or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, o)
end

local function makeDraggable(frame, handle)
	local targetHandle = handle or frame
	local dragging, dragStart, startPos = false, nil, nil
	trackConn(targetHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, input.Position, frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end))
	trackConn(UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end))
end

local function formatElapsed(sec)
	local s = math.max(0, math.floor(tonumber(sec) or 0))
	local h = math.floor(s / 3600)
	local m = math.floor((s % 3600) / 60)
	local r = s % 60
	if h > 0 then
		return string.format("%02d:%02d:%02d", h, m, r)
	end
	return string.format("%02d:%02d", m, r)
end

local function pushThreatLog(msg)
	local stamp = os.date("%H:%M:%S")
	table.insert(State.ThreatLog, 1, string.format("[%s] %s", stamp, tostring(msg)))
	while #State.ThreatLog > 12 do
		table.remove(State.ThreatLog)
	end
end

local canScrollFile = (writefile and readfile and isfile and isfolder and makefolder and listfiles) and true or false

local function safeJsonEncode(value)
	local ok, result = pcall(function() return HttpService:JSONEncode(value) end)
	if ok and type(result) == "string" then return true, result end
	return false, tostring(result)
end

local function safeJsonDecode(raw)
	if type(raw) ~= "string" or trim(raw) == "" then
		return false, "Empty JSON payload"
	end
	local ok, result = pcall(function() return HttpService:JSONDecode(raw) end)
	if ok and type(result) == "table" then return true, result end
	return false, ok and "JSON root must be an object/array" or tostring(result)
end

local function safeFileRead(path)
	if not canScrollFile then return false, "Filesystem API unavailable" end
	local ok, result = pcall(function()
		if isfile(path) then return readfile(path) end
		return nil
	end)
	if ok and type(result) == "string" then return true, result end
	return false, ok and "File does not exist" or tostring(result)
end

local function safeFileWrite(path, contents)
	if not canScrollFile then return false, "Filesystem API unavailable" end
	if type(contents) ~= "string" then return false, "Contents must be a string" end
	local ok, err = pcall(function()
		if not isfolder(Config.ScrollFolder) then makefolder(Config.ScrollFolder) end
		writefile(path, contents)
	end)
	return ok, ok and nil or tostring(err)
end

local scrollSettingsPath = Config.ScrollFolder .. "/_ayarlar.json"
local runtimeStatePath = Config.ScrollFolder .. "/_runtime.json"
local menuJsonConfigPath = Config.ScrollFolder .. "/_menu_custom.json"
local whitelistFilePath = Config.ScrollFolder .. "/_whitelist.json"
if canScrollFile then
	pcall(function() if not isfolder(Config.ScrollFolder) then makefolder(Config.ScrollFolder) end end)
end

local function normalizeWhitelistKey(raw)
	local s = trim(raw):lower():gsub("^@", "")
	return s
end

local function isPlayerWhitelisted(infoOrPlr)
	if not infoOrPlr then return false end
	local plr = typeof(infoOrPlr) == "Instance" and infoOrPlr:IsA("Player") and infoOrPlr or infoOrPlr.Player
	local uid = plr and tonumber(plr.UserId) or tonumber(infoOrPlr.UserId)
	local name = plr and tostring(plr.Name) or tostring(infoOrPlr.Name or "")
	local dispName = plr and tostring(plr.DisplayName) or tostring(infoOrPlr.DisplayName or "")

	if uid and State.Whitelist["id:" .. tostring(uid)] then
		return true
	end
	for _, n in ipairs({name, dispName}) do
		local k = normalizeWhitelistKey(n)
		if k ~= "" and State.Whitelist["name:" .. k] then
			return true
		end
	end
	return false
end

local function saveWhitelist()
	if not canScrollFile then return false end
	local encoded, payload = safeJsonEncode(State.Whitelist)
	if not encoded then return false end
	return safeFileWrite(whitelistFilePath, payload)
end

local function loadWhitelist()
	if not canScrollFile then return false end
	local readOk, raw = safeFileRead(whitelistFilePath)
	if not readOk then return false end
	local decOk, tbl = safeJsonDecode(raw)
	if not decOk then return false end
	local clean = {}
	for k, v in pairs(tbl) do
		if type(k) == "string" and type(v) == "table" then clean[k] = v end
	end
	State.Whitelist = clean
	return true
end

local refreshWhitelistUI

local function addOrToggleWhitelistByInfo(info)
	if not info then return false end
	local uid = info.Player and tonumber(info.Player.UserId) or tonumber(info.UserId)
	local name = tostring(info.Name or "")
	local dispName = tostring(info.DisplayName or "")
	local already = isPlayerWhitelisted(info)

	if already then
		if uid then State.Whitelist["id:" .. tostring(uid)] = nil end
		for _, n in ipairs({name, dispName}) do
			local k = normalizeWhitelistKey(n)
			if k ~= "" then State.Whitelist["name:" .. k] = nil end
		end
		saveWhitelist()
		if refreshWhitelistUI then refreshWhitelistUI() end
		return false
	else
		local entry = {
			Label = name ~= "" and (dispName ~= "" and dispName ~= name and (dispName .. " (@" .. name .. ")") or name) or tostring(uid),
			UserId = uid,
			Name = name,
		}
		if uid then
			State.Whitelist["id:" .. tostring(uid)] = entry
		end
		local nk = normalizeWhitelistKey(name)
		if nk ~= "" then
			State.Whitelist["name:" .. nk] = entry
		end
		saveWhitelist()
		if refreshWhitelistUI then refreshWhitelistUI() end
		return true
	end
end

local function addOrToggleWhitelistByRawInput(rawInput)
	local cleaned = trim(rawInput)
	if cleaned == "" then return nil, "Boş değer" end

	local numId = tonumber(cleaned)
	if numId and math.floor(numId) == numId and numId > 0 then
		local idKey = "id:" .. tostring(numId)
		if State.Whitelist[idKey] then
			State.Whitelist[idKey] = nil
			saveWhitelist()
			if refreshWhitelistUI then refreshWhitelistUI() end
			return false, "Whitelist'ten çıkarıldı: ID " .. tostring(numId)
		else
			local matchedName = ""
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr.UserId == numId then matchedName = plr.Name break end
			end
			State.Whitelist[idKey] = {
				Label = matchedName ~= "" and (matchedName .. " (" .. tostring(numId) .. ")") or ("ID: " .. tostring(numId)),
				UserId = numId,
				Name = matchedName,
			}
			saveWhitelist()
			if refreshWhitelistUI then refreshWhitelistUI() end
			return true, "Whitelist'e eklendi: ID " .. tostring(numId)
		end
	end

	local nameKey = normalizeWhitelistKey(cleaned)
	if nameKey == "" then return nil, "Geçersiz isim" end
	local mapKey = "name:" .. nameKey
	if State.Whitelist[mapKey] then
		State.Whitelist[mapKey] = nil
		saveWhitelist()
		if refreshWhitelistUI then refreshWhitelistUI() end
		return false, "Whitelist'ten çıkarıldı: " .. cleaned
	else
		local foundPlr = nil
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr.Name:lower() == nameKey or plr.DisplayName:lower() == nameKey then
				foundPlr = plr
				break
			end
		end
		local entry = {
			Label = foundPlr and (foundPlr.DisplayName ~= foundPlr.Name and (foundPlr.DisplayName .. " (@" .. foundPlr.Name .. ")") or foundPlr.Name) or cleaned,
			UserId = foundPlr and foundPlr.UserId or nil,
			Name = foundPlr and foundPlr.Name or cleaned,
		}
		State.Whitelist[mapKey] = entry
		if foundPlr then
			State.Whitelist["id:" .. tostring(foundPlr.UserId)] = entry
		end
		saveWhitelist()
		if refreshWhitelistUI then refreshWhitelistUI() end
		return true, "Whitelist'e eklendi: " .. entry.Label
	end
end

local function isExactChestModelName(name)
	return trim(name):lower() == trim(Config.ExactChestName):lower()
end

local function inferVillageFromPartName(partName)
	local low = trim(partName):lower()
	if low:find("leaf", 1, true) or low:find("konoha", 1, true) then return "Leaf" end
	if low:find("sand", 1, true) or low:find("suna", 1, true) then return "Sand" end
	if low:find("stone", 1, true) or low:find("iwa", 1, true) then return "Stone" end
	if low:find("cloud", 1, true) or low:find("kumo", 1, true) then return "Cloud" end
	if low:find("rain", 1, true) or low:find("ame", 1, true) then return "Rain" end
	if low:find("mist", 1, true) or low:find("kiri", 1, true) then return "Mist" end
	if low:find("snow", 1, true) or low:find("yuki", 1, true) then return "Snow" end
	if low:find("rogue", 1, true) or low:find("outlaw", 1, true) then return "Rogue" end
	if low:find("sound", 1, true) or low:find("oto", 1, true) then return "Sound" end
	return nil
end

local function getSelectedLockedPartTargetName()
	local chosen = trim(State.SelectedLockedPartName)
	if chosen ~= "" then return chosen end
	local vClean = trim(State.CurrentVillage or "Mist")
	if vClean == "" or vClean == "Köy Yok" then vClean = "Mist" end
	return vClean .. tostring(Config.LockedChestSuffix or "LockedChest")
end

local function setChestFarmStatus(text)
	local msg = tostring(text or "")
	State.ChestFarmActivity = msg
	if Refs.ChestFarmStatusLabel then Refs.ChestFarmStatusLabel.Text = msg end
	if Refs.StatusLabel and State.ChestAutoTp then Refs.StatusLabel.Text = msg end
end

local function syncChestFarmPanelVisibility()
	if Refs.ChestFarmPanel then
		Refs.ChestFarmPanel.Visible = State.ChestAutoTp and true or false
	end
end

local function registerIngamePlaceId(pid)
	local num = tonumber(pid)
	if num and num > 0 and math.floor(num) == num then
		State.DiscoveredIngamePlaceIds[num] = true
		local exists = false
		for _, v in ipairs(Config.IngamePlaceIds) do
			if v == num then exists = true break end
		end
		if not exists then
			table.insert(Config.IngamePlaceIds, num)
		end
	end
end

registerIngamePlaceId(game.PlaceId)

local function isBuffOrBonusText(s)
	local l = tostring(s or ""):lower()
	if l == "" then return false end
	return l:find("gain", 1, true) or l:find("extra ryo", 1, true) or l:find("boost", 1, true)
		or l:find("bonus", 1, true) or l:find("multiplier", 1, true) or l:find("increase", 1, true)
		or l:find("buff", 1, true) or l:find("%", 1, true)
end

local function keywordMatch(s, list)
	local l = tostring(s or ""):lower()
	local compact = l:gsub("%s+", "")
	for _, kw in ipairs(list) do
		if kw ~= "" then
			local kLow = kw:lower()
			local kCompact = kLow:gsub("%s+", "")
			if l:find(kLow, 1, true) or (kCompact ~= "" and compact:find(kCompact, 1, true)) then
				return true
			end
		end
	end
	return false
end

local function buildFastLookup(list)
	local entries = {}
	for _, item in ipairs(list) do
		table.insert(entries, {Name = item, Low = item:lower(), Compact = item:lower():gsub("%s+", "")})
	end
	table.sort(entries, function(a, b) return #a.Name > #b.Name end)
	return entries
end

local Lookups = {
	Clans = buildFastLookup(Config.KnownClans),
	Eyes = buildFastLookup(Config.KnownEyes),
	Titles = buildFastLookup(Config.KnownTitles),
	Villages = buildFastLookup(Config.VillageKeywords),
	Beasts = buildFastLookup(Config.TailedBeastVariants),
	JinModes = buildFastLookup(Config.JinModeVariants),
}

local function matchFast(text, entries)
	local raw = trim(text)
	if raw == "" then return nil end
	local low = raw:lower()
	local compactLow = low:gsub("%s+", "")
	for i = 1, #entries do
		local e = entries[i]
		if low == e.Low or compactLow == e.Compact or low:find(e.Low, 1, true)
			or (e.Compact ~= "" and compactLow:find(e.Compact, 1, true)) then
			return e.Name
		end
	end
	return nil
end

local function normalizeVillageName(raw)
	if isBuffOrBonusText(raw) then return nil end
	local m = matchFast(raw, Lookups.Villages)
	if not m then return nil end
	local l = m:lower()
	if l == "leaf" or l == "konohagakure" or l == "konoha" then return "Leaf"
	elseif l == "snow" or l == "yukigakure" then return "Snow"
	elseif l == "rain" or l == "amegakure" or l == "ame" then return "Rain"
	elseif l == "sand" or l == "sunagakure" or l == "suna" then return "Sand"
	elseif l == "stone" or l == "iwagakure" or l == "iwa" then return "Stone"
	elseif l == "cloud" or l == "kumogakure" or l == "kumo" then return "Cloud"
	elseif l == "mist" or l == "kirigakure" or l == "kiri" then return "Mist"
	elseif l == "rogue" or l == "missing-nin" or l == "missing nin" or l == "outlaw" then return "Rogue"
	elseif l == "sound" or l == "otogakure" or l == "oto" then return "Sound"
	end
	return m
end

local function getRoot(targetPlr)
	local char = (targetPlr or lp).Character
	return char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart or char:FindFirstChildWhichIsA("BasePart"))
end

local function getHumanoid(targetPlr)
	local char = (targetPlr or lp).Character
	return char and char:FindFirstChildOfClass("Humanoid")
end

local function instantResetCharacter()
	local char = lp and lp.Character
	if not char then
		if Refs.StatusLabel then Refs.StatusLabel.Text = "Instant Reset: Karakter bulunamadı" end
		return false
	end

	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then
		if Refs.StatusLabel then Refs.StatusLabel.Text = "Instant Reset: Humanoid bulunamadı" end
		return false
	end

	local ok1, err1 = pcall(function()
		hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
		hum.MaxHealth = math.min(hum.MaxHealth, 100)
		hum.Health = 0
		hum:ChangeState(Enum.HumanoidStateType.Dead)
	end)

	task.delay(0.08, function()
		if char and char.Parent then
			pcall(function()
				char:BreakJoints()
			end)
		end
	end)

	if Refs.StatusLabel then
		Refs.StatusLabel.Text = ok1 and "Instant Reset tetiklendi!" or ("Instant Reset hata: " .. tostring(err1))
	end
	return ok1
end

local function detectVillageFromPlayerGui()
	if not lp then return nil end
	local pGui = lp:FindFirstChildOfClass("PlayerGui")
	if not pGui then return nil end
	local foundVillage = nil
	pcall(function()
		for _, d in ipairs(pGui:GetDescendants()) do
			if d.Name == "HasmordRBX_HUB" or d:IsDescendantOf(pGui:FindFirstChild("HasmordRBX_HUB") or script) then
				continue
			end
			if d:IsA("TextLabel") or d:IsA("TextButton") then
				local txt = trim(d.Text)
				if txt ~= "" and #txt <= 80 and not isBuffOrBonusText(txt) then
					local low = txt:lower()
					if keywordMatch(d.Name, Config.VillageFieldKeywords) or low:find("village", 1, true) or low:find("köy", 1, true) or low:find("koy", 1, true) then
						local vNorm = normalizeVillageName(txt)
						if vNorm then
							foundVillage = vNorm
							return
						end
					end
				end
			elseif d:IsA("ValueBase") then
				local okV, val = pcall(function() return d.Value end)
				if okV and val ~= nil then
					local vNorm = normalizeVillageName(tostring(val)) or normalizeVillageName(d.Name)
					if vNorm and (keywordMatch(d.Name, Config.VillageFieldKeywords) or tostring(val):lower():find("village", 1, true)) then
						foundVillage = vNorm
						return
					end
				end
			end
		end
	end)
	return foundVillage
end

local inspectPlayer

local function getMyVillage(forceFresh)
	local myInfo = inspectPlayer(lp, forceFresh)
	State.MyData = myInfo
	local vFromData = myInfo and normalizeVillageName(myInfo.Village) or nil
	if vFromData then
		State.CurrentVillage = vFromData
		State.VillageDetected = true
		return vFromData, myInfo
	end
	local vFromGui = detectVillageFromPlayerGui()
	if vFromGui then
		State.CurrentVillage = vFromGui
		State.VillageDetected = true
		return vFromGui, myInfo
	end
	if State.VillageDetected and State.CurrentVillage and State.CurrentVillage ~= "" and State.CurrentVillage ~= "Köy Yok" then
		return State.CurrentVillage, myInfo
	end
	return State.CurrentVillage or "Mist", myInfo
end

local function formatVec3(v)
	if typeof(v) ~= "Vector3" then return "0, 0, 0" end
	return string.format("%.0f, %.0f, %.0f", v.X, v.Y, v.Z)
end

local function partOf(model)
	if not model then return nil end
	return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso")
		or model:FindFirstChild("UpperTorso") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
end

local function findByPath(path)
	if type(path) ~= "string" or path == "" then return nil end
	local cur = game
	for seg in path:gmatch("[^%.]+") do
		local nxt = cur:FindFirstChild(seg)
		if not nxt and cur == game then pcall(function() nxt = game:GetService(seg) end) end
		if not nxt then return nil end
		cur = nxt
	end
	return cur
end

local function getWorldAnchor(obj)
	if not obj or not obj.Parent then return nil end
	if obj:IsA("BasePart") then return obj end
	if obj:IsA("Model") then return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true) end
	if obj:IsA("Attachment") and obj.Parent and obj.Parent:IsA("BasePart") then return obj.Parent end
	return nil
end

local function isWithinMaxChestRange(pos)
	if not pos then return false end
	local maxDist = tonumber(Config.MaxChestDistance) or 20000
	local root = getRoot()
	if root then return (pos - root.Position).Magnitude <= maxDist end
	return pos.Magnitude <= maxDist
end

local function hasOtherPlayerNearChest(pos, radius)
	if not pos then return false end
	local safeRadius = tonumber(radius) or Config.ChestSafePlayerRadius or 100
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp and plr.Character then
			local pRoot = partOf(plr.Character)
			if pRoot and (pRoot.Position - pos).Magnitude <= safeRadius then
				return true
			end
		end
	end
	return false
end

local espFolder = nil
local function ensureEspFolder(attachToWorkspace)
	if espFolder and espFolder.Parent then
		if attachToWorkspace and espFolder.Parent ~= workspace then
			pcall(function() espFolder.Parent = workspace end)
		end
		return espFolder
	end
	local existing = workspace:FindFirstChild("WukashiEspFolder")
	if existing then
		espFolder = existing
		return espFolder
	end
	local f = Instance.new("Folder")
	f.Name = "WukashiEspFolder"
	if attachToWorkspace then pcall(function() f.Parent = workspace end) end
	espFolder = f
	return espFolder
end

ensureEspFolder(true)

local function isCoordVisited(pos)
	if not pos then return false end
	for _, vPos in ipairs(State.VisitedChestCoords) do
		if (pos - vPos).Magnitude <= Config.VisitedCoordTolerance then return true end
	end
	return false
end

local function markCoordVisited(pos)
	if not pos then return end
	if not isCoordVisited(pos) then table.insert(State.VisitedChestCoords, pos) end
end

local function getChestQuery()
	if not Refs or not Refs.ChestSearchBox then return "" end
	return trim(Refs.ChestSearchBox.Text):lower()
end

local function chestMatchesQuery(ch, q)
	if not q or q == "" then return true end
	return tostring(ch.Name or ""):lower():find(q, 1, true) ~= nil
end

local function focusStreamingAtPos(pos)
	if not pos or not isWithinMaxChestRange(pos) then return end
	pcall(function() workspace.ReplicationFocus = CFrame.new(pos) end)
	if lp and lp.RequestStreamAroundAsync then
		pcall(function() lp:RequestStreamAroundAsync(pos) end)
	end
end

local function findTargetLockedPart(explicitPartName)
	local targetName = trim(explicitPartName or getSelectedLockedPartTargetName())
	if targetName == "" then targetName = "MistLockedChest" end
	local targetLow = targetName:lower()
	local folderRef = ensureEspFolder(false)

	local function searchOnce()
		local root = getRoot()
		local bestInst, bestAnchor, bestDist = nil, nil, math.huge
		for _, d in ipairs(workspace:GetDescendants()) do
			if not (folderRef and d:IsDescendantOf(folderRef)) and (not lp.Character or not d:IsDescendantOf(lp.Character)) then
				if trim(d.Name):lower() == targetLow then
					local anc = getWorldAnchor(d)
					if anc then
						local dist = root and (anc.Position - root.Position).Magnitude or 0
						if dist < bestDist then
							bestDist = dist
							bestInst = d
							bestAnchor = anc
						end
					end
				end
			end
		end
		return bestInst, bestAnchor, targetName
	end

	local inst, anc, tName = searchOnce()
	if inst and anc then
		return inst, anc, tName
	end

	local inferredVillage = inferVillageFromPartName(targetName) or State.CurrentVillage
	local fallbackCoord = Config.VillageDeliverCoords[inferredVillage] or Config.VillageCoords[inferredVillage]
	if typeof(fallbackCoord) == "Vector3" then
		focusStreamingAtPos(fallbackCoord)
		task.wait(0.15)
		inst, anc, tName = searchOnce()
		if inst and anc then
			return inst, anc, tName
		end
	end

	return nil, nil, tName
end

local function getSelectedDeliveryDestination()
	local targetName = getSelectedLockedPartTargetName()
	local lockedInst, lockedAnchor, resolvedName = findTargetLockedPart(targetName)
	local inferredVillage = inferVillageFromPartName(resolvedName) or State.CurrentVillage or "Mist"
	if lockedInst and lockedAnchor then
		return lockedAnchor.Position, inferredVillage, lockedInst, lockedAnchor, resolvedName
	end
	local fallbackPos = Config.VillageDeliverCoords[inferredVillage] or Config.VillageCoords[inferredVillage] or Config.CarryDeliverPos
	return fallbackPos, inferredVillage, nil, nil, resolvedName
end

local function loadVillageStatsForVillage(vName, forceReload)
	local village = vName or getMyVillage(true)
	if not forceReload and State.LastLoadedStatVillage == village then
		return village, 0, 0
	end

	local profile = Config.VillageStatProfiles[village] or Config.VillageStatProfiles.Mist
	local appliedStats = 0
	local firedRemotes = 0

	local containers = {
		lp,
		lp:FindFirstChild("leaderstats"),
		lp:FindFirstChild("Stats"),
		lp:FindFirstChild("Data"),
		lp:FindFirstChild("PlayerData"),
	}

	for _, c in ipairs(containers) do
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("NumberValue") or d:IsA("IntValue") then
					local lname = d.Name:lower()
					for statKey, statVal in pairs(profile) do
						if lname:find(statKey:lower(), 1, true) then
							pcall(function()
								d.Value = statVal
								appliedStats += 1
							end)
						end
					end
				end
			end
		end
	end

	for _, svc in ipairs({ReplicatedStorage, lp}) do
		if svc then
			for _, d in ipairs(svc:GetDescendants()) do
				if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
					local lname = d.Name:lower()
					if lname:find("stat", 1, true) or lname:find("point", 1, true) or lname:find("alloc", 1, true) then
						pcall(function()
							if d:IsA("RemoteEvent") then
								d:FireServer(village, profile)
								firedRemotes += 1
							elseif d:IsA("RemoteFunction") then
								d:InvokeServer(village, profile)
								firedRemotes += 1
							end
						end)
					end
				end
			end
		end
	end

	State.LastLoadedStatVillage = village
	return village, appliedStats, firedRemotes
end

local function formatNumber(val)
	local num = tonumber(val)
	if num then
		local s = tostring(math.floor(num))
		return s:reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "")
	end
	return tostring(val or "0")
end

local function formatStatValue(val)
	local num = tonumber(val)
	if num then
		if math.abs(num - math.floor(num)) < 0.001 then
			return formatNumber(math.floor(num))
		end
		return string.format("%.1f", num)
	end
	local s = trim(val)
	return s ~= "" and s or "-"
end

local function shouldProtectFallDamage()
	return (State.ChestAutoTp or State.NoFallDamageEnabled) and true or false
end

local function applyChestNoFallDamage()
	if not shouldProtectFallDamage() then return end
	local char = lp and lp.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = getRoot()
	if hum then
		pcall(function()
			hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
			hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
			local st = hum:GetState()
			if st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.FallingDown then
				hum:ChangeState(Enum.HumanoidStateType.Running)
			end
		end)
	end
	if root then
		pcall(function()
			local v = root.AssemblyLinearVelocity
			if v.Y < -5 then
				root.AssemblyLinearVelocity = Vector3.new(v.X, -2, v.Z)
			end
		end)
	end
end

local function restoreNormalFallStates()
	if shouldProtectFallDamage() then return end
	local char = lp and lp.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		pcall(function()
			hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
		end)
	end
end

trackConn(RunService.Heartbeat:Connect(function()
	if shouldProtectFallDamage() then
		applyChestNoFallDamage()
	end
end))

local function loadFullMapBeforeAction(statusCallback)
	if not game:IsLoaded() then
		pcall(function() game.Loaded:Wait() end)
	end
	if not State.SavedStreaming then
		local prev = {}
		pcall(function() prev.StreamingMaxRadius = workspace.StreamingMaxRadius end)
		pcall(function() prev.ReplicationFocus = workspace.ReplicationFocus end)
		pcall(function() prev.ModelStreamingBehavior = workspace.ModelStreamingBehavior end)
		State.SavedStreaming = prev
	end

	if statusCallback then statusCallback("Harita yükleniyor: Streaming ayarları açılıyor...") end
	pcall(function()
		if workspace.StreamingEnabled then
			workspace.StreamingMaxRadius = math.min(100000, Config.MaxChestDistance)
		end
		if Enum.ModelStreamingBehavior and Enum.ModelStreamingBehavior.Legacy then
			workspace.ModelStreamingBehavior = Enum.ModelStreamingBehavior.Legacy
		end
	end)

	for idx, loc in ipairs(Config.ChestRouteCoords) do
		if statusCallback then
			statusCallback(string.format("Harita yükleniyor: %s (%d/%d)", tostring(loc.n), idx, #Config.ChestRouteCoords))
		end
		focusStreamingAtPos(Vector3.new(loc.x, loc.y, loc.z))
		task.wait(0.08)
	end
	for _, vPos in pairs(Config.VillageDeliverCoords) do
		if typeof(vPos) == "Vector3" then
			focusStreamingAtPos(vPos)
			task.wait(0.04)
		end
	end
	focusStreamingAtPos(Config.CarryDeliverPos)

	local models = {}
	pcall(function()
		for _, d in ipairs(workspace:GetDescendants()) do
			if d:IsA("Model") and isExactChestModelName(d.Name) and d.ModelStreamingMode ~= nil then
				local anc = getWorldAnchor(d)
				if not anc or isWithinMaxChestRange(anc.Position) then
					table.insert(models, d)
				end
			end
		end
	end)
	for i, m in ipairs(models) do
		if i % 200 == 0 then task.wait() end
		pcall(function()
			if Enum.ModelStreamingMode and Enum.ModelStreamingMode.Persistent then
				m.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
			end
		end)
	end

	local prevCount, stableTicks = #workspace:GetDescendants(), 0
	for _ = 1, 16 do
		task.wait(0.15)
		local curCount = #workspace:GetDescendants()
		if math.abs(curCount - prevCount) < 25 then
			stableTicks += 1
			if stableTicks >= 2 then break end
		else
			stableTicks = 0
			prevCount = curCount
		end
	end

	State.MapFullyLoaded = true
	if statusCallback then statusCallback("Tüm harita yüklendi! İşlem başlatılıyor...") end
end

local function enableFullMapChestVisibility()
	loadFullMapBeforeAction(nil)
end

local function restoreMapChestVisibility()
	local prev = State.SavedStreaming
	State.SavedStreaming = nil
	if not prev then return end
	pcall(function()
		if prev.StreamingMaxRadius ~= nil then workspace.StreamingMaxRadius = prev.StreamingMaxRadius end
	end)
	pcall(function()
		if prev.ReplicationFocus ~= nil then
			workspace.ReplicationFocus = prev.ReplicationFocus
		elseif workspace.StreamingEnabled then
			workspace.ReplicationFocus = nil
		end
	end)
	pcall(function()
		if prev.ModelStreamingBehavior ~= nil then workspace.ModelStreamingBehavior = prev.ModelStreamingBehavior end
	end)
end

local function scanPotentialPlaceIdsInGame()
	local foundIds = {}
	local function scanValue(v)
		if type(v) == "number" and v >= 1000000 and math.floor(v) == v then
			registerIngamePlaceId(v)
			foundIds[v] = true
		elseif type(v) == "string" then
			for numStr in v:gmatch("%d%d%d%d%d%d+") do
				local n = tonumber(numStr)
				if n and n >= 1000000 then
					registerIngamePlaceId(n)
					foundIds[n] = true
				end
			end
		end
	end

	local scanRoots = {ReplicatedStorage, workspace, StarterGui}
	pcall(function()
		if lp and lp:FindFirstChild("PlayerScripts") then table.insert(scanRoots, lp.PlayerScripts) end
	end)

	for _, svc in ipairs(scanRoots) do
		pcall(function()
			for _, d in ipairs(svc:GetDescendants()) do
				if d:IsA("ValueBase") then
					local okV, val = pcall(function() return d.Value end)
					if okV then scanValue(val) end
				end
				pcall(function()
					for _, aVal in pairs(d:GetAttributes()) do
						scanValue(aVal)
					end
				end)
			end
		end)
	end
	return foundIds
end

local function findClickDetectorIn(inst, anchor)
	if inst and inst.Parent then
		if inst:IsA("ClickDetector") then return inst end
		local cd = inst:FindFirstChildWhichIsA("ClickDetector", true)
		if cd then return cd end
	end
	if anchor and anchor.Parent then
		local cd = anchor:FindFirstChildWhichIsA("ClickDetector", true)
			or (anchor.Parent and anchor.Parent:FindFirstChildWhichIsA("ClickDetector", true))
		if cd then return cd end
	end
	return nil
end

local function findPromptIn(inst, anchor)
	if inst and inst.Parent then
		if inst:IsA("ProximityPrompt") then return inst end
		local pr = inst:FindFirstChildWhichIsA("ProximityPrompt", true)
		if pr then return pr end
	end
	if anchor and anchor.Parent then
		local pr = anchor:FindFirstChildWhichIsA("ProximityPrompt", true)
			or (anchor.Parent and anchor.Parent:FindFirstChildWhichIsA("ProximityPrompt", true))
		if pr then return pr end
	end
	return nil
end

local function aimCameraAtWorldPos(worldPos)
	if not worldPos then return end
	local cam = workspace.CurrentCamera
	if not cam then return end
	pcall(function()
		cam.CameraType = Enum.CameraType.Custom
		local camPos = cam.CFrame.Position
		if (camPos - worldPos).Magnitude < 0.5 then camPos = worldPos + Vector3.new(0, 4, 6) end
		cam.CFrame = CFrame.lookAt(camPos, worldPos)
	end)
end

local function getChestScreenCoords(worldPos)
	local cam = workspace.CurrentCamera
	if not cam then return 500, 300, false end
	local maxW, maxH = math.max(1, cam.ViewportSize.X - 1), math.max(1, cam.ViewportSize.Y - 1)
	local cx, cy = math.floor(cam.ViewportSize.X * 0.5), math.floor(cam.ViewportSize.Y * 0.5)
	if not worldPos then return cx, cy, false end
	local okVp, vpPos, onScreen = pcall(function() return cam:WorldToViewportPoint(worldPos) end)
	if okVp and vpPos then
		cx = math.clamp(math.floor(vpPos.X), 1, maxW)
		cy = math.clamp(math.floor(vpPos.Y), 1, maxH)
		return cx, cy, (onScreen and vpPos.Z > 0)
	end
	return cx, cy, false
end

local function moveMouseToWorldPos(worldPos)
	if not worldPos then return 500, 300 end
	local cx, cy, onScreen = getChestScreenCoords(worldPos)
	if not onScreen then
		aimCameraAtWorldPos(worldPos)
		task.wait(0.02)
		cx, cy = getChestScreenCoords(worldPos)
	end
	if mousemoveabs then pcall(function() mousemoveabs(cx, cy) end) end
	if VirtualInputManager then pcall(function() VirtualInputManager:SendMouseMoveEvent(cx, cy, game) end) end
	return cx, cy
end

local function fireM1Click(worldPos)
	local acted = false
	local cx, cy = moveMouseToWorldPos(worldPos)
	task.wait(0.02)
	if mouse1press and mouse1release then
		local okPress = pcall(function() mouse1press() task.wait(0.04) mouse1release() end)
		if okPress then acted = true end
	elseif mouse1click then
		if pcall(function() mouse1click() end) then acted = true end
	end
	if VirtualInputManager then
		local okDown = pcall(function() VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1) end)
		task.wait(0.04)
		local okUp = pcall(function() VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1) end)
		if okDown or okUp then acted = true end
	end
	local char = lp and lp.Character
	if char then
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("Tool") and pcall(function() child:Activate() end) then acted = true end
		end
	end
	return acted
end

local function triggerChestM1AndInteract(inst, anchor)
	local acted = false
	local worldPos = (anchor and anchor.Parent and anchor.Position)
		or (inst and inst.Parent and getWorldAnchor(inst) and getWorldAnchor(inst).Position)
	if worldPos then moveMouseToWorldPos(worldPos) end
	local cd = findClickDetectorIn(inst, anchor)
	if cd and cd.Parent and fireclickdetector and pcall(function() fireclickdetector(cd, 0) end) then acted = true end
	if fireM1Click(worldPos) then acted = true end
	local prompt = findPromptIn(inst, anchor)
	if prompt and prompt.Parent and prompt.Enabled ~= false and fireproximityprompt and pcall(function() fireproximityprompt(prompt) end) then acted = true end
	return acted
end

local function hasPickedUpChest(chestInst, startPos, startToolCount)
	local char = lp and lp.Character
	local bp = lp and lp:FindFirstChildOfClass("Backpack")
	if chestInst then
		if not chestInst.Parent then return true end
		if char and chestInst:IsDescendantOf(char) then return true end
		if startPos then
			local curAnchor = getWorldAnchor(chestInst)
			if not curAnchor or (curAnchor.Position - startPos).Magnitude > 6 then return true end
		end
	end
	if char then
		for _, d in ipairs(char:GetDescendants()) do
			if d ~= chestInst and (isExactChestModelName(d.Name) or d.Name:lower():find("chest", 1, true)) then
				return true
			end
		end
		local curTools = 0
		for _, c in ipairs(char:GetChildren()) do if c:IsA("Tool") then curTools += 1 end end
		if bp then
			for _, c in ipairs(bp:GetChildren()) do if c:IsA("Tool") then curTools += 1 end end
		end
		if curTools > (startToolCount or 0) then return true end
	end
	return false
end

local function countCarriedTools()
	local total = 0
	local char = lp and lp.Character
	local bp = lp and lp:FindFirstChildOfClass("Backpack")
	if char then for _, c in ipairs(char:GetChildren()) do if c:IsA("Tool") then total += 1 end end end
	if bp then for _, c in ipairs(bp:GetChildren()) do if c:IsA("Tool") then total += 1 end end end
	return total
end

local function deliverCarriedChestToSelectedPart()
	local baseDeliverPos, resolvedVillage, lockedInst, lockedAnchor, targetPartName = getSelectedDeliveryDestination()
	local livePos = (lockedAnchor and lockedAnchor.Parent) and lockedAnchor.Position or baseDeliverPos
	local targetPos = livePos + Config.CarryDeliverOffset

	if not isWithinMaxChestRange(targetPos) then
		setChestFarmStatus("20000m sınırı aşıldı, teslim atlandı")
		return false, resolvedVillage, livePos, targetPartName
	end

	applyChestNoFallDamage()
	focusStreamingAtPos(livePos)
	local root = getRoot()
	if root then
		root.AssemblyLinearVelocity = Vector3.zero
		root.CFrame = CFrame.new(targetPos)
	end
	if lp and lp.RequestStreamAroundAsync then
		pcall(function() lp:RequestStreamAroundAsync(livePos) end)
	end

	setChestFarmStatus(string.format("[%s] (%s) partına ışınlanıldı...", tostring(targetPartName), formatVec3(livePos)))
	task.wait(Config.DeliverSettleDelay)

	local recheckInst, recheckAnchor = findTargetLockedPart(targetPartName)
	local activeInst = (recheckInst and recheckInst.Parent) and recheckInst or lockedInst
	local activeAnchor = (recheckAnchor and recheckAnchor.Parent) and recheckAnchor or lockedAnchor
	local finalPos = (activeAnchor and activeAnchor.Parent) and activeAnchor.Position or livePos

	root = getRoot()
	if root and activeAnchor and activeAnchor.Parent then
		root.AssemblyLinearVelocity = Vector3.zero
		root.CFrame = CFrame.new(activeAnchor.Position + Config.CarryDeliverOffset)
	end

	if activeInst and activeInst.Parent then
		triggerChestM1AndInteract(activeInst, activeAnchor)
	else
		fireM1Click(finalPos)
	end

	if Config.ChestClickCooldown > 0 then task.wait(Config.ChestClickCooldown) end
	return true, resolvedVillage, finalPos, targetPartName
end

local function getCurrentItemMap()
	local map = {}
	local function addName(n)
		local s = trim(n)
		if s ~= "" then map[s] = (map[s] or 0) + 1 end
	end
	local bp = lp and lp:FindFirstChildOfClass("Backpack")
	if bp then
		for _, c in ipairs(bp:GetChildren()) do
			if c:IsA("Tool") and not isExactChestModelName(c.Name) then addName(c.Name) end
		end
	end
	local char = lp and lp.Character
	if char then
		for _, c in ipairs(char:GetChildren()) do
			if c:IsA("Tool") and not isExactChestModelName(c.Name) then addName(c.Name) end
		end
	end
	for _, containerName in ipairs({"Inventory", "Items", "BackpackData", "Loot", "Drops", "leaderstats", "Stats", "Data"}) do
		local f = lp and lp:FindFirstChild(containerName)
		if f then
			for _, d in ipairs(f:GetDescendants()) do
				if d:IsA("ValueBase") then
					local okV, val = pcall(function() return d.Value end)
					if okV then
						if type(val) == "number" and val > 0 then
							map[containerName .. "." .. d.Name] = val
						elseif type(val) == "string" and trim(val) ~= "" and val:lower() ~= "none" and val:lower() ~= "nil" and val ~= "0" then
							addName(d.Name .. ": " .. trim(val))
						end
					end
				end
			end
		end
	end
	return map
end

local function collectChestModelHints(chestInst)
	local hints = {}
	if not chestInst or not chestInst.Parent then return hints end
	pcall(function()
		for k, v in pairs(chestInst:GetAttributes()) do
			local ks, vs = trim(k), trim(v)
			if vs ~= "" and vs:lower() ~= "none" and vs:lower() ~= "nil" then
				table.insert(hints, ks .. "=" .. vs)
			end
		end
		for _, d in ipairs(chestInst:GetDescendants()) do
			if d:IsA("ValueBase") then
				local okV, val = pcall(function() return d.Value end)
				if okV and val ~= nil and trim(val) ~= "" and tostring(val):lower() ~= "none" then
					table.insert(hints, d.Name .. "=" .. tostring(val))
				end
			elseif d:IsA("Tool") then
				table.insert(hints, "Tool:" .. d.Name)
			end
		end
	end)
	return hints
end

local function snapshotCurrentItems()
	State.KnownItemsSnapshot = getCurrentItemMap()
end

local function detectNewItemsSinceSnapshot(chestInst)
	local nowMap = getCurrentItemMap()
	local gained = {}
	for name, cnt in pairs(nowMap) do
		local prevCnt = State.KnownItemsSnapshot[name] or 0
		if cnt > prevCnt then
			local diff = cnt - prevCnt
			if name:find(".", 1, true) and tonumber(diff) then
				table.insert(gained, string.format("%s (+%s)", name, formatNumber(diff)))
			else
				table.insert(gained, diff > 1 and (name .. " x" .. tostring(diff)) or name)
			end
		end
	end
	if #gained == 0 and chestInst then
		local hints = collectChestModelHints(chestInst)
		for _, h in ipairs(hints) do
			table.insert(gained, "[ChestInfo] " .. h)
		end
	end
	if #gained > 0 then
		State.LootEventsSession += #gained
	end
	State.KnownItemsSnapshot = nowMap
	return gained
end

local function sendDiscordWebhookPayload(payloadTable)
	local url = trim(Config.DiscordWebhookUrl)
	if url == "" then return false end
	local jsonBody = HttpService:JSONEncode(payloadTable)
	local req = (syn and syn.request) or (http and http.request) or http_request or request
	if req then
		local ok, res = pcall(function()
			return req({Url = url, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = jsonBody})
		end)
		if ok and res and (not res.StatusCode or (res.StatusCode >= 200 and res.StatusCode < 300)) then return true end
	end
	return pcall(function() HttpService:PostAsync(url, jsonBody, Enum.HttpContentType.ApplicationJson, false) end) and true or false
end

local function logChestDropToDiscord(chestName, zoneName, droppedList, wasPickedUp, deliverVillage, deliverPos, targetPartLabel)
	if trim(Config.DiscordWebhookUrl) == "" then return end
	State.TotalChestDropsLogged += 1
	local dropNum = State.TotalChestDropsLogged
	local vLabel = tostring(deliverVillage or getMyVillage(false))
	local posLabel = formatVec3(deliverPos or select(1, getSelectedDeliveryDestination()))
	local targetLabel = tostring(targetPartLabel or getSelectedLockedPartTargetName())
	local lootText = (#droppedList > 0)
		and table.concat(droppedList, "\n• ")
		or (wasPickedUp and string.format("Sandık alındı ve %s (%s) partına teslim edildi", targetLabel, posLabel)
			or string.format("%s (%s) teslimi tamamlandı", targetLabel, posLabel))

	task.spawn(function()
		setChestFarmStatus("Discord webhook gönderiliyor...")
		sendDiscordWebhookPayload({
			username = "Wukashi Hub • Chest Loot Logger",
			embeds = {{
				title = string.format("Chest #%d Çıktısı • %s", dropNum, tostring(chestName or Config.ExactChestName)),
				description = "**Çıkan / Tespit Edilen:**\n• " .. lootText,
				color = 13938487,
				fields = {
					{name = "Oyuncu", value = string.format("%s (@%s)", tostring(lp.DisplayName), tostring(lp.Name)), inline = true},
					{name = "Bölge / Köy", value = string.format("%s (%s)", tostring(zoneName or "Bilinmiyor"), vLabel), inline = true},
					{name = "Hedef Part", value = string.format("%s (%s)", targetLabel, posLabel), inline = true},
				},
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			}},
		})
	end)
end

local function scanWorldChests()
	local found, seenAnchors = {}, {}
	local root = getRoot()
	local totalModels, totalPrompts = 0, 0
	local folderRef = ensureEspFolder(false)

	for _, d in ipairs(workspace:GetDescendants()) do
		if not (folderRef and d:IsDescendantOf(folderRef)) and (not lp.Character or not d:IsDescendantOf(lp.Character)) then
			if d:IsA("Model") and isExactChestModelName(d.Name) then
				local anchor = getWorldAnchor(d)
				if anchor and not seenAnchors[anchor] and isWithinMaxChestRange(anchor.Position) then
					seenAnchors[anchor] = true
					if hasOtherPlayerNearChest(anchor.Position, Config.ChestSafePlayerRadius) then
						markCoordVisited(anchor.Position)
					elseif not isCoordVisited(anchor.Position) then
						totalModels += 1
						local prompt = findPromptIn(d, anchor)
						if prompt then totalPrompts += 1 end
						local clickDet = findClickDetectorIn(d, anchor)
						local dist = root and (anchor.Position - root.Position).Magnitude or nil
						table.insert(found, {
							Instance = d, Anchor = anchor, Prompt = prompt, ClickDetector = clickDet,
							Name = d.Name, Pos = anchor.Position, Distance = dist,
						})
					end
				end
			end
		end
	end

	State.ChestScanStats = {Parts = totalModels, Prompts = totalPrompts}
	table.sort(found, function(a, b)
		if a.Distance and b.Distance then return a.Distance < b.Distance end
		return a.Name:lower() < b.Name:lower()
	end)
	State.ChestList = found
	return found
end

local function waitAtLocation(seconds, labelPrefix)
	local total = tonumber(seconds) or 0
	if total <= 0 then return true end
	local elapsed = 0
	while elapsed < total do
		if not State.ChestAutoTp then return false end
		applyChestNoFallDamage()
		local rem = math.max(0, math.ceil(total - elapsed))
		setChestFarmStatus(string.format("%s (%ds)", labelPrefix, rem))
		local step = math.min(0.25, total - elapsed)
		task.wait(step)
		elapsed += step
	end
	return State.ChestAutoTp
end

local function executeChestToSpotFlow(chestItem, zoneLabel)
	if not chestItem or not chestItem.Instance or not chestItem.Instance.Parent
		or not isExactChestModelName(chestItem.Instance.Name)
		or not chestItem.Anchor or not chestItem.Anchor.Parent then
		if chestItem and chestItem.Anchor then markCoordVisited(chestItem.Anchor.Position) end
		return false
	end

	local anchorPos = chestItem.Anchor.Position
	if not isWithinMaxChestRange(anchorPos) then markCoordVisited(anchorPos) return false end
	if hasOtherPlayerNearChest(anchorPos, Config.ChestSafePlayerRadius) then
		markCoordVisited(anchorPos)
		setChestFarmStatus("100m yakında oyuncu var, chestModel atlandı")
		return false
	end

	markCoordVisited(anchorPos)
	applyChestNoFallDamage()
	focusStreamingAtPos(anchorPos)
	local root = getRoot()
	if not root then return false end

	snapshotCurrentItems()
	local startTools = countCarriedTools()
	local targetPartName = getSelectedLockedPartTargetName()

	setChestFarmStatus("chestModel'e ışınlanıyor...")
	root.AssemblyLinearVelocity = Vector3.zero
	root.CFrame = CFrame.new(anchorPos + Config.ChestTeleportOffset)
	local livePos = (chestItem.Anchor and chestItem.Anchor.Parent) and chestItem.Anchor.Position or anchorPos
	moveMouseToWorldPos(livePos)
	task.wait(0.05)

	if hasOtherPlayerNearChest(livePos, Config.ChestSafePlayerRadius) then
		setChestFarmStatus("100m yakında oyuncu belirdi, sandık bırakıldı")
		return false
	end

	setChestFarmStatus("Mouse chest partında, M1 basılıyor...")
	livePos = (chestItem.Anchor and chestItem.Anchor.Parent) and chestItem.Anchor.Position or livePos
	triggerChestM1AndInteract(chestItem.Instance, chestItem.Anchor)

	local pickedUp = false
	local carryDeadline = os.clock() + Config.CarryWaitTimeout
	while os.clock() < carryDeadline do
		applyChestNoFallDamage()
		if hasPickedUpChest(chestItem.Instance, anchorPos, startTools) then pickedUp = true break end
		task.wait(0.1)
	end

	if not pickedUp then
		setChestFarmStatus("Sandık alınmadı, tekrar M1...")
		livePos = (chestItem.Anchor and chestItem.Anchor.Parent) and chestItem.Anchor.Position or livePos
		triggerChestM1AndInteract(chestItem.Instance, chestItem.Anchor)
		local retryDeadline = os.clock() + 0.8
		while os.clock() < retryDeadline do
			applyChestNoFallDamage()
			if hasPickedUpChest(chestItem.Instance, anchorPos, startTools) then pickedUp = true break end
			task.wait(0.1)
		end
	end

	targetPartName = getSelectedLockedPartTargetName()
	setChestFarmStatus(string.format("%s -> %s partına ışınlanıyor...", pickedUp and "Sandık alındı" or "Teslim", targetPartName))
	local _, usedVillage, usedDeliverPos, usedTargetLabel = deliverCarriedChestToSelectedPart()

	State.ChestsCompletedSession += 1
	if Config.ChestClickCooldown > 0 then task.wait(Config.ChestClickCooldown) end
	task.wait(0.25)
	local gained = detectNewItemsSinceSnapshot(chestItem.Instance)
	logChestDropToDiscord(chestItem.Name or Config.ExactChestName, zoneLabel or "Bölge", gained, pickedUp, usedVillage, usedDeliverPos, usedTargetLabel)
	setChestFarmStatus("Tamamlandı, sonraki chestModel aranıyor...")
	return true
end

local function buildMenuCustomTable()
	return {
		MenuFontName = Config.MenuFontName,
		CustomTextHex = Config.CustomTextHex,
		CustomAccentHex = Config.CustomAccentHex,
		CustomBgHex = Config.CustomBgHex,
		CustomPanelHex = Config.CustomPanelHex,
		LogoImageId = Config.LogoImageId,
		LogoToggleVisible = State.LogoVisible,
		Scale = State.Scale,
		CornerIdx = State.CornerIdx,
		ActivePalette = State.ActivePalette,
		ToggleKeyIndex = State.ToggleKeyIndex,
		ChestTpKeyIndex = State.ChestTpKeyIndex,
		NoFallDamageEnabled = State.NoFallDamageEnabled,
		AntiAfkEnabled = State.AntiAfkEnabled,
		SmartCombatStick = State.SmartCombatStick,
		Visible = State.Visible,
		MenuSize = {Width = Config.Width, Height = Config.Height},
	}
end

local function saveMenuCustomJson(customJsonText)
	if not canScrollFile then return false end
	local payload = customJsonText
	if not payload or trim(payload) == "" then
		local encOk, encoded = safeJsonEncode(buildMenuCustomTable())
		if not encOk then return false end
		payload = encoded
	else
		local decOk = safeJsonDecode(payload)
		if not decOk then return false end
	end
	return safeFileWrite(menuJsonConfigPath, payload)
end

local function saveRuntimePrefs()
	if not canScrollFile then return false end
	local encoded, payload = safeJsonEncode({
		AutoExecute = State.AutoExecute,
		AutoLoad = State.AutoLoad,
		ChestAutoTp = State.ChestAutoTp,
		NoFallDamageEnabled = State.NoFallDamageEnabled,
		AntiAfkEnabled = State.AntiAfkEnabled,
		SmartCombatStick = State.SmartCombatStick,
		ChestTpKeyIndex = State.ChestTpKeyIndex,
		DiscordWebhookUrl = Config.DiscordWebhookUrl,
		IngamePlaceIds = Config.IngamePlaceIds,
		CurrentVillage = State.CurrentVillage,
		SelectedLockedPartName = State.SelectedLockedPartName,
	})
	if not encoded then return false end
	return safeFileWrite(runtimeStatePath, payload)
end

local function loadRuntimePrefs()
	if not canScrollFile then return false end
	local readOk, raw = safeFileRead(runtimeStatePath)
	if not readOk then return false end
	local ok, data = safeJsonDecode(raw)
	if ok and type(data) == "table" then
		if type(data.AutoExecute) == "boolean" then State.AutoExecute = data.AutoExecute Config.AutoExecute = data.AutoExecute end
		if type(data.AutoLoad) == "boolean" then State.AutoLoad = data.AutoLoad Config.AutoLoad = data.AutoLoad end
		if type(data.NoFallDamageEnabled) == "boolean" then State.NoFallDamageEnabled = data.NoFallDamageEnabled Config.NoFallDamageEnabled = data.NoFallDamageEnabled end
		if type(data.AntiAfkEnabled) == "boolean" then State.AntiAfkEnabled = data.AntiAfkEnabled Config.AntiAfkEnabled = data.AntiAfkEnabled end
		if type(data.SmartCombatStick) == "boolean" then State.SmartCombatStick = data.SmartCombatStick Config.SmartCombatStick = data.SmartCombatStick end
		if type(data.ChestTpKeyIndex) == "number" then
			State.ChestTpKeyIndex = math.clamp(math.floor(data.ChestTpKeyIndex), 0, #ChestTpKeyChoices - 1)
			Config.ChestTpKeyIndex = State.ChestTpKeyIndex
		end
		if type(data.DiscordWebhookUrl) == "string" then Config.DiscordWebhookUrl = data.DiscordWebhookUrl end
		if type(data.SelectedLockedPartName) == "string" and trim(data.SelectedLockedPartName) ~= "" then
			State.SelectedLockedPartName = trim(data.SelectedLockedPartName)
			Config.SelectedLockedPartName = State.SelectedLockedPartName
		end
		if type(data.CurrentVillage) == "string" then
			local savedV = normalizeVillageName(data.CurrentVillage)
			if savedV then State.CurrentVillage = savedV end
		end
		if type(data.IngamePlaceIds) == "table" then
			for _, pid in ipairs(data.IngamePlaceIds) do registerIngamePlaceId(pid) end
		end
		if State.AutoLoad and type(data.ChestAutoTp) == "boolean" and Config.AutoResumeChestOnJoin then
			State.ChestAutoTp = data.ChestAutoTp
		end
	end
	return ok
end

local function syncQueueOnTeleport()
	local qFunc = (queue_on_teleport or (syn and syn.queue_on_teleport) or queueonteleport)
	if not qFunc or not State.AutoExecute then return end
	local src = (getgenv and getgenv().WukashiHubSource) or nil
	if type(src) == "string" and src ~= "" then
		pcall(function() qFunc(src) end)
	end
end

local function cleanScrollName(n)
	return tostring(n or ""):gsub("[^%w_%- ]", ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function scrollCfgPath(name)
	return Config.ScrollFolder .. "/" .. name .. ".json"
end

local function listScrollConfigs()
	local out = {}
	if not canScrollFile then return out end
	pcall(function()
		for _, p in ipairs(listfiles(Config.ScrollFolder)) do
			local n = tostring(p):match("([^/\\]+)%.json$")
			if n and n:sub(1, 1) ~= "_" then table.insert(out, n) end
		end
	end)
	table.sort(out)
	return out
end

local function uniqueScrollConfigName(base)
	local used = {}
	for _, n in ipairs(listScrollConfigs()) do used[n:lower()] = true end
	local name, i = base, 1
	while used[name:lower()] do i += 1 name = base .. " " .. i end
	return name
end

local function scrollConfigExists(name)
	local ok, res = pcall(function() return isfile(scrollCfgPath(name)) end)
	return ok and res or false
end

local function saveLastScrollConfig(name)
	if not canScrollFile then return end
	pcall(function() writefile(scrollSettingsPath, HttpService:JSONEncode({last = name})) end)
end

local function getLastScrollConfig()
	if not canScrollFile then return nil end
	local ok, data = pcall(function()
		if isfile(scrollSettingsPath) then return HttpService:JSONDecode(readfile(scrollSettingsPath)) end
	end)
	return (ok and type(data) == "table" and type(data.last) == "string") and data.last or nil
end

local function serializeScrolls()
	local data = {}
	for _, v in ipairs(State.ScrollList) do
		table.insert(data, {n = v.Name, x = v.Pos.X, y = v.Pos.Y, z = v.Pos.Z})
	end
	return HttpService:JSONEncode(data)
end

local function parseScrollShare(text)
	local ok, data = pcall(function() return HttpService:JSONDecode(text) end)
	if not ok or type(data) ~= "table" then return nil end
	local out = {}
	for _, v in ipairs(data) do
		if type(v) == "table" and type(v.n) == "string"
			and type(v.x) == "number" and type(v.y) == "number" and type(v.z) == "number" then
			table.insert(out, {Name = v.n, Pos = Vector3.new(v.x, v.y, v.z)})
		end
	end
	return #out > 0 and out or nil
end

local function saveCurrentScrollConfig()
	if canScrollFile and State.ScrollCurrentName then
		pcall(function() writefile(scrollCfgPath(State.ScrollCurrentName), serializeScrolls()) end)
	end
end

local function loadScrollConfig(name)
	State.ScrollList = {}
	local ok, text = pcall(function()
		local p = scrollCfgPath(name)
		if isfile(p) then return readfile(p) end
	end)
	if ok and type(text) == "string" then
		local items = parseScrollShare(text)
		if items then State.ScrollList = items end
	end
	State.ScrollCurrentName = name
	saveLastScrollConfig(name)
end

local function createScrollConfig(name)
	return canScrollFile and (pcall(function() writefile(scrollCfgPath(name), "[]") end)) or false
end

local function teleportToScrollPos(pos)
	local root = getRoot()
	if root then root.CFrame = CFrame.new(pos + Config.ScrollTeleportOffset) end
end

local lastHopFailClock = 0
trackConn(TeleportService.TeleportInitFailed:Connect(function(_, result, errorMessage)
	lastHopFailClock = os.clock()
	if Refs.StatusLabel then
		Refs.StatusLabel.Text = "Hop denemesi başarısız: " .. tostring(result and result.Name or errorMessage or "Hata")
	end
end))

local function tryTeleportToInstance(placeId, instanceId)
	local beforeFail = lastHopFailClock
	local ok = pcall(function()
		TeleportService:TeleportToPlaceInstance(placeId, instanceId, lp)
	end)
	if not ok then return false end

	local deadline = os.clock() + 3.0
	while os.clock() < deadline do
		if lastHopFailClock > beforeFail then return false end
		task.wait(0.25)
	end
	return true
end

local function rejoinCurrentServer(statusLbl)
	if State.ServerHopInProgress then return end
	State.ServerHopInProgress = true
	State.ServerHopsSession += 1
	if statusLbl then statusLbl.Text = "Rejoin yapılıyor..." end
	syncQueueOnTeleport()
	local placeId, jobId = game.PlaceId, game.JobId
	if jobId and jobId ~= "" then
		tryTeleportToInstance(placeId, jobId)
	end
	pcall(function() TeleportService:Teleport(placeId, lp) end)
	task.delay(4, function() State.ServerHopInProgress = false end)
end

local function hopToRandomServer(statusLbl)
	if State.ServerHopInProgress then return end
	State.ServerHopInProgress = true
	State.ServerHopsSession += 1
	if statusLbl then statusLbl.Text = "INGAME server hop aranıyor..." end
	setChestFarmStatus("INGAME sunucuları taranıyor...")
	scanPotentialPlaceIdsInGame()
	saveRuntimePrefs()
	syncQueueOnTeleport()

	local ingameTargets = {}
	local seenPlace = {}
	local function addIngame(pid)
		local n = tonumber(pid)
		if n and n > 0 and not seenPlace[n] then
			seenPlace[n] = true
			table.insert(ingameTargets, n)
		end
	end

	for _, pid in ipairs(Config.IngamePlaceIds) do
		if tonumber(pid) ~= Config.LobbyPlaceId then
			addIngame(pid)
		end
	end
	for pid in pairs(State.DiscoveredIngamePlaceIds) do
		if tonumber(pid) ~= Config.LobbyPlaceId then
			addIngame(pid)
		end
	end
	addIngame(game.PlaceId)
	for _, pid in ipairs(Config.IngamePlaceIds) do
		addIngame(pid)
	end

	local req = (syn and syn.request) or (http and http.request) or http_request or request
	if req then
		for _, targetPlaceId in ipairs(ingameTargets) do
			local pool = {}
			for _, sortOrder in ipairs({"Asc", "Desc"}) do
				local cursor = ""
				for _ = 1, 2 do
					local url = string.format(
						"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100%s",
						targetPlaceId,
						sortOrder,
						cursor ~= "" and ("&cursor=" .. HttpService:UrlEncode(cursor)) or ""
					)
					local ok, res = pcall(function() return req({Url = url, Method = "GET"}) end)
					if not (ok and res and res.Body) then break end
					local decOk, data = pcall(function() return HttpService:JSONDecode(res.Body) end)
					if not (decOk and type(data) == "table" and type(data.data) == "table") then break end
					for _, srv in ipairs(data.data) do
						local sid = srv and tostring(srv.id or "")
						local playing = tonumber(srv.playing) or 999
						local maxPlayers = tonumber(srv.maxPlayers) or 0
						if sid ~= "" and (targetPlaceId ~= game.PlaceId or sid ~= game.JobId) and maxPlayers > 0 and playing < maxPlayers then
							table.insert(pool, sid)
						end
					end
					if type(data.nextPageCursor) == "string" and data.nextPageCursor ~= "" then
						cursor = data.nextPageCursor
					else
						break
					end
				end
				if #pool >= 4 then break end
			end

			for i = #pool, 2, -1 do
				local j = math.random(1, i)
				pool[i], pool[j] = pool[j], pool[i]
			end
			for i = 1, math.min(#pool, 6) do
				if statusLbl then
					statusLbl.Text = string.format("INGAME Hop (%d)...", targetPlaceId)
				end
				if tryTeleportToInstance(targetPlaceId, pool[i]) then
					task.delay(4, function() State.ServerHopInProgress = false end)
					return
				end
			end
		end
	end

	for _, targetPlaceId in ipairs(ingameTargets) do
		if pcall(function() TeleportService:Teleport(targetPlaceId, lp) end) then
			task.delay(4, function() State.ServerHopInProgress = false end)
			return
		end
	end

	task.delay(4, function() State.ServerHopInProgress = false end)
end

local function setPotatoGraphics(enable)
	if enable and not State.PotatoGraphics then
		State.PotatoGraphics = true
		State.SavedEffects, State.SavedParts, State.SavedEmitters = {}, {}, {}
		State.SavedLighting = {
			GlobalShadows = Lighting.GlobalShadows, Brightness = Lighting.Brightness,
			EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
			EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
		}
		pcall(function()
			Lighting.GlobalShadows = false
			Lighting.EnvironmentSpecularScale = 0
			Lighting.EnvironmentDiffuseScale = 0
		end)
		for _, d in ipairs(Lighting:GetDescendants()) do
			if d:IsA("PostEffect") then
				State.SavedEffects[d] = d.Enabled
				pcall(function() d.Enabled = false end)
			end
		end
		local count = 0
		for _, d in ipairs(workspace:GetDescendants()) do
			count += 1
			if count % 350 == 0 then task.wait() end
			if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or d:IsA("Fire") or d:IsA("Smoke") or d:IsA("Sparkles") then
				if d.Enabled ~= nil then
					State.SavedEmitters[d] = d.Enabled
					pcall(function() d.Enabled = false end)
				end
			elseif d:IsA("BasePart") and not d:IsDescendantOf(lp.Character or workspace) then
				if d.Material ~= Enum.Material.SmoothPlastic then
					State.SavedParts[d] = {Material = d.Material, CastShadow = d.CastShadow}
					pcall(function() d.Material = Enum.Material.SmoothPlastic d.CastShadow = false end)
				end
			end
		end
	elseif not enable and State.PotatoGraphics then
		State.PotatoGraphics = false
		if State.SavedLighting then
			pcall(function()
				Lighting.GlobalShadows = State.SavedLighting.GlobalShadows
				Lighting.Brightness = State.SavedLighting.Brightness
				Lighting.EnvironmentSpecularScale = State.SavedLighting.EnvironmentSpecularScale
				Lighting.EnvironmentDiffuseScale = State.SavedLighting.EnvironmentDiffuseScale
			end)
		end
		for eff, prev in pairs(State.SavedEffects) do if eff and eff.Parent then pcall(function() eff.Enabled = prev end) end end
		for em, prev in pairs(State.SavedEmitters) do if em and em.Parent then pcall(function() em.Enabled = prev end) end end
		for part, prev in pairs(State.SavedParts) do
			if part and part.Parent then
				pcall(function() part.Material = prev.Material part.CastShadow = prev.CastShadow end)
			end
		end
		State.SavedEffects, State.SavedEmitters, State.SavedParts = {}, {}, {}
	end
end

local function setOptimizeMode(enable)
	State.OptimizeMode = enable
	if enable then
		Config.AlertCheckInterval = 5.5
		Config.AutoRefreshInterval = 5.5
		if Config.Interval < 0.45 then Config.Interval = 0.45 end
	else
		Config.AlertCheckInterval = 3.5
		Config.AutoRefreshInterval = 3.5
		Config.Interval = 0.35
	end
end

local function buildArgs(args, target)
	local out = {}
	for i, a in ipairs(args) do
		if a == "{TARGET}" then out[i] = target.Model
		elseif a == "{HUMANOID}" then out[i] = target.Hum
		elseif a == "{PART}" then out[i] = partOf(target.Model)
		else out[i] = a end
	end
	return out, #args
end

local function collectTargetsFrom(root, out, seen)
	if not root then return end
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("Humanoid") then
			local m = d.Parent
			if m and m:IsA("Model") and m ~= lp.Character and not Players:GetPlayerFromCharacter(m) and not seen[m] then
				seen[m] = true
				table.insert(out, {Model = m, Hum = d})
			end
		end
	end
end

local function getTargets()
	local out, seen = {}, {}
	if #Config.NpcFolders == 0 then
		collectTargetsFrom(workspace, out, seen)
	else
		for _, n in ipairs(Config.NpcFolders) do
			local f = workspace:FindFirstChild(n, true)
			if f then collectTargetsFrom(f, out, seen) end
		end
	end
	return out
end

local function targets()
	if not State.Boss then return State.NpcCache end
	local cacheLife = State.OptimizeMode and 3.5 or 2.0
	if os.clock() - State.NpcCacheT > cacheLife then
		State.NpcCache = getTargets()
		State.NpcCacheT = os.clock()
	end
	return State.NpcCache
end

local function isAliveHum(t)
	return t and t.Hum and t.Hum.Parent ~= nil and t.Hum.Health > 0
end

local function isBossMatch(text)
	local low = tostring(text or ""):lower()
	for _, list in ipairs({Config.BossNames, Config.BossKeywords}) do
		for _, kw in ipairs(list) do
			if low:find(kw:lower(), 1, true) then return true end
		end
	end
	return false
end

local function isAutoBoss(t)
	if not t or not t.Model then return false end
	if isBossMatch(t.Model.Name) then return true end
	return t.Hum and (isBossMatch(t.Hum.DisplayName) or (Config.MinBossMaxHealth > 0 and t.Hum.MaxHealth >= Config.MinBossMaxHealth))
end

local function nearestTarget(filter)
	local root = getRoot()
	if not root then return nil end
	local best, bd
	for _, t in ipairs(targets()) do
		if isAliveHum(t) and (not filter or filter(t)) then
			local p = partOf(t.Model)
			if p then
				local d = (p.Position - root.Position).Magnitude
				if not bd or d < bd then best, bd = t, d end
			end
		end
	end
	return best
end

local function goToTarget(t)
	local root, p = getRoot(), partOf(t.Model)
	if root and p then
		if State.SmartCombatStick then
			local ang = os.clock() * Config.CombatOrbitSpeed
			local r = Config.CombatOrbitRadius
			local desiredPos = p.Position + Vector3.new(math.cos(ang) * r, 0.5, math.sin(ang) * r)
			root.AssemblyLinearVelocity = Vector3.zero
			root.CFrame = CFrame.lookAt(desiredPos, p.Position)
		else
			root.CFrame = p.CFrame * CFrame.new(Config.TargetOffset)
		end
	end
end

local function hitTarget(t)
	if not (t and isAliveHum(t)) then return end
	local char = lp.Character
	if char then
		for _, tool in ipairs(char:GetChildren()) do
			if tool:IsA("Tool") then pcall(function() tool:Activate() end) end
		end
	end
	local r = findByPath(Config.AttackRemote)
	if r then
		local args, n = buildArgs(Config.AttackRemoteArgs, t)
		pcall(function()
			if r:IsA("RemoteFunction") then r:InvokeServer(table.unpack(args, 1, n))
			elseif r:IsA("RemoteEvent") then r:FireServer(table.unpack(args, 1, n)) end
		end)
	end
end

local function clearRankCooldownInstances()
	local cleared = 0
	local containers = {lp, lp:FindFirstChild("leaderstats")}
	for _, c in ipairs(containers) do
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("NumberValue") or d:IsA("IntValue") then
					if keywordMatch(d.Name, Config.RankKeywords) and d.Value > 0 then
						pcall(function() d.Value = 0 cleared += 1 end)
					end
				end
			end
		end
	end
	return cleared
end

local function triggerRankUpBypass()
	local curVillage, stCount, remCount = loadVillageStatsForVillage(getMyVillage(true), true)
	local cleared = clearRankCooldownInstances()
	local fired = 0
	for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
		if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and keywordMatch(d.Name, Config.RankActionKeywords) then
			pcall(function()
				if d:IsA("RemoteEvent") then d:FireServer(curVillage) fired += 1
				elseif d:IsA("RemoteFunction") then d:InvokeServer(curVillage) fired += 1 end
			end)
		end
	end
	return cleared, fired + remCount, curVillage, stCount
end

local function getPlayerContainers(plr, model)
	local containers, seen = {}, {}
	local function addC(obj)
		if obj and not seen[obj] then
			seen[obj] = true
			table.insert(containers, obj)
		end
	end
	if plr then
		addC(plr)
		addC(plr:FindFirstChild("leaderstats"))
		addC(plr:FindFirstChild("Stats"))
		addC(plr:FindFirstChild("Data"))
		addC(plr:FindFirstChild("PlayerData"))
		local pGui = plr:FindFirstChildOfClass("PlayerGui")
		if pGui then addC(pGui) end

		local uidStr = tostring(plr.UserId)
		pcall(function()
			for _, child in ipairs(ReplicatedStorage:GetChildren()) do
				if child:IsA("Folder") or child:IsA("Configuration") then
					local pFolder = child:FindFirstChild(plr.Name) or child:FindFirstChild(uidStr)
					if pFolder then addC(pFolder) end
				end
			end
		end)
	end
	if model then addC(model) end
	return containers
end

local function scoreJinMode(mName)
	local l = tostring(mName or ""):lower()
	if l:find("baryon", 1, true) then return 100 end
	if l:find("six paths", 1, true) or l:find("sixpaths", 1, true) or l:find("so6p", 1, true) then return 90 end
	if l:find("kcm2", 1, true) or l:find("kcm 2", 1, true) or l:find("kurama link", 1, true) or l:find("kuramalink", 1, true) then return 80 end
	if l:find("v2", 1, true) or l:find("version 2", 1, true) or l:find("version2", 1, true) then return 70 end
	if l:find("kcm", 1, true) or l:find("chakra mode", 1, true) or l:find("chakramode", 1, true) then return 60 end
	if l:find("v1", 1, true) or l:find("version 1", 1, true) or l:find("version1", 1, true) then return 50 end
	if l:find("full", 1, true) or l:find("beast", 1, true) then return 45 end
	if l:find("partial", 1, true) or l:find("cloak", 1, true) then return 30 end
	return 10
end

local function scoreEyePriority(eyeName, isDedicatedEyeField)
	local l = tostring(eyeName or ""):lower()
	local score = isDedicatedEyeField and 50 or 10
	if l:find("eternal", 1, true) and l:find("mangekyo", 1, true) then score += 95
	elseif l:find("mangekyo", 1, true) then score += 80
	elseif l:find("3 tomoe", 1, true) or l:find("3tomoe", 1, true) then score += 65
	elseif l:find("2 tomoe", 1, true) or l:find("2tomoe", 1, true) then score += 50
	elseif l:find("1 tomoe", 1, true) or l:find("1tomoe", 1, true) then score += 35
	elseif l:find("sharingan", 1, true) then score += 45
	end
	if l:find("rinnegan", 1, true) then score += 90 end
	if l:find("tenseigan", 1, true) then score += 92
	elseif l:find("pure byakugan", 1, true) or l:find("purebyakugan", 1, true) then score += 75
	elseif l:find("byakugan", 1, true) then score += 55
	end
	if l:find("enhanced ketsuryugan", 1, true) or l:find("enhancedketsuryugan", 1, true) then score += 85
	elseif l:find("ketsuryugan", 1, true) then score += 65
	end
	if l:find("pure maruigan", 1, true) or l:find("puremaruigan", 1, true) then score += 78
	elseif l:find("maruigan", 1, true) then score += 58
	end
	if l:find("sekeigan", 1, true) or l:find("seigan", 1, true) then score += 60 end
	if l:find("shokogan", 1, true) then score += 60 end
	return score
end

local function detectSide(inst, text)
	local combined = (tostring(text or "") .. " " .. tostring(inst and inst.Name or "")):lower()
	if combined:find("left", 1, true) or combined:find("sol", 1, true) or combined:find("l_", 1, true) then return "Left" end
	if combined:find("right", 1, true) or combined:find("sağ", 1, true) or combined:find("sag", 1, true) or combined:find("r_", 1, true) then return "Right" end
	return "Both"
end

local function isDefaultEyeName(s)
	local l = tostring(s or ""):lower()
	return l == "eye" or l == "göz" or l == "lefteye" or l == "righteye" or l == "left eye"
		or l == "right eye" or l == "sol göz" or l == "sağ göz" or l == "eyeball" or l == "iris" or l == "pupil"
end

local function resolveEyeLabel(rawText)
	local matched = matchFast(rawText, Lookups.Eyes)
	if matched then return matched end
	local s = trim(rawText)
	if s ~= "" and s:lower() ~= "true" and s:lower() ~= "false" and not isDefaultEyeName(s) then return s end
	return nil
end

local function isFalseOrEmptyJinValue(vLow)
	return vLow == "" or vLow == "none" or vLow == "nil" or vLow == "false" or vLow == "no"
		or vLow == "0" or vLow == "normal" or vLow == "human" or vLow == "not jinchuriki" or vLow == "n/a" or vLow == "-"
end

local function getLiveHealthAndChakra(plr)
	local model = plr and plr.Character
	local hum = model and model:FindFirstChildOfClass("Humanoid")
	local curHp = hum and math.max(0, math.floor(hum.Health + 0.5)) or 0
	local maxHp = hum and math.max(0, math.floor(hum.MaxHealth + 0.5)) or 0
	local curChakra, maxChakra = nil, nil

	local function considerChakra(kLow, rawVal)
		if rawVal == nil then return end
		local num = tonumber(rawVal)
		if not num then return end
		if kLow == "maxchakra" or kLow == "totalchakra" or kLow == "maximumchakra"
			or kLow == "chakra_max" or kLow == "max_chakra" or kLow == "total_chakra"
			or (kLow:find("max", 1, true) and kLow:find("chakra", 1, true))
			or (kLow:find("total", 1, true) and kLow:find("chakra", 1, true)) then
			if not maxChakra or num > maxChakra then maxChakra = num end
		elseif kLow == "chakra" or kLow == "currentchakra" or kLow == "curchakra"
			or (kLow:find("chakra", 1, true) and not kLow:find("mode", 1, true) and not kLow:find("cloak", 1, true)) then
			if not curChakra then curChakra = num end
		end
	end

	for _, c in ipairs(getPlayerContainers(plr, model)) do
		pcall(function()
			for attrName, attrVal in pairs(c:GetAttributes()) do
				considerChakra(tostring(attrName):lower(), attrVal)
			end
		end)
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("ValueBase") then
				local okV, val = pcall(function() return d.Value end)
				if okV then considerChakra(d.Name:lower(), val) end
			end
		end
	end

	if curChakra == nil and maxChakra ~= nil then curChakra = maxChakra end
	if maxChakra == nil and curChakra ~= nil then maxChakra = curChakra end

	local hpStr = string.format("%s/%s", formatNumber(curHp), formatNumber(maxHp))
	local chakraStr = (curChakra ~= nil and maxChakra ~= nil)
		and string.format("%s/%s", formatNumber(curChakra), formatNumber(maxChakra))
		or "-/-"
	return curHp, maxHp, hpStr, chakraStr
end

inspectPlayer = function(plr, forceFresh)
	if not plr or not plr.Parent then return nil end
	local ok, result = pcall(function()
		local model = plr.Character
		local cached = State.PlayerCache[plr]
		local ttl = State.OptimizeMode and 8.0 or 6.0
		if not forceFresh and cached and cached.Model == model and (os.clock() - cached.Time) < ttl then
			local root = getRoot()
			local anchor = model and partOf(model)
			cached.Data.Distance = (root and anchor) and (anchor.Position - root.Position).Magnitude or nil
			cached.Data.Model = model
			local _, _, hpStr, chakraStr = getLiveHealthAndChakra(plr)
			cached.Data.HpText = hpStr
			cached.Data.ChakraText = chakraStr
			return cached.Data
		end

		local items, itemSeen = {}, {}
		local bestLeftEye, bestLeftScore = nil, -1
		local bestRightEye, bestRightScore = nil, -1
		local titles, titleSeen = {}, {}
		local hasSilverSpoon, bestClan, bestClanScore = false, nil, -1
		local kwVillage, kwRank, kwRyo, kwTitleFallback, foundVillageFromDesc = nil, nil, nil, nil, nil
		local isJin, foundBeast, foundMode, modeRankScore = false, nil, nil, -1
		local attrStats = {Fibre = nil, Soul = nil, Hearth = nil, Haste = nil}

		local function tryCaptureStat(kLow, rawVal)
			local valStr = trim(rawVal)
			if valStr == "" or valStr:lower() == "none" or valStr:lower() == "nil" then return end
			if (kLow == "fibre" or kLow == "fiber" or kLow:find("fibre", 1, true) or kLow:find("fiber", 1, true)) and not attrStats.Fibre then
				attrStats.Fibre = formatStatValue(valStr)
			elseif (kLow == "soul" or kLow:find("soul", 1, true)) and not attrStats.Soul then
				attrStats.Soul = formatStatValue(valStr)
			elseif (kLow == "hearth" or kLow == "heart" or kLow:find("hearth", 1, true)) and not attrStats.Hearth then
				attrStats.Hearth = formatStatValue(valStr)
			elseif (kLow == "haste" or kLow:find("haste", 1, true)) and not attrStats.Haste then
				attrStats.Haste = formatStatValue(valStr)
			end
		end

		local function addItem(name)
			if keywordMatch(name, Config.SilverSpoonKeywords) then hasSilverSpoon = true end
			if not itemSeen[name] then itemSeen[name] = true table.insert(items, name) end
		end

		local function addSideEye(side, label, isDedicatedEyeField)
			if not label or label == "" then return end
			local sc = scoreEyePriority(label, isDedicatedEyeField)
			if side == "Left" or side == "Both" then
				if sc >= bestLeftScore then bestLeftScore = sc bestLeftEye = label end
			end
			if side == "Right" or side == "Both" then
				if sc >= bestRightScore then bestRightScore = sc bestRightEye = label end
			end
		end

		local function addTitle(tName)
			if tName and not isBuffOrBonusText(tName) and not titleSeen[tName:lower()] then
				titleSeen[tName:lower()] = true
				table.insert(titles, tName)
			end
		end

		local function considerClan(rawVal, isDedicatedClanField)
			local s = trim(rawVal)
			if s == "" or s:lower() == "none" or s:lower() == "nil" or isBuffOrBonusText(s) then return end
			local matched = matchFast(s, Lookups.Clans)
			if matched then
				local score = (isDedicatedClanField and 100 or 40) + (s:lower() == matched:lower() and 20 or 0)
				if score >= bestClanScore then bestClanScore, bestClan = score, matched end
			elseif isDedicatedClanField and #s <= 24 and bestClanScore < 25 then
				bestClanScore, bestClan = 25, s
			end
		end

		local function inspectEntry(inst, keyName, valStr, isContainerClan)
			local kStr = tostring(keyName or "")
			local kLow = kStr:lower()
			local vTrim = trim(valStr)
			local vLow = vTrim:lower()

			tryCaptureStat(kLow, vTrim)
			if keywordMatch(kStr, Config.SilverSpoonKeywords) or keywordMatch(vTrim, Config.SilverSpoonKeywords) then hasSilverSpoon = true end
			considerClan(vTrim, isContainerClan or keywordMatch(kStr, Config.ClanKeywords))

			local isBuffText = isBuffOrBonusText(vTrim) or isBuffOrBonusText(kStr)
			if not isBuffText then
				addTitle(matchFast(vTrim, Lookups.Titles))
				if keywordMatch(kStr, Config.TitleKeywords) and vTrim ~= "" and vLow ~= "none" and vLow ~= "nil" then
					addTitle(matchFast(vTrim, Lookups.Titles) or vTrim)
					if not kwTitleFallback then kwTitleFallback = vTrim end
				end
				local vMatched = normalizeVillageName(vTrim) or normalizeVillageName(kStr)
				if not kwVillage and keywordMatch(kStr, Config.VillageFieldKeywords) and vTrim ~= "" and vLow ~= "none" and vLow ~= "nil" then
					kwVillage = vMatched or vTrim
				end
				if not foundVillageFromDesc and vMatched then foundVillageFromDesc = vMatched end
				if not kwRank and keywordMatch(kStr, Config.RankFieldKeywords) and vTrim ~= "" and vLow ~= "none" and vLow ~= "nil" then
					kwRank = vTrim
				end
			end

			if not kwRyo and keywordMatch(kStr, Config.RyoKeywords) and vTrim ~= "" and vLow ~= "none" and vLow ~= "nil" then
				kwRyo = vTrim
			end

			local isDedicatedEye = keywordMatch(kStr, Config.EyeKeywords)
			local eyeFromVal = matchFast(vTrim, Lookups.Eyes)
			local eyeFromKey = (vLow == "true" or vLow == "1" or vLow == "yes" or vTrim == "") and matchFast(kStr, Lookups.Eyes) or nil
			local knownEye = eyeFromVal or eyeFromKey
			if knownEye and vLow ~= "false" and vLow ~= "0" and vLow ~= "none" then
				addSideEye(detectSide(inst, kStr .. " " .. vTrim), knownEye, isDedicatedEye)
			elseif isDedicatedEye and vLow ~= "false" and vLow ~= "0" and vLow ~= "none" then
				local lbl = isDefaultEyeName(kStr) and resolveEyeLabel(vTrim) or (resolveEyeLabel(vTrim) or resolveEyeLabel(kStr))
				if lbl then addSideEye(detectSide(inst, kStr .. " " .. vTrim), lbl, true) end
			end

			local beastMatch = matchFast(vTrim, Lookups.Beasts) or ((vLow == "true" or vLow == "1" or vLow == "yes" or vTrim == "") and matchFast(kStr, Lookups.Beasts) or nil)
			if beastMatch then isJin = true foundBeast = foundBeast or beastMatch end

			local modeMatch = matchFast(vTrim, Lookups.JinModes) or ((vLow == "true" or vLow == "1" or vLow == "yes") and matchFast(kStr, Lookups.JinModes) or nil)
			if modeMatch then
				isJin = true
				local sc = scoreJinMode(modeMatch)
				if sc > modeRankScore then modeRankScore, foundMode = sc, modeMatch end
			end

			local isExplicitJin = kLow == "jin" or kLow == "jinchuriki" or kLow == "jinchūriki" or kLow == "bijuu"
				or kLow == "biju" or kLow == "tailedbeast" or kLow == "tailed beast" or keywordMatch(kLow, Config.JinchurikiKeywords)
			if isExplicitJin and not isFalseOrEmptyJinValue(vLow) then
				isJin = true
				if not foundBeast and not beastMatch and vLow ~= "true" and vLow ~= "yes" and vLow ~= "1" then foundBeast = vTrim end
			end
		end

		local bp = plr:FindFirstChildOfClass("Backpack")
		if bp then
			pcall(function()
				for attrName, attrVal in pairs(bp:GetAttributes()) do inspectEntry(bp, attrName, tostring(attrVal), false) end
			end)
			for _, child in ipairs(bp:GetChildren()) do
				if keywordMatch(child.Name, Config.SilverSpoonKeywords) then hasSilverSpoon = true end
				if child:IsA("Tool") then addItem(child.Name) end
			end
		end

		for _, c in ipairs(getPlayerContainers(plr, model)) do
			local cIsClan = keywordMatch(c.Name, Config.ClanKeywords)
			if c ~= plr then inspectEntry(c, c.Name, "", cIsClan) end
			pcall(function()
				for attrName, attrVal in pairs(c:GetAttributes()) do inspectEntry(c, attrName, tostring(attrVal), cIsClan) end
			end)
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("Tool") then addItem(d.Name) end
				pcall(function()
					for attrName, attrVal in pairs(d:GetAttributes()) do inspectEntry(d, attrName, tostring(attrVal), cIsClan) end
				end)
				if d:IsA("ValueBase") then
					local okV, val = pcall(function() return d.Value end)
					if okV then inspectEntry(d, d.Name, tostring(val), cIsClan) end
				elseif d:IsA("TextLabel") or d:IsA("TextButton") then
					if d.Name ~= "HasmordRBX_HUB" and not d:FindFirstAncestor("HasmordRBX_HUB") then
						inspectEntry(d, d.Name, d.Text, cIsClan)
					end
				elseif d:IsA("Folder") or d:IsA("Configuration") then
					inspectEntry(d, d.Name, "", cIsClan)
				end
			end
		end

		if plr == lp then
			local guiV = detectVillageFromPlayerGui()
			if guiV and not kwVillage then kwVillage = guiV end
		end

		local teamVillage = plr.Team and normalizeVillageName(plr.Team.Name) or nil
		local accessoryVillage = nil
		if model then
			for _, acc in ipairs(model:GetChildren()) do
				if acc:IsA("Accessory") or acc:IsA("Model") then
					local m = normalizeVillageName(acc.Name)
					if m then accessoryVillage = m break end
				end
			end
		end

		local clan = bestClan or L("NoClan")
		local title = (#titles > 0 and table.concat(titles, ", ")) or kwTitleFallback or L("None")
		local village = normalizeVillageName(kwVillage) or kwVillage or teamVillage or foundVillageFromDesc or accessoryVillage
			or normalizeVillageName(clan .. " " .. title) or L("NoVillage")
		local rank = kwRank or ((title ~= L("None")) and title or L("None"))
		local ryo = formatNumber(kwRyo or "0")
		local jinInfo = isJin
			and {IsJinchuriki = true, Beast = foundBeast or "Bijuu", Mode = foundMode or "Base", Summary = (foundBeast or "Bijuu") .. " • " .. (foundMode or "Base")}
			or {IsJinchuriki = false, Beast = L("NotJin"), Mode = "-", Summary = L("NotJin")}

		local root, anchor = getRoot(), model and partOf(model)
		local dist = (root and anchor) and (anchor.Position - root.Position).Magnitude or nil
		local _, _, hpStr, chakraStr = getLiveHealthAndChakra(plr)

		local isStaff = false
		pcall(function() if plr:GetRankInGroup(1) >= 200 then isStaff = true end end)
		if not isStaff then
			isStaff = keywordMatch((plr.Name .. " " .. plr.DisplayName .. " " .. title .. " " .. rank):lower(), Config.StaffKeywords)
		end

		local isSoundVillage = (village == "Sound") or keywordMatch((clan .. " " .. title .. " " .. village .. " " .. plr.Name):lower(), Config.SoundVillageKeywords)
		local isKage = keywordMatch((title .. " " .. rank .. " " .. clan):lower(), Config.KageKeywords)
		local isAnbu = (title .. " " .. rank .. " " .. clan):lower():find("anbu", 1, true) ~= nil

		local data = {
			Player = plr, UserId = plr.UserId, Name = plr.Name, DisplayName = plr.DisplayName, Model = model,
			Clan = clan, Title = title, Village = village, Rank = rank,
			LeftEye = bestLeftEye or L("NormalEye"), RightEye = bestRightEye or L("NormalEye"),
			Fibre = attrStats.Fibre or "-", Soul = attrStats.Soul or "-",
			Hearth = attrStats.Hearth or "-", Haste = attrStats.Haste or "-",
			HpText = hpStr, ChakraText = chakraStr,
			Inventory = #items > 0 and table.concat(items, ", ") or L("EmptyInv"),
			Ryo = ryo, Distance = dist, IsStaff = isStaff, IsSoundVillage = isSoundVillage,
			HasSilverSpoon = hasSilverSpoon, IsKage = isKage, IsAnbu = isAnbu,
			IsJinchuriki = jinInfo.IsJinchuriki, JinBeast = jinInfo.Beast,
			JinMode = jinInfo.Mode, JinSummary = jinInfo.Summary,
		}
		State.PlayerCache[plr] = {Time = os.clock(), Model = model, Data = data}
		return data
	end)

	if ok and result then return result end
	local _, _, hpStr, chakraStr = getLiveHealthAndChakra(plr)
	return {
		Player = plr, UserId = plr and plr.UserId or nil, Name = plr.Name, DisplayName = plr.DisplayName, Model = plr.Character,
		Clan = L("NoClan"), Title = L("None"), Village = L("NoVillage"), Rank = L("None"),
		LeftEye = L("NormalEye"), RightEye = L("NormalEye"),
		Fibre = "-", Soul = "-", Hearth = "-", Haste = "-",
		HpText = hpStr, ChakraText = chakraStr,
		Inventory = L("EmptyInv"), Ryo = "0", Distance = nil, IsStaff = false,
		IsSoundVillage = false, HasSilverSpoon = false, IsKage = false, IsAnbu = false,
		IsJinchuriki = false, JinBeast = L("NotJin"), JinMode = "-", JinSummary = L("NotJin"),
	}
end

local function scanPlayers(forceFresh)
	local list = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp then
			local info = inspectPlayer(plr, forceFresh)
			if info then table.insert(list, info) end
		end
	end
	table.sort(list, function(a, b)
		if a.Distance and b.Distance then return a.Distance < b.Distance end
		return a.Name:lower() < b.Name:lower()
	end)
	State.NearestPlayerInfo = list[1] or nil
	return list
end

local function formatEspLine(info)
	if not info then return "" end
	local _, _, hpStr, chakraStr = getLiveHealthAndChakra(info.Player)
	local root = getRoot()
	local anchor = info.Player and info.Player.Character and partOf(info.Player.Character)
	local distTxt = (root and anchor) and string.format(" [%.0fm]", (anchor.Position - root.Position).Magnitude) or ""
	return string.format("%s%s • %s\nCan: %s  |  Chakra: %s", info.Name, distTxt, info.Clan, hpStr, chakraStr)
end

local function createEspEntry(plr, info, isPrimary)
	local char = plr and plr.Character
	local anchor = char and partOf(char)
	if not (char and anchor) then return nil end
	local parentFolder = ensureEspFolder(true)
	if not parentFolder then return nil end

	local hl = new("Highlight", {
		Name = "WukashiPlayerEsp", Adornee = char,
		FillColor = isPrimary and Theme.Accent or Theme.Panel2, OutlineColor = Theme.AccentLight,
		FillTransparency = isPrimary and 0.62 or 0.78, OutlineTransparency = 0.08,
		DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
	}, parentFolder)

	local bb = new("BillboardGui", {
		Name = "WukashiPlayerTag", Adornee = char:FindFirstChild("Head") or anchor,
		Size = UDim2.fromOffset(230, 44), StudsOffset = Vector3.new(0, 3.2, 0), AlwaysOnTop = true,
	}, parentFolder)

	local box = new("Frame", {
		Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(18, 14, 10),
		BackgroundTransparency = 0.14, BorderSizePixel = 0,
	}, bb)
	corner(box, 7)
	stroke(box, isPrimary and Theme.AccentLight or Theme.Accent, 1.2, 0.18)

	attachHasmordLogo(box, UDim2.fromOffset(18, 18), UDim2.new(0, 5, 0.5, -9), 2, 0, "EspLogoBadge")
	local lbl = new("TextLabel", {
		Size = UDim2.new(1, -30, 1, -4), Position = UDim2.fromOffset(26, 2),
		BackgroundTransparency = 1, Font = resolveFontEnum(Config.MenuFontName), TextSize = 10,
		TextColor3 = Theme.AccentLight, TextWrapped = true, Text = formatEspLine(info),
	}, box)

	return {Highlight = hl, Billboard = bb, Label = lbl, Info = info}
end

local function destroyEspEntry(entry)
	if not entry then return end
	if entry.Billboard then pcall(function() entry.Billboard:Destroy() end) end
	if entry.Highlight then pcall(function() entry.Highlight:Destroy() end) end
end

local function clearPlayerEsp()
	if Refs.SingleEspEntry then destroyEspEntry(Refs.SingleEspEntry) Refs.SingleEspEntry = nil end
	State.ActiveEspTarget = nil
end

local function clearAllEspEntries()
	for plr, entry in pairs(Refs.EspAllEntries) do
		destroyEspEntry(entry)
		Refs.EspAllEntries[plr] = nil
	end
end

local function rebuildEspVisuals()
	local folderRef = ensureEspFolder(not State.StreamerMode)
	if not folderRef then return end
	if State.StreamerMode then
		pcall(function() if folderRef.Parent ~= nil then folderRef.Parent = nil end end)
		return
	end
	pcall(function() if folderRef.Parent ~= workspace then folderRef.Parent = workspace end end)

	if State.EspAllEnabled then
		clearPlayerEsp()
		local activeMap = {}
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= lp and plr.Character and partOf(plr.Character) then
				activeMap[plr] = true
				local info = inspectPlayer(plr, false)
				local existing = Refs.EspAllEntries[plr]
				if existing and existing.Highlight and existing.Highlight.Adornee == plr.Character then
					existing.Info = info
					if existing.Label then existing.Label.Text = formatEspLine(info) end
				else
					if existing then destroyEspEntry(existing) end
					Refs.EspAllEntries[plr] = createEspEntry(plr, info, false)
				end
			end
		end
		for plr, existing in pairs(Refs.EspAllEntries) do
			if not activeMap[plr] then destroyEspEntry(existing) Refs.EspAllEntries[plr] = nil end
		end
	else
		clearAllEspEntries()
		if State.ActiveEspTarget and State.ActiveEspTarget.Parent then
			local char = State.ActiveEspTarget.Character
			local info = inspectPlayer(State.ActiveEspTarget, false)
			if char and partOf(char) then
				if not Refs.SingleEspEntry or not Refs.SingleEspEntry.Highlight or Refs.SingleEspEntry.Highlight.Adornee ~= char then
					if Refs.SingleEspEntry then destroyEspEntry(Refs.SingleEspEntry) end
					Refs.SingleEspEntry = createEspEntry(State.ActiveEspTarget, info, true)
				elseif Refs.SingleEspEntry.Label then
					Refs.SingleEspEntry.Label.Text = formatEspLine(info)
				end
			else
				clearPlayerEsp()
			end
		end
	end
end

local function togglePlayerEsp(info)
	if not info or not info.Player then return false end
	if State.EspAllEnabled then State.EspAllEnabled = false end
	if State.ActiveEspTarget == info.Player then clearPlayerEsp() rebuildEspVisuals() return false end
	State.ActiveEspTarget = info.Player
	rebuildEspVisuals()
	return true
end

local function toggleEspAll()
	State.EspAllEnabled = not State.EspAllEnabled
	if State.EspAllEnabled then clearPlayerEsp() else clearAllEspEntries() end
	rebuildEspVisuals()
	return State.EspAllEnabled
end

local function getSpectateSubject(plr)
	if not plr or not plr.Parent then return nil end
	local char = plr.Character
	if not char or not char.Parent then return nil end
	return char:FindFirstChildOfClass("Humanoid") or char:FindFirstChild("Head") or partOf(char)
end

local function stopSpectate(silent)
	State.SpectatingPlayer = nil
	local cam = workspace.CurrentCamera
	if cam then
		pcall(function()
			cam.CameraType = Enum.CameraType.Custom
			cam.CameraSubject = getHumanoid(lp) or partOf(lp.Character)
		end)
	end
	if Refs.SpectateBtn then
		Refs.SpectateBtn.Text = L("SpectateOff")
		Refs.SpectateBtn.BackgroundColor3 = Theme.Panel2
		Refs.SpectateBtn.TextColor3 = Theme.AccentLight
	end
	if not silent and Refs.StatusLabel then Refs.StatusLabel.Text = L("Ready") end
end

local function startSpectate(info)
	if not info or not info.Player or not info.Player.Parent then return false end
	local subj = getSpectateSubject(info.Player)
	local cam = workspace.CurrentCamera
	if not (subj and cam) then return false end
	State.SpectatingPlayer = info.Player
	pcall(function()
		cam.CameraType = Enum.CameraType.Custom
		cam.CameraSubject = subj
	end)
	if Refs.SpectateBtn then
		Refs.SpectateBtn.Text = L("SpectateOn")
		Refs.SpectateBtn.BackgroundColor3 = Theme.Ok
		Refs.SpectateBtn.TextColor3 = Theme.Dark
	end
	if Refs.StatusLabel then Refs.StatusLabel.Text = info.Name end
	return true
end

local function syncSpectateButtonText()
	if not Refs.SpectateBtn then return end
	local active = State.SelectedPlayer and State.SpectatingPlayer == State.SelectedPlayer.Player
	Refs.SpectateBtn.Text = active and L("SpectateOn") or L("SpectateOff")
	Refs.SpectateBtn.BackgroundColor3 = active and Theme.Ok or Theme.Panel2
	Refs.SpectateBtn.TextColor3 = active and Theme.Dark or Theme.AccentLight
end

local function toggleSpectate(info)
	if not info or not info.Player then return false end
	if State.SpectatingPlayer == info.Player then stopSpectate(false) return false end
	local ok = startSpectate(info)
	syncSpectateButtonText()
	return ok
end

local function teleportToPlayer(info)
	if not info or not info.Player or not info.Player.Character then return false end
	local root = getRoot()
	local tRoot = partOf(info.Player.Character)
	if root and tRoot then
		root.AssemblyLinearVelocity = Vector3.zero
		root.CFrame = tRoot.CFrame * CFrame.new(0, 0, 4)
		return true
	end
	return false
end

-------------------------------------------------------------------------
-- HASMORD THEME & MOTION HELPERS
-------------------------------------------------------------------------
local HasmordTheme = {
	BgMain           = Color3.fromRGB(11, 13, 18),
	BgSidebar        = Color3.fromRGB(15, 18, 25),
	BgSurface        = Color3.fromRGB(20, 24, 34),
	BgSurfaceHover   = Color3.fromRGB(27, 32, 45),
	BgInput          = Color3.fromRGB(14, 17, 23),
	StrokeSubtle     = Color3.fromRGB(36, 43, 58),
	AccentPrimary    = Color3.fromRGB(56, 189, 248),
	AccentCombat     = Color3.fromRGB(244, 63, 94),
	AccentSuccess    = Color3.fromRGB(34, 197, 94),
	TextPrimary      = Color3.fromRGB(241, 245, 249),
	TextSecondary    = Color3.fromRGB(148, 163, 184),
	TextMuted        = Color3.fromRGB(100, 116, 139),
	PatternLine      = Color3.fromRGB(30, 38, 54),
	PatternHighlight = Color3.fromRGB(56, 189, 248),
}

local Motion = {
	Snappy = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	Smooth = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	Pill   = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	Spring = TweenInfo.new(0.42, Enum.EasingStyle.Back,  Enum.EasingDirection.Out),
	Quick  = TweenInfo.new(0.14, Enum.EasingStyle.Quad,  Enum.EasingDirection.Out),
}

local function tween(instance, info, props)
	local t = TweenService:Create(instance, info, props)
	t:Play()
	return t
end

local function addCorner(parent, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius or 8)
	c.Parent = parent
	return c
end

local function addStroke(parent, color, thickness, transparency)
	local s = Instance.new("UIStroke")
	s.Color = color or HasmordTheme.StrokeSubtle
	s.Thickness = thickness or 1
	s.Transparency = transparency or 0
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = parent
	return s
end

local function addPadding(parent, top, bottom, left, right)
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, top or 0)
	p.PaddingBottom = UDim.new(0, bottom or top or 0)
	p.PaddingLeft = UDim.new(0, left or 0)
	p.PaddingRight = UDim.new(0, right or left or 0)
	p.Parent = parent
	return p
end

local function buildCombatPattern(parent, density, accentEvery)
	local patternHolder = Instance.new("Frame")
	patternHolder.Name = "CombatPattern"
	patternHolder.Size = UDim2.fromScale(1, 1)
	patternHolder.BackgroundTransparency = 1
	patternHolder.ClipsDescendants = true
	patternHolder.ZIndex = parent.ZIndex
	patternHolder.Parent = parent

	local step = density or 26
	local interval = accentEvery or 5
	local count = 48

	for i = -count, count do
		local isAccent = (math.abs(i) % interval == 0)
		local line = Instance.new("Frame")
		line.Name = "DiagStripe"
		line.AnchorPoint = Vector2.new(0.5, 0.5)
		line.Position = UDim2.new(0.5, i * step, 0.5, 0)
		line.Size = UDim2.new(0, isAccent and 2 or 1, 2.4, 0)
		line.Rotation = 32
		line.BorderSizePixel = 0
		line.ZIndex = patternHolder.ZIndex
		line.BackgroundColor3 = isAccent and HasmordTheme.PatternHighlight or HasmordTheme.PatternLine
		line.BackgroundTransparency = isAccent and 0.88 or 0.72
		line.Parent = patternHolder
	end

	local reticle = Instance.new("Frame")
	reticle.Name = "CombatReticle"
	reticle.AnchorPoint = Vector2.new(1, 1)
	reticle.Position = UDim2.new(1, -14, 1, -14)
	reticle.Size = UDim2.fromOffset(44, 44)
	reticle.BackgroundTransparency = 1
	reticle.ZIndex = patternHolder.ZIndex + 1
	reticle.Parent = patternHolder

	local hBar = Instance.new("Frame")
	hBar.AnchorPoint = Vector2.new(0.5, 0.5)
	hBar.Position = UDim2.fromScale(0.5, 0.5)
	hBar.Size = UDim2.new(1, 0, 0, 1)
	hBar.BackgroundColor3 = HasmordTheme.AccentCombat
	hBar.BackgroundTransparency = 0.65
	hBar.BorderSizePixel = 0
	hBar.Parent = reticle

	local vBar = Instance.new("Frame")
	vBar.AnchorPoint = Vector2.new(0.5, 0.5)
	vBar.Position = UDim2.fromScale(0.5, 0.5)
	vBar.Size = UDim2.new(0, 1, 1, 0)
	vBar.BackgroundColor3 = HasmordTheme.AccentCombat
	vBar.BackgroundTransparency = 0.65
	vBar.BorderSizePixel = 0
	vBar.Parent = reticle

	local ring = Instance.new("Frame")
	ring.AnchorPoint = Vector2.new(0.5, 0.5)
	ring.Position = UDim2.fromScale(0.5, 0.5)
	ring.Size = UDim2.fromOffset(18, 18)
	ring.BackgroundTransparency = 1
	ring.Parent = reticle
	addCorner(ring, 999)
	addStroke(ring, HasmordTheme.AccentCombat, 1, 0.6)

	return patternHolder
end

local function clearScrollChildren(frame)
	for _, c in ipairs(frame:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
end

local function getChestTpKeyLabel()
	local choice = ChestTpKeyChoices[(State.ChestTpKeyIndex or 0) + 1]
	return choice and choice.label or "Kapalı"
end

local cornerStyles = {{4, "Keskin (4px)"}, {10, "Orta (10px)"}, {16, "Yumuşak (16px)"}}
local function getCornerLabel()
	local entry = cornerStyles[State.CornerIdx] or cornerStyles[2]
	return entry[2]
end

-------------------------------------------------------------------------
-- ROOT SCREENGUI & FLOATING OVERLAYS
-------------------------------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HasmordRBX_HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = PlayerGui
Refs.Gui = ScreenGui

Refs.SfxOneShot = new("Sound", {
	Name = "HasmordSfxOneShot", Volume = Config.SoundVolume, Looped = false, RollOffMaxDistance = 0,
}, ScreenGui)

Refs.AlertLoopSound = new("Sound", {
	Name = "HasmordAlertLoopSound", SoundId = normalizeAssetId(Config.SoundIds.AlertLoop),
	Volume = Config.AlertVolume, Looped = true, RollOffMaxDistance = 0,
}, ScreenGui)

local function playOneShotSound(soundKey, volumeOverride)
	if State.StreamerMode or not Config.VoiceEnabled then return end
	local id = normalizeAssetId(Config.SoundIds[soundKey] or "")
	if id == "" then return end
	pcall(function()
		Refs.SfxOneShot:Stop()
		Refs.SfxOneShot.SoundId = id
		Refs.SfxOneShot.Volume = volumeOverride or Config.SoundVolume
		Refs.SfxOneShot:Play()
	end)
end

local function startAlertLoop()
	if State.StreamerMode or not State.RadarAlertEnabled or not Config.VoiceEnabled then return end
	local id = normalizeAssetId(Config.SoundIds.AlertLoop)
	if id == "" then return end
	pcall(function()
		Refs.AlertLoopSound.SoundId = id
		Refs.AlertLoopSound.Volume = Config.AlertVolume
		Refs.AlertLoopSound.Looped = true
		if not Refs.AlertLoopSound.IsPlaying then Refs.AlertLoopSound:Play() end
	end)
end

local function stopAlertLoop()
	pcall(function() Refs.AlertLoopSound.Looped = false Refs.AlertLoopSound:Stop() end)
end

Refs.PerfBadge = new("Frame", {
	Name = "FpsPingBadge", AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 108), Size = UDim2.fromOffset(330, 24),
	BackgroundColor3 = HasmordTheme.BgSurface, BorderSizePixel = 0, Active = true, ZIndex = 16,
}, ScreenGui)
addCorner(Refs.PerfBadge, 7)
addStroke(Refs.PerfBadge, HasmordTheme.AccentPrimary, 1, 0.4)

Refs.PerfLabel = new("TextLabel", {
	Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(26, 0),
	BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10,
	TextColor3 = HasmordTheme.TextPrimary, Text = "FPS: --  |  Ping: --ms  |  Time: 00:00  |  Chests: 0", ZIndex = 17,
}, Refs.PerfBadge)
makeDraggable(Refs.PerfBadge, Refs.PerfBadge)

Refs.AnbuPanel = new("Frame", {
	Name = "DraggableAnbuJinList", Position = UDim2.fromOffset(14, 118),
	Size = UDim2.fromOffset(248, 178), BackgroundColor3 = HasmordTheme.BgSidebar,
	BackgroundTransparency = 0.06, BorderSizePixel = 0, Active = true, ZIndex = 15,
}, ScreenGui)
addCorner(Refs.AnbuPanel, 10)
addStroke(Refs.AnbuPanel, HasmordTheme.AccentCombat, 1.2, 0.35)

Refs.AnbuHeader = new("Frame", {
	Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = HasmordTheme.BgSurface,
	BorderSizePixel = 0, Active = true, ZIndex = 16,
}, Refs.AnbuPanel)
addCorner(Refs.AnbuHeader, 10)
makeDraggable(Refs.AnbuPanel, Refs.AnbuHeader)

Refs.AnbuTitleLabel = new("TextLabel", {
	Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0),
	BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 10,
	TextColor3 = HasmordTheme.AccentCombat, TextXAlignment = Enum.TextXAlignment.Left,
	Text = "ANBU & JINCHURIKI (0)", ZIndex = 17,
}, Refs.AnbuHeader)

Refs.AnbuScroll = new("ScrollingFrame", {
	Position = UDim2.fromOffset(6, 28), Size = UDim2.new(1, -12, 1, -34),
	BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
	ScrollBarImageColor3 = HasmordTheme.AccentCombat, CanvasSize = UDim2.fromOffset(0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 16,
}, Refs.AnbuPanel)
new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, Refs.AnbuScroll)

Refs.ChestFarmPanel = new("Frame", {
	Name = "ChestFarmWindow", Position = UDim2.fromOffset(14, 306),
	Size = UDim2.fromOffset(248, 86), BackgroundColor3 = HasmordTheme.BgSidebar,
	BackgroundTransparency = 0.05, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 18,
}, ScreenGui)
addCorner(Refs.ChestFarmPanel, 10)
addStroke(Refs.ChestFarmPanel, HasmordTheme.AccentPrimary, 1.2, 0.25)

Refs.ChestFarmHeader = new("Frame", {
	Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = HasmordTheme.BgSurface,
	BorderSizePixel = 0, Active = true, ZIndex = 19,
}, Refs.ChestFarmPanel)
addCorner(Refs.ChestFarmHeader, 10)
makeDraggable(Refs.ChestFarmPanel, Refs.ChestFarmHeader)

Refs.ChestFarmTitleLabel = new("TextLabel", {
	Position = UDim2.fromOffset(26, 0), Size = UDim2.new(1, -34, 1, 0),
	BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 10,
	TextColor3 = HasmordTheme.AccentPrimary, TextXAlignment = Enum.TextXAlignment.Left,
	Text = "CHEST FARM • TELEMETRY", ZIndex = 20,
}, Refs.ChestFarmHeader)

Refs.ChestFarmStatusLabel = new("TextLabel", {
	Position = UDim2.fromOffset(10, 26), Size = UDim2.new(1, -20, 0, 32),
	BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9.5,
	TextColor3 = HasmordTheme.TextPrimary, TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Center, TextWrapped = true,
	Text = "Beklemede...", ZIndex = 20,
}, Refs.ChestFarmPanel)

Refs.ChestFarmStatsLabel = new("TextLabel", {
	Position = UDim2.fromOffset(10, 58), Size = UDim2.new(1, -20, 0, 22),
	BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 9,
	TextColor3 = HasmordTheme.AccentSuccess, TextXAlignment = Enum.TextXAlignment.Left,
	Text = "Done: 0 | Rate: 0/h | Loot: 0", ZIndex = 20,
}, Refs.ChestFarmPanel)

Refs.AlertBanner = new("Frame", {
	Name = "ThreatAlert", AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.fromOffset(450, 90),
	BackgroundColor3 = HasmordTheme.BgSurface, BorderSizePixel = 0, Visible = false, ZIndex = 22,
}, ScreenGui)
addCorner(Refs.AlertBanner, 10)
addStroke(Refs.AlertBanner, HasmordTheme.AccentCombat, 1.6, 0.1)

Refs.RadarHeader = Refs.AlertBanner

Refs.AlertHeaderLabel = new("TextLabel", {
	Position = UDim2.fromOffset(28, 5), Size = UDim2.new(1, -36, 0, 14),
	BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 10,
	TextColor3 = HasmordTheme.AccentCombat, TextXAlignment = Enum.TextXAlignment.Left,
	Text = "HASMORD RBX • RADAR ALERT", ZIndex = 23,
}, Refs.AlertBanner)

Refs.AlertMainText = new("TextLabel", {
	Position = UDim2.fromOffset(12, 20), Size = UDim2.new(1, -24, 0, 34),
	BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11,
	TextColor3 = HasmordTheme.TextPrimary, TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Center, TextWrapped = true, Text = "", ZIndex = 23,
}, Refs.AlertBanner)

Refs.AckAlertBtn = new("TextButton", {
	Position = UDim2.fromOffset(12, 57), Size = UDim2.new(1, -24, 0, 25),
	BackgroundColor3 = HasmordTheme.AccentCombat, Font = Enum.Font.GothamBlack, TextSize = 11,
	TextColor3 = HasmordTheme.TextPrimary, AutoButtonColor = false, BorderSizePixel = 0, Text = "Biliyorum", ZIndex = 24,
}, Refs.AlertBanner)
addCorner(Refs.AckAlertBtn, 7)

-------------------------------------------------------------------------
-- MAIN WINDOW (HASMORD RBX UI WITH SIDEBAR + TOPBAR + CONTENT AREA)
-------------------------------------------------------------------------
local FULL_W, FULL_H = 780, 500

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainWindow"
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.fromScale(0.5, 0.5)
MainFrame.Size = UDim2.fromOffset(FULL_W, FULL_H)
MainFrame.BackgroundColor3 = HasmordTheme.BgMain
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
addCorner(MainFrame, 14)
addStroke(MainFrame, HasmordTheme.StrokeSubtle, 1.2, 0.1)
Refs.Main = MainFrame

Refs.UiScale = Instance.new("UIScale")
Refs.UiScale.Scale = State.Scale
Refs.UiScale.Parent = MainFrame

buildCombatPattern(MainFrame, 28, 6)

local topAccentBar = Instance.new("Frame")
topAccentBar.Name = "TopAccentLine"
topAccentBar.Size = UDim2.new(1, 0, 0, 2)
topAccentBar.Position = UDim2.fromOffset(0, 0)
topAccentBar.BorderSizePixel = 0
topAccentBar.ZIndex = 10
topAccentBar.BackgroundColor3 = HasmordTheme.AccentPrimary
topAccentBar.Parent = MainFrame

local accentGrad = Instance.new("UIGradient")
accentGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, HasmordTheme.AccentCombat),
	ColorSequenceKeypoint.new(0.5, HasmordTheme.AccentPrimary),
	ColorSequenceKeypoint.new(1, HasmordTheme.AccentCombat),
})
accentGrad.Parent = topAccentBar

local SIDEBAR_WIDTH = 205

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, SIDEBAR_WIDTH, 1, 0)
Sidebar.Position = UDim2.fromOffset(0, 0)
Sidebar.BackgroundColor3 = HasmordTheme.BgSidebar
Sidebar.BackgroundTransparency = 0.08
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 4
Sidebar.Parent = MainFrame

local sidebarDivider = Instance.new("Frame")
sidebarDivider.Size = UDim2.new(0, 1, 1, 0)
sidebarDivider.Position = UDim2.new(1, -1, 0, 0)
sidebarDivider.BackgroundColor3 = HasmordTheme.StrokeSubtle
sidebarDivider.BorderSizePixel = 0
sidebarDivider.ZIndex = 5
sidebarDivider.Parent = Sidebar

local BrandHeader = Instance.new("Frame")
BrandHeader.Name = "BrandHeader"
BrandHeader.Size = UDim2.new(1, 0, 0, 68)
BrandHeader.BackgroundTransparency = 1
BrandHeader.ZIndex = 6
BrandHeader.Parent = Sidebar

local Badge = Instance.new("Frame")
Badge.Name = "HubBadge"
Badge.Size = UDim2.fromOffset(36, 36)
Badge.Position = UDim2.fromOffset(16, 16)
Badge.BackgroundColor3 = HasmordTheme.BgSurface
Badge.ZIndex = 7
Badge.Parent = BrandHeader
addCorner(Badge, 9)
addStroke(Badge, HasmordTheme.AccentPrimary, 1.2, 0.25)

local BadgeText = Instance.new("TextLabel")
BadgeText.Size = UDim2.fromScale(1, 1)
BadgeText.BackgroundTransparency = 1
BadgeText.Font = Enum.Font.GothamBlack
BadgeText.Text = "HR"
BadgeText.TextColor3 = HasmordTheme.AccentPrimary
BadgeText.TextSize = 14
BadgeText.ZIndex = 8
BadgeText.Parent = Badge
Refs.Title = BadgeText

local BrandTitle = Instance.new("TextLabel")
BrandTitle.Name = "BrandTitle"
BrandTitle.Position = UDim2.fromOffset(60, 15)
BrandTitle.Size = UDim2.new(1, -68, 0, 20)
BrandTitle.BackgroundTransparency = 1
BrandTitle.Font = Enum.Font.GothamBold
BrandTitle.Text = "HasmordRBX_HUB"
BrandTitle.TextColor3 = HasmordTheme.TextPrimary
BrandTitle.TextSize = 13.5
BrandTitle.TextXAlignment = Enum.TextXAlignment.Left
BrandTitle.ZIndex = 7
BrandTitle.Parent = BrandHeader

local BrandSub = Instance.new("TextLabel")
BrandSub.Name = "BrandSub"
BrandSub.Position = UDim2.fromOffset(60, 35)
BrandSub.Size = UDim2.new(1, -68, 0, 16)
BrandSub.BackgroundTransparency = 1
BrandSub.Font = Enum.Font.GothamMedium
BrandSub.Text = "WUKASHI EDITION • " .. Config.Version
BrandSub.TextColor3 = HasmordTheme.AccentCombat
BrandSub.TextSize = 10
BrandSub.TextXAlignment = Enum.TextXAlignment.Left
BrandSub.ZIndex = 7
BrandSub.Parent = BrandHeader

local NavContainer = Instance.new("Frame")
NavContainer.Name = "NavContainer"
NavContainer.Position = UDim2.fromOffset(10, 78)
NavContainer.Size = UDim2.new(1, -20, 1, -132)
NavContainer.BackgroundTransparency = 1
NavContainer.ZIndex = 6
NavContainer.Parent = Sidebar

local NavList = Instance.new("UIListLayout")
NavList.Padding = UDim.new(0, 6)
NavList.SortOrder = Enum.SortOrder.LayoutOrder
NavList.Parent = NavContainer

local ActivePill = Instance.new("Frame")
ActivePill.Name = "ActivePill"
ActivePill.Size = UDim2.new(1, 0, 0, 38)
ActivePill.Position = UDim2.fromOffset(0, 0)
ActivePill.BackgroundColor3 = HasmordTheme.BgSurface
ActivePill.BorderSizePixel = 0
ActivePill.ZIndex = 6
ActivePill.Parent = NavContainer
addCorner(ActivePill, 9)
addStroke(ActivePill, HasmordTheme.StrokeSubtle, 1, 0.2)

local PillBar = Instance.new("Frame")
PillBar.Name = "AccentIndicator"
PillBar.Size = UDim2.fromOffset(3, 18)
PillBar.Position = UDim2.new(0, 0, 0.5, -9)
PillBar.BackgroundColor3 = HasmordTheme.AccentPrimary
PillBar.BorderSizePixel = 0
PillBar.ZIndex = 7
PillBar.Parent = ActivePill
addCorner(PillBar, 999)

local SidebarFooter = Instance.new("Frame")
SidebarFooter.Name = "SidebarFooter"
SidebarFooter.AnchorPoint = Vector2.new(0, 1)
SidebarFooter.Position = UDim2.new(0, 0, 1, 0)
SidebarFooter.Size = UDim2.new(1, 0, 0, 46)
SidebarFooter.BackgroundTransparency = 1
SidebarFooter.ZIndex = 6
SidebarFooter.Parent = Sidebar
Refs.Footer = SidebarFooter

local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.fromOffset(8, 8)
StatusDot.Position = UDim2.fromOffset(26, 19)
StatusDot.BackgroundColor3 = HasmordTheme.AccentSuccess
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 7
StatusDot.Parent = SidebarFooter
addCorner(StatusDot, 999)

Refs.StatusLabel = Instance.new("TextLabel")
Refs.StatusLabel.Position = UDim2.fromOffset(40, 13)
Refs.StatusLabel.Size = UDim2.new(1, -48, 0, 20)
Refs.StatusLabel.BackgroundTransparency = 1
Refs.StatusLabel.Font = Enum.Font.GothamMedium
Refs.StatusLabel.Text = "Hazır"
Refs.StatusLabel.TextColor3 = HasmordTheme.TextSecondary
Refs.StatusLabel.TextSize = 11
Refs.StatusLabel.TextTruncate = Enum.TextTruncate.AtEnd
Refs.StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
Refs.StatusLabel.ZIndex = 7
Refs.StatusLabel.Parent = SidebarFooter

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Position = UDim2.fromOffset(SIDEBAR_WIDTH, 2)
TopBar.Size = UDim2.new(1, -SIDEBAR_WIDTH, 0, 52)
TopBar.BackgroundColor3 = HasmordTheme.BgMain
TopBar.BackgroundTransparency = 0.25
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 5
TopBar.Parent = MainFrame

local TopDivider = Instance.new("Frame")
TopDivider.Size = UDim2.new(1, 0, 0, 1)
TopDivider.Position = UDim2.new(0, 0, 1, -1)
TopDivider.BackgroundColor3 = HasmordTheme.StrokeSubtle
TopDivider.BorderSizePixel = 0
TopDivider.ZIndex = 6
TopDivider.Parent = TopBar

local PageTitle = Instance.new("TextLabel")
PageTitle.Name = "PageTitle"
PageTitle.Position = UDim2.fromOffset(20, 4)
PageTitle.Size = UDim2.new(0.65, 0, 0, 22)
PageTitle.BackgroundTransparency = 1
PageTitle.Font = Enum.Font.GothamBold
PageTitle.Text = "Oyuncu"
PageTitle.TextColor3 = HasmordTheme.TextPrimary
PageTitle.TextSize = 15
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.ZIndex = 6
PageTitle.Parent = TopBar

Refs.SubTitle = Instance.new("TextLabel")
Refs.SubTitle.Name = "SubTitle"
Refs.SubTitle.Position = UDim2.fromOffset(20, 26)
Refs.SubTitle.Size = UDim2.new(0.72, 0, 0, 16)
Refs.SubTitle.BackgroundTransparency = 1
Refs.SubTitle.Font = Enum.Font.Gotham
Refs.SubTitle.Text = L("SubTitle")
Refs.SubTitle.TextColor3 = HasmordTheme.TextMuted
Refs.SubTitle.TextSize = 10
Refs.SubTitle.TextXAlignment = Enum.TextXAlignment.Left
Refs.SubTitle.TextTruncate = Enum.TextTruncate.AtEnd
Refs.SubTitle.ZIndex = 6
Refs.SubTitle.Parent = TopBar

local KeybindHint = Instance.new("TextLabel")
KeybindHint.Name = "KeybindHint"
KeybindHint.AnchorPoint = Vector2.new(1, 0.5)
KeybindHint.Position = UDim2.new(1, -64, 0.5, 0)
KeybindHint.Size = UDim2.fromOffset(116, 24)
KeybindHint.BackgroundColor3 = HasmordTheme.BgSurface
KeybindHint.Font = Enum.Font.GothamMedium
KeybindHint.Text = "[RightShift / RCtrl]"
KeybindHint.TextColor3 = HasmordTheme.TextMuted
KeybindHint.TextSize = 10
KeybindHint.ZIndex = 6
KeybindHint.Parent = TopBar
addCorner(KeybindHint, 6)
addStroke(KeybindHint, HasmordTheme.StrokeSubtle, 1, 0.3)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.AnchorPoint = Vector2.new(1, 0.5)
CloseBtn.Position = UDim2.new(1, -16, 0.5, 0)
CloseBtn.Size = UDim2.fromOffset(30, 30)
CloseBtn.BackgroundColor3 = HasmordTheme.BgSurface
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "×"
CloseBtn.TextColor3 = HasmordTheme.TextSecondary
CloseBtn.TextSize = 18
CloseBtn.AutoButtonColor = false
CloseBtn.ZIndex = 6
CloseBtn.Parent = TopBar
addCorner(CloseBtn, 8)
addStroke(CloseBtn, HasmordTheme.StrokeSubtle, 1, 0.25)

trackConn(CloseBtn.MouseEnter:Connect(function()
	tween(CloseBtn, Motion.Quick, {
		BackgroundColor3 = Color3.fromRGB(153, 27, 27),
		TextColor3 = HasmordTheme.TextPrimary,
	})
end))
trackConn(CloseBtn.MouseLeave:Connect(function()
	tween(CloseBtn, Motion.Quick, {
		BackgroundColor3 = HasmordTheme.BgSurface,
		TextColor3 = HasmordTheme.TextSecondary,
	})
end))

local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Position = UDim2.fromOffset(SIDEBAR_WIDTH, 55)
ContentArea.Size = UDim2.new(1, -SIDEBAR_WIDTH, 1, -55)
ContentArea.BackgroundTransparency = 1
ContentArea.ClipsDescendants = true
ContentArea.ZIndex = 4
ContentArea.Parent = MainFrame

local function hCard(parent, pos, size, strokeColor)
	local f = Instance.new("Frame")
	f.Position = pos
	f.Size = size
	f.BackgroundColor3 = HasmordTheme.BgSurface
	f.BackgroundTransparency = 0.12
	f.BorderSizePixel = 0
	f.ZIndex = 6
	f.Parent = parent
	addCorner(f, 10)
	addStroke(f, strokeColor or HasmordTheme.StrokeSubtle, 1, 0.25)
	return f
end

local function hBox(parent, placeholder, pos, size)
	local b = Instance.new("TextBox")
	b.PlaceholderText = placeholder or ""
	b.Text = ""
	b.Position = pos
	b.Size = size
	b.BackgroundColor3 = HasmordTheme.BgInput
	b.TextColor3 = HasmordTheme.TextPrimary
	b.PlaceholderColor3 = HasmordTheme.TextMuted
	b.Font = Enum.Font.Gotham
	b.TextSize = 11
	b.ClearTextOnFocus = false
	b.BorderSizePixel = 0
	b.TextXAlignment = Enum.TextXAlignment.Left
	b.ClipsDescendants = true
	b.ZIndex = 7
	b.Parent = parent
	addCorner(b, 7)
	addPadding(b, 0, 0, 8, 8)
	addStroke(b, HasmordTheme.StrokeSubtle, 1, 0.25)
	return b
end

local function hBtn(parent, text, pos, size, isPrimary, isCombat)
	local b = Instance.new("TextButton")
	b.Text = text or ""
	b.Position = pos
	b.Size = size
	b.BackgroundColor3 = isPrimary and (isCombat and HasmordTheme.AccentCombat or HasmordTheme.AccentPrimary) or HasmordTheme.BgSurfaceHover
	b.TextColor3 = isPrimary and HasmordTheme.BgMain or HasmordTheme.TextPrimary
	b.Font = Enum.Font.GothamBold
	b.TextSize = 10.5
	b.AutoButtonColor = false
	b.BorderSizePixel = 0
	b.ZIndex = 7
	b.Parent = parent
	addCorner(b, 8)
	addStroke(b, isCombat and HasmordTheme.AccentCombat or HasmordTheme.StrokeSubtle, 1, 0.3)

	trackConn(b.MouseEnter:Connect(function()
		tween(b, Motion.Quick, {BackgroundTransparency = 0.15})
	end))
	trackConn(b.MouseLeave:Connect(function()
		tween(b, Motion.Quick, {BackgroundTransparency = 0})
	end))
	return b
end

local function hLabel(parent, text, pos, size, font, textSize, color, xAlign)
	local l = Instance.new("TextLabel")
	l.Text = text or ""
	l.Position = pos
	l.Size = size
	l.BackgroundTransparency = 1
	l.Font = font or Enum.Font.Gotham
	l.TextSize = textSize or 10.5
	l.TextColor3 = color or HasmordTheme.TextSecondary
	l.TextXAlignment = xAlign or Enum.TextXAlignment.Left
	l.ZIndex = 7
	l.Parent = parent
	return l
end

local Pages = {}
local NavButtons = {}
local ActiveTabName = nil
local isSwitching = false

local tabMap = {
	{id = "scan",   label = "Oyuncu",  order = 1},
	{id = "scroll", label = "Scroll",  order = 2},
	{id = "auto",   label = "Oto",     order = 3},
	{id = "custom", label = "Ayar",    order = 4},
}

for _, td in ipairs(tabMap) do
	local page = Instance.new("Frame")
	page.Name = td.id .. "_Page"
	page.Size = UDim2.fromScale(1, 1)
	page.Position = UDim2.fromOffset(0, 0)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.Visible = false
	page.ZIndex = 5
	page.Parent = ContentArea
	Pages[td.id] = page
end
Refs.Pages = Pages

local refreshPlayerListUI
local refreshChestListUI
local refreshScrollUI

local function selectTabById(tabId)
	if not Pages[tabId] then return end
	local prevId = ActiveTabName
	ActiveTabName = tabId
	State.ActiveTab = tabId
	playOneShotSound("TabSwitch")

	local titleText = "Oyuncu"
	for _, td in ipairs(tabMap) do
		if td.id == tabId then titleText = td.label break end
	end
	PageTitle.Text = titleText

	local targetBtn = NavButtons[tabId]
	if targetBtn then
		local targetY = targetBtn.AbsolutePosition.Y - NavContainer.AbsolutePosition.Y
		tween(ActivePill, Motion.Pill, {
			Position = UDim2.fromOffset(0, math.max(0, targetY)),
		})
	end

	for k, btn in pairs(NavButtons) do
		local lbl = btn:FindFirstChild("Label")
		local dot = btn:FindFirstChild("Dot")
		local selected = (k == tabId)
		if lbl then
			tween(lbl, Motion.Snappy, {
				TextColor3 = selected and HasmordTheme.TextPrimary or HasmordTheme.TextSecondary,
			})
		end
		if dot then
			tween(dot, Motion.Snappy, {
				BackgroundColor3 = selected and (k == "auto" and HasmordTheme.AccentCombat or HasmordTheme.AccentPrimary) or HasmordTheme.TextMuted,
				Size = selected and UDim2.fromOffset(6, 6) or UDim2.fromOffset(5, 5),
			})
		end
	end

	if prevId and prevId ~= tabId and Pages[prevId] then
		local oldP = Pages[prevId]
		tween(oldP, Motion.Snappy, {Position = UDim2.fromOffset(0, -12)})
		task.delay(0.16, function()
			if ActiveTabName ~= prevId then oldP.Visible = false end
		end)
	end

	local newP = Pages[tabId]
	newP.Position = UDim2.fromOffset(0, 14)
	newP.Visible = true
	tween(newP, Motion.Smooth, {Position = UDim2.fromOffset(0, 0)})

	if tabId == "scan" then
		if refreshPlayerListUI then refreshPlayerListUI(true) end
		if refreshWhitelistUI then refreshWhitelistUI() end
	elseif tabId == "scroll" then
		if refreshScrollUI then refreshScrollUI() end
		if refreshChestListUI then refreshChestListUI() end
	end
end

for _, td in ipairs(tabMap) do
	local btn = Instance.new("TextButton")
	btn.Name = td.id .. "_Nav"
	btn.LayoutOrder = td.order
	btn.Size = UDim2.new(1, 0, 0, 38)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.ZIndex = 8
	btn.Parent = NavContainer

	local dot = Instance.new("Frame")
	dot.Name = "Dot"
	dot.AnchorPoint = Vector2.new(0, 0.5)
	dot.Position = UDim2.fromOffset(14, 0.5)
	dot.Size = UDim2.fromOffset(5, 5)
	dot.BackgroundColor3 = HasmordTheme.TextMuted
	dot.BorderSizePixel = 0
	dot.ZIndex = 9
	dot.Parent = btn
	addCorner(dot, 999)

	local label = Instance.new("TextLabel")
	label.Name = "Label"
	label.Position = UDim2.fromOffset(28, 0)
	label.Size = UDim2.new(1, -34, 1, 0)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamSemibold
	label.Text = td.label
	label.TextColor3 = HasmordTheme.TextSecondary
	label.TextSize = 13
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.ZIndex = 9
	label.Parent = btn

	trackConn(btn.MouseEnter:Connect(function()
		if ActiveTabName ~= td.id then
			tween(label, Motion.Quick, {TextColor3 = HasmordTheme.TextPrimary})
			tween(btn, Motion.Quick, {Position = UDim2.fromOffset(3, 0)})
		end
	end))
	trackConn(btn.MouseLeave:Connect(function()
		tween(btn, Motion.Quick, {Position = UDim2.fromOffset(0, 0)})
		if ActiveTabName ~= td.id then
			tween(label, Motion.Quick, {TextColor3 = HasmordTheme.TextSecondary})
		end
	end))
	trackConn(btn.MouseButton1Click:Connect(function()
		selectTabById(td.id)
	end))

	NavButtons[td.id] = btn
end

-------------------------------------------------------------------------
-- 1) OYUNCU TAB
-------------------------------------------------------------------------
do
	local p = Pages["scan"]
	Refs.TargetIdBox = hBox(p, L("TargetIdPh"), UDim2.fromOffset(14, 10), UDim2.new(0.62, -16, 0, 28))
	Refs.FindJoinBtn = hBtn(p, L("FindJoinBtn"), UDim2.new(0.62, 2, 0, 10), UDim2.new(0.38, -16, 0, 28), true, false)

	Refs.NearestCard = hBtn(p, "  " .. L("NearestEmpty"), UDim2.fromOffset(14, 44), UDim2.new(1, -28, 0, 28), false, false)
	Refs.NearestCard.TextXAlignment = Enum.TextXAlignment.Left
	Refs.NearestCard.TextTruncate = Enum.TextTruncate.AtEnd

	Refs.ScanSearchBox = hBox(p, L("ScanSearchPh"), UDim2.fromOffset(14, 78), UDim2.new(0.66, -16, 0, 26))
	Refs.ScanRefreshBtn = hBtn(p, L("ScanRefreshBtn"), UDim2.new(0.66, 2, 0, 78), UDim2.new(0.34, -16, 0, 26), false, false)

	local detail = hCard(p, UDim2.fromOffset(14, 110), UDim2.new(0.56, -18, 0, 232), HasmordTheme.StrokeSubtle)
	Refs.DetailCard = detail

	Refs.DetailNameLabel = hLabel(detail, L("SelectPlayer"), UDim2.fromOffset(10, 6), UDim2.new(1, -20, 0, 18), Enum.Font.GothamBlack, 11, HasmordTheme.AccentPrimary)
	Refs.DetailNameLabel.TextTruncate = Enum.TextTruncate.AtEnd

	Refs.DetailRoleMetaLabel = hLabel(detail, L("RoleMetaEmpty"), UDim2.fromOffset(10, 24), UDim2.new(1, -20, 0, 16), Enum.Font.GothamBold, 9.5, HasmordTheme.TextSecondary)
	Refs.DetailRoleMetaLabel.TextTruncate = Enum.TextTruncate.AtEnd

	Refs.DetailJinLabel = hLabel(detail, L("JinEmpty"), UDim2.fromOffset(10, 41), UDim2.new(1, -20, 0, 16), Enum.Font.GothamBold, 9.5, HasmordTheme.AccentCombat)
	Refs.DetailJinLabel.TextTruncate = Enum.TextTruncate.AtEnd

	Refs.DetailEyesLabel = hLabel(detail, L("EyesEmpty"), UDim2.fromOffset(10, 58), UDim2.new(1, -20, 0, 16), Enum.Font.GothamBold, 9.5, HasmordTheme.TextPrimary)
	Refs.DetailEyesLabel.TextTruncate = Enum.TextTruncate.AtEnd

	Refs.DetailStatsLabel = hLabel(detail, L("StatsEmpty"), UDim2.fromOffset(10, 76), UDim2.new(1, -20, 0, 28), Enum.Font.GothamBold, 9.5, HasmordTheme.AccentPrimary)
	Refs.DetailStatsLabel.TextWrapped = true

	Refs.DetailInvLabel = hLabel(detail, L("InvEmpty"), UDim2.fromOffset(10, 106), UDim2.new(1, -20, 0, 24), Enum.Font.Gotham, 9.5, HasmordTheme.TextSecondary)
	Refs.DetailInvLabel.TextWrapped = true

	Refs.DetailRyoLabel = hLabel(detail, L("RyoEmpty"), UDim2.fromOffset(10, 130), UDim2.new(1, -20, 0, 15), Enum.Font.GothamBold, 9.5, HasmordTheme.TextPrimary)
	Refs.DetailRyoLabel.TextTruncate = Enum.TextTruncate.AtEnd

	Refs.EspBtn = hBtn(detail, L("EspSingleOff"), UDim2.fromOffset(10, 148), UDim2.new(0.32, -6, 0, 22), true, false)
	Refs.EspBtn.TextSize = 9.5
	Refs.EspAllBtn = hBtn(detail, L("EspAllOff"), UDim2.new(0.34, 0, 0, 148), UDim2.new(0.33, -6, 0, 22), false, false)
	Refs.EspAllBtn.TextSize = 9.5
	Refs.TpPlayerBtn = hBtn(detail, "TP Seçili", UDim2.new(0.68, 0, 0, 148), UDim2.new(0.32, -10, 0, 22), false, true)
	Refs.TpPlayerBtn.TextSize = 9.5

	Refs.SpectateBtn = hBtn(detail, L("SpectateOff"), UDim2.fromOffset(10, 174), UDim2.new(0.49, -12, 0, 22), false, false)
	Refs.SpectateBtn.TextSize = 9.5
	Refs.WhitelistSelBtn = hBtn(detail, L("WhitelistAdd"), UDim2.new(0.51, 2, 0, 174), UDim2.new(0.49, -12, 0, 22), false, false)
	Refs.WhitelistSelBtn.TextSize = 9.5

	Refs.WhitelistInputBox = hBox(detail, L("WhitelistInputPh"), UDim2.fromOffset(10, 201), UDim2.new(0.70, -12, 0, 20))
	Refs.WhitelistInputBox.TextSize = 9
	Refs.WhitelistAddBtn = hBtn(detail, L("WhitelistToggleBtn"), UDim2.new(0.70, 2, 0, 201), UDim2.new(0.30, -12, 0, 20), true, false)
	Refs.WhitelistAddBtn.TextSize = 9

	Refs.ScanScroll = Instance.new("ScrollingFrame")
	Refs.ScanScroll.Position = UDim2.new(0.56, 4, 0, 110)
	Refs.ScanScroll.Size = UDim2.new(0.44, -18, 0, 232)
	Refs.ScanScroll.BackgroundColor3 = HasmordTheme.BgSurface
	Refs.ScanScroll.BackgroundTransparency = 0.2
	Refs.ScanScroll.BorderSizePixel = 0
	Refs.ScanScroll.ScrollBarThickness = 3
	Refs.ScanScroll.ScrollBarImageColor3 = HasmordTheme.AccentPrimary
	Refs.ScanScroll.CanvasSize = UDim2.fromOffset(0, 0)
	Refs.ScanScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Refs.ScanScroll.ZIndex = 6
	Refs.ScanScroll.Parent = p
	addCorner(Refs.ScanScroll, 10)
	addStroke(Refs.ScanScroll, HasmordTheme.StrokeSubtle, 1, 0.25)
	addPadding(Refs.ScanScroll, 6, 6, 6, 6)
	new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, Refs.ScanScroll)

	Refs.WhitelistStrip = Instance.new("ScrollingFrame")
	Refs.WhitelistStrip.Position = UDim2.fromOffset(14, 348)
	Refs.WhitelistStrip.Size = UDim2.new(1, -28, 1, -358)
	Refs.WhitelistStrip.BackgroundColor3 = HasmordTheme.BgSurface
	Refs.WhitelistStrip.BackgroundTransparency = 0.2
	Refs.WhitelistStrip.BorderSizePixel = 0
	Refs.WhitelistStrip.ScrollBarThickness = 2
	Refs.WhitelistStrip.ScrollBarImageColor3 = HasmordTheme.AccentPrimary
	Refs.WhitelistStrip.CanvasSize = UDim2.fromOffset(0, 0)
	Refs.WhitelistStrip.AutomaticCanvasSize = Enum.AutomaticSize.X
	Refs.WhitelistStrip.ScrollingDirection = Enum.ScrollingDirection.X
	Refs.WhitelistStrip.ZIndex = 6
	Refs.WhitelistStrip.Parent = p
	addCorner(Refs.WhitelistStrip, 8)
	addStroke(Refs.WhitelistStrip, HasmordTheme.StrokeSubtle, 1, 0.25)
	new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 5),
		VerticalAlignment = Enum.VerticalAlignment.Center,
	}, Refs.WhitelistStrip)
	addPadding(Refs.WhitelistStrip, 0, 0, 8, 8)
end

-------------------------------------------------------------------------
-- 2) SCROLL TAB
-------------------------------------------------------------------------
do
	local p = Pages["scroll"]

	local cfgCard = hCard(p, UDim2.fromOffset(14, 10), UDim2.new(0.47, -16, 0, 210), HasmordTheme.StrokeSubtle)
	Refs.ScrollCfgBox = hBox(cfgCard, "Config / [...] / URL", UDim2.fromOffset(8, 8), UDim2.new(1, -16, 0, 24))
	Refs.ScrollCreateBtn = hBtn(cfgCard, "Create / Import", UDim2.fromOffset(8, 36), UDim2.new(0.49, -10, 0, 22), true, false)
	Refs.ScrollShareBtn = hBtn(cfgCard, "Copy Code", UDim2.new(0.51, 2, 0, 36), UDim2.new(0.49, -10, 0, 22), false, false)

	Refs.ScrollCfgScroll = Instance.new("ScrollingFrame")
	Refs.ScrollCfgScroll.Position = UDim2.fromOffset(8, 63)
	Refs.ScrollCfgScroll.Size = UDim2.new(1, -16, 1, -71)
	Refs.ScrollCfgScroll.BackgroundTransparency = 1
	Refs.ScrollCfgScroll.BorderSizePixel = 0
	Refs.ScrollCfgScroll.ScrollBarThickness = 2
	Refs.ScrollCfgScroll.ScrollBarImageColor3 = HasmordTheme.AccentPrimary
	Refs.ScrollCfgScroll.CanvasSize = UDim2.fromOffset(0, 0)
	Refs.ScrollCfgScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Refs.ScrollCfgScroll.ZIndex = 7
	Refs.ScrollCfgScroll.Parent = cfgCard
	new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, Refs.ScrollCfgScroll)

	Refs.ScrollLocNameBox = hBox(p, "Konum / Location (K)", UDim2.fromOffset(14, 226), UDim2.new(0.29, -8, 0, 26))
	Refs.ScrollSaveBtn = hBtn(p, "Save Pos (K)", UDim2.new(0.31, 0, 0, 226), UDim2.new(0.16, -6, 0, 26), true, false)

	Refs.ScrollActiveInfoLabel = hLabel(p, "", UDim2.fromOffset(16, 256), UDim2.new(0.46, -16, 0, 16), Enum.Font.GothamBold, 9.5, HasmordTheme.AccentPrimary)
	Refs.ScrollActiveInfoLabel.TextTruncate = Enum.TextTruncate.AtEnd

	Refs.ScrollLocScroll = Instance.new("ScrollingFrame")
	Refs.ScrollLocScroll.Position = UDim2.fromOffset(14, 274)
	Refs.ScrollLocScroll.Size = UDim2.new(0.47, -16, 1, -284)
	Refs.ScrollLocScroll.BackgroundColor3 = HasmordTheme.BgSurface
	Refs.ScrollLocScroll.BackgroundTransparency = 0.2
	Refs.ScrollLocScroll.BorderSizePixel = 0
	Refs.ScrollLocScroll.ScrollBarThickness = 3
	Refs.ScrollLocScroll.ScrollBarImageColor3 = HasmordTheme.AccentPrimary
	Refs.ScrollLocScroll.CanvasSize = UDim2.fromOffset(0, 0)
	Refs.ScrollLocScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Refs.ScrollLocScroll.ZIndex = 6
	Refs.ScrollLocScroll.Parent = p
	addCorner(Refs.ScrollLocScroll, 10)
	addStroke(Refs.ScrollLocScroll, HasmordTheme.StrokeSubtle, 1, 0.25)
	addPadding(Refs.ScrollLocScroll, 6, 6, 6, 6)
	new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, Refs.ScrollLocScroll)

	local chestCard = hCard(p, UDim2.new(0.53, 2, 0, 10), UDim2.new(0.47, -16, 1, -20), HasmordTheme.AccentCombat)
	Refs.ChestCard = chestCard

	Refs.ChestScanBtn = hBtn(chestCard, string.format(L("ChestScanBtn"), 0), UDim2.fromOffset(8, 8), UDim2.new(1, -16, 0, 22), false, true)
	Refs.LockedPartBox = hBox(chestCard, "Hedef Part (örn: MistLockedChest)", UDim2.fromOffset(8, 34), UDim2.new(0.70, -10, 0, 22))
	Refs.LockedPartBox.Text = State.SelectedLockedPartName
	Refs.SetLockedPartBtn = hBtn(chestCard, "Part Seç", UDim2.new(0.70, 2, 0, 34), UDim2.new(0.30, -10, 0, 22), true, true)

	Refs.ChestSearchBox = hBox(chestCard, L("ChestSearchPh"), UDim2.fromOffset(8, 60), UDim2.new(1, -16, 0, 22))
	Refs.ChestTpNearestBtn = hBtn(chestCard, L("ChestTpNearest"), UDim2.fromOffset(8, 86), UDim2.new(0.49, -10, 0, 24), true, true)
	Refs.ChestAutoBtn = hBtn(chestCard, L("ChestAutoOff"), UDim2.new(0.51, 2, 0, 86), UDim2.new(0.49, -10, 0, 24), false, true)

	Refs.ChestScroll = Instance.new("ScrollingFrame")
	Refs.ChestScroll.Position = UDim2.fromOffset(8, 115)
	Refs.ChestScroll.Size = UDim2.new(1, -16, 1, -123)
	Refs.ChestScroll.BackgroundTransparency = 1
	Refs.ChestScroll.BorderSizePixel = 0
	Refs.ChestScroll.ScrollBarThickness = 2
	Refs.ChestScroll.ScrollBarImageColor3 = HasmordTheme.AccentCombat
	Refs.ChestScroll.CanvasSize = UDim2.fromOffset(0, 0)
	Refs.ChestScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Refs.ChestScroll.ZIndex = 7
	Refs.ChestScroll.Parent = chestCard
	new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, Refs.ChestScroll)
end

-------------------------------------------------------------------------
-- 3) OTO TAB (COMBAT, VILLAGE PRESETS, SERVER & UTILITIES)
-------------------------------------------------------------------------
do
	local p = Pages["auto"]
	Refs.TpBossBtn = hBtn(p, L("TpBoss"), UDim2.fromOffset(14, 10), UDim2.new(0.33, -6, 0, 30), true, true)
	Refs.HitBossBtn = hBtn(p, L("HitBoss"), UDim2.new(0.33, 2, 0, 10), UDim2.new(0.34, -8, 0, 30), false, true)
	Refs.OrbitStickBtn = hBtn(p, L("OrbitStickOn"), UDim2.new(0.67, 0, 0, 10), UDim2.new(0.33, -14, 0, 30), false, false)

	Refs.AutoBossBtn = hBtn(p, L("AutoBossOff"), UDim2.fromOffset(14, 45), UDim2.new(1, -28, 0, 30), false, true)

	Refs.RankBypassToggleBtn = hBtn(p, L("RankBypassOff"), UDim2.fromOffset(14, 80), UDim2.new(0.49, -16, 0, 30), false, false)
	Refs.RankTriggerBtn = hBtn(p, L("RankTriggerBtn"), UDim2.new(0.51, 2, 0, 80), UDim2.new(0.49, -16, 0, 30), true, false)

	Refs.EmptyServerBtn = hBtn(p, L("EmptyServer"), UDim2.fromOffset(14, 115), UDim2.new(0.49, -16, 0, 30), false, false)
	Refs.RejoinBtn = hBtn(p, L("RejoinBtn"), UDim2.new(0.51, 2, 0, 115), UDim2.new(0.49, -16, 0, 30), false, false)

	Refs.InstantResetBtn = hBtn(p, L("InstantResetBtn"), UDim2.fromOffset(14, 150), UDim2.new(0.49, -16, 0, 30), false, true)
	Refs.GiveAllTrollBtn = hBtn(p, L("GiveAll"), UDim2.new(0.51, 2, 0, 150), UDim2.new(0.49, -16, 0, 30), true, true)

	local villageCard = hCard(p, UDim2.fromOffset(14, 186), UDim2.new(1, -28, 0, 196), HasmordTheme.StrokeSubtle)
	Refs.VillageQuickTitle = hLabel(villageCard, "KÖY HIZLI IŞINLANMA & STAT PROFİLİ", UDim2.fromOffset(10, 6), UDim2.new(1, -20, 0, 16), Enum.Font.GothamBlack, 9.5, HasmordTheme.AccentPrimary)

	local villagesOrder = {"Leaf", "Sand", "Stone", "Cloud", "Rain", "Mist", "Snow", "Rogue", "Sound"}
	for i, vName in ipairs(villagesOrder) do
		local col = (i - 1) % 3
		local row = math.floor((i - 1) / 3)
		local vb = hBtn(
			villageCard,
			vName,
			UDim2.new(col * 0.333, col == 0 and 8 or 2, 0, 26 + row * 28),
			UDim2.new(0.333, -6, 0, 24),
			false,
			false
		)
		vb.TextSize = 9.5
		trackConn(vb.MouseButton1Click:Connect(function()
			playOneShotSound("MenuClick")
			State.CurrentVillage = vName
			State.VillageDetected = true
			local targetLocked = vName .. tostring(Config.LockedChestSuffix or "LockedChest")
			State.SelectedLockedPartName = targetLocked
			Config.SelectedLockedPartName = targetLocked
			if Refs.LockedPartBox then Refs.LockedPartBox.Text = targetLocked end
			local pos = Config.VillageCoords[vName]
			local root = getRoot()
			if root and typeof(pos) == "Vector3" then
				focusStreamingAtPos(pos)
				root.AssemblyLinearVelocity = Vector3.zero
				root.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
			end
			saveRuntimePrefs()
			if Refs.StatusLabel then
				Refs.StatusLabel.Text = string.format("Köy: %s | Hedef: %s", vName, targetLocked)
			end
		end))
	end

	Refs.StatFibreBox = hBox(villageCard, "Fibre", UDim2.fromOffset(8, 114), UDim2.new(0.24, -4, 0, 22))
	Refs.StatFibreBox.TextSize = 9
	Refs.StatSoulBox = hBox(villageCard, "Soul", UDim2.new(0.25, 0, 0, 114), UDim2.new(0.24, -4, 0, 22))
	Refs.StatSoulBox.TextSize = 9
	Refs.StatHearthBox = hBox(villageCard, "Hearth", UDim2.new(0.50, 0, 0, 114), UDim2.new(0.24, -4, 0, 22))
	Refs.StatHearthBox.TextSize = 9
	Refs.StatHasteBox = hBox(villageCard, "Haste", UDim2.new(0.75, 0, 0, 114), UDim2.new(0.25, -10, 0, 22))
	Refs.StatHasteBox.TextSize = 9

	Refs.SaveVillageStatBtn = hBtn(villageCard, "Aktif Köy Stat Profilini Kaydet & Uygula", UDim2.fromOffset(8, 142), UDim2.new(1, -16, 0, 24), true, false)
	Refs.SaveVillageStatBtn.TextSize = 9.5

	Refs.ThreatSummaryLabel = hLabel(villageCard, "Son Uyarı Kaydı: Henüz tehdit algılanmadı.", UDim2.fromOffset(10, 170), UDim2.new(1, -20, 0, 20), Enum.Font.Gotham, 9, HasmordTheme.TextMuted)
	Refs.ThreatSummaryLabel.TextTruncate = Enum.TextTruncate.AtEnd
end

-------------------------------------------------------------------------
-- 4) AYAR TAB
-------------------------------------------------------------------------
do
	local p = Pages["custom"]
	Refs.StreamerModeBtn = hBtn(p, L("StreamerOff"), UDim2.fromOffset(14, 10), UDim2.new(0.49, -16, 0, 28), true, false)
	Refs.RadarToggleBtn = hBtn(p, L("RadarOn"), UDim2.new(0.51, 2, 0, 10), UDim2.new(0.25, -4, 0, 28), false, true)
	Refs.RadarMenuBtn = hBtn(p, L("RadarMenuOff"), UDim2.new(0.76, 4, 0, 10), UDim2.new(0.24, -18, 0, 28), false, false)

	Refs.RadarMenuCard = hCard(p, UDim2.fromOffset(14, 44), UDim2.new(1, -28, 0, 66), HasmordTheme.AccentCombat)
	Refs.RadarMenuCard.Visible = false
	Refs.RadarMenuInfo = hLabel(Refs.RadarMenuCard, L("RadarMenuInfo"), UDim2.fromOffset(10, 4), UDim2.new(1, -20, 0, 24), Enum.Font.GothamBold, 9.5, HasmordTheme.TextSecondary)
	Refs.RadarMenuInfo.TextWrapped = true
	Refs.RadarSilenceBtn = hBtn(Refs.RadarMenuCard, L("RadarSilence"), UDim2.fromOffset(10, 32), UDim2.new(0.49, -12, 0, 26), false, false)
	Refs.RadarResetAckBtn = hBtn(Refs.RadarMenuCard, L("RadarResetAck"), UDim2.new(0.51, 2, 0, 32), UDim2.new(0.49, -12, 0, 26), true, true)

	Refs.CustomBodyScroll = Instance.new("ScrollingFrame")
	Refs.CustomBodyScroll.Position = UDim2.fromOffset(14, 44)
	Refs.CustomBodyScroll.Size = UDim2.new(1, -28, 1, -52)
	Refs.CustomBodyScroll.BackgroundTransparency = 1
	Refs.CustomBodyScroll.BorderSizePixel = 0
	Refs.CustomBodyScroll.ScrollBarThickness = 3
	Refs.CustomBodyScroll.ScrollBarImageColor3 = HasmordTheme.AccentPrimary
	Refs.CustomBodyScroll.CanvasSize = UDim2.fromOffset(0, 650)
	Refs.CustomBodyScroll.ZIndex = 6
	Refs.CustomBodyScroll.Parent = p

	Refs.WebhookBox = hBox(Refs.CustomBodyScroll, L("WebhookPh"), UDim2.fromOffset(0, 0), UDim2.new(0.72, -4, 0, 28))
	Refs.WebhookSaveBtn = hBtn(Refs.CustomBodyScroll, L("WebhookSaveBtn"), UDim2.new(0.72, 2, 0, 0), UDim2.new(0.28, -2, 0, 28), true, false)

	Refs.AutoExecBtn = hBtn(Refs.CustomBodyScroll, L("AutoExecOn"), UDim2.fromOffset(0, 34), UDim2.new(0.49, -3, 0, 28), false, false)
	Refs.AutoLoadBtn = hBtn(Refs.CustomBodyScroll, L("AutoLoadOn"), UDim2.new(0.51, 3, 0, 34), UDim2.new(0.49, -3, 0, 28), false, false)

	Refs.NoFallBtn = hBtn(Refs.CustomBodyScroll, L("NoFallOff"), UDim2.fromOffset(0, 68), UDim2.new(0.33, -4, 0, 28), false, false)
	Refs.AntiAfkBtn = hBtn(Refs.CustomBodyScroll, L("AntiAfkOn"), UDim2.new(0.33, 2, 0, 68), UDim2.new(0.33, -4, 0, 28), false, false)
	Refs.ChestTpKeyBtn = hBtn(Refs.CustomBodyScroll, string.format(L("ChestKeyPrefix"), getChestTpKeyLabel()), UDim2.new(0.66, 2, 0, 68), UDim2.new(0.34, -2, 0, 28), false, true)
	Refs.ChestTpKeyBtn.TextSize = 9.5

	Refs.PotatoBtn = hBtn(Refs.CustomBodyScroll, L("PotatoOff"), UDim2.fromOffset(0, 102), UDim2.new(0.33, -4, 0, 28), false, false)
	Refs.OptModeBtn = hBtn(Refs.CustomBodyScroll, L("OptOff"), UDim2.new(0.33, 2, 0, 102), UDim2.new(0.34, -4, 0, 28), false, false)
	Refs.VoiceToggleBtn = hBtn(Refs.CustomBodyScroll, L("VoiceOn"), UDim2.new(0.67, 2, 0, 102), UDim2.new(0.33, -2, 0, 28), false, false)

	Refs.ThemeRow = Instance.new("Frame")
	Refs.ThemeRow.Position = UDim2.fromOffset(0, 136)
	Refs.ThemeRow.Size = UDim2.new(1, 0, 0, 28)
	Refs.ThemeRow.BackgroundTransparency = 1
	Refs.ThemeRow.ZIndex = 7
	Refs.ThemeRow.Parent = Refs.CustomBodyScroll
	Refs.ThemeButtons = {}
	local themeNames = {"Gold", "Sakura", "Cyan", "Crimson"}
	for idx, tName in ipairs(themeNames) do
		local b = hBtn(Refs.ThemeRow, tName, UDim2.new((idx - 1) * 0.253, 0, 0, 0), UDim2.new(0.24, 0, 1, 0), false, false)
		b.BackgroundColor3 = Palettes[tName].Accent
		b.TextColor3 = Palettes[tName].Dark
		Refs.ThemeButtons[tName] = b
	end

	Refs.ScaleDownBtn = hBtn(Refs.CustomBodyScroll, L("ScaleDown"), UDim2.fromOffset(0, 170), UDim2.new(0.49, -3, 0, 26), false, false)
	Refs.ScaleUpBtn = hBtn(Refs.CustomBodyScroll, L("ScaleUp"), UDim2.new(0.51, 3, 0, 170), UDim2.new(0.49, -3, 0, 26), false, false)
	Refs.CornerCycleBtn = hBtn(Refs.CustomBodyScroll, string.format(L("CornerStyle"), getCornerLabel()), UDim2.fromOffset(0, 202), UDim2.new(0.49, -3, 0, 26), false, false)
	Refs.ResetPosBtn = hBtn(Refs.CustomBodyScroll, L("ResetPos"), UDim2.new(0.51, 3, 0, 202), UDim2.new(0.49, -3, 0, 26), false, false)

	local uiCard = hCard(Refs.CustomBodyScroll, UDim2.fromOffset(0, 234), UDim2.new(1, 0, 0, 148), HasmordTheme.StrokeSubtle)
	Refs.FontCycleBtn = hBtn(uiCard, "", UDim2.fromOffset(8, 8), UDim2.new(1, -16, 0, 24), false, false)
	Refs.KeybindCycleBtn = hBtn(uiCard, "", UDim2.fromOffset(8, 36), UDim2.new(0.52, -10, 0, 24), false, false)
	Refs.LogoToggleBtnCfg = hBtn(uiCard, "", UDim2.new(0.52, 2, 0, 36), UDim2.new(0.48, -10, 0, 24), true, false)

	Refs.TextHexBox = hBox(uiCard, "Yazı Rengi HEX (#F2E8CD)", UDim2.fromOffset(8, 64), UDim2.new(0.49, -10, 0, 22))
	Refs.TextHexBox.Text = Config.CustomTextHex
	Refs.AccentHexBox = hBox(uiCard, "Vurgu HEX (#D4AF37)", UDim2.new(0.51, 2, 0, 64), UDim2.new(0.49, -10, 0, 22))
	Refs.AccentHexBox.Text = Config.CustomAccentHex

	Refs.LogoIdBox = hBox(uiCard, "Logo AssetId (rbxassetid://...)", UDim2.fromOffset(8, 90), UDim2.new(0.70, -10, 0, 22))
	Refs.LogoIdBox.Text = Config.LogoImageId
	Refs.ApplyCustomColorsBtn = hBtn(uiCard, "Uygula", UDim2.new(0.70, 2, 0, 90), UDim2.new(0.30, -10, 0, 22), true, false)

	Refs.CustomSizeLabel = hLabel(uiCard, "", UDim2.fromOffset(8, 116), UDim2.new(1, -16, 0, 24), Enum.Font.GothamBold, 9.5, HasmordTheme.TextMuted)

	local jsonCard = hCard(Refs.CustomBodyScroll, UDim2.fromOffset(0, 388), UDim2.new(1, 0, 0, 140), HasmordTheme.StrokeSubtle)
	Refs.JsonMenuBox = hBox(jsonCard, "JSON Menü Ayarı yapıştır veya düzenle...", UDim2.fromOffset(8, 8), UDim2.new(1, -16, 0, 92))
	Refs.JsonMenuBox.Font = Enum.Font.Code
	Refs.JsonMenuBox.TextSize = 9
	Refs.JsonMenuBox.MultiLine = true
	Refs.JsonMenuBox.TextWrapped = true
	Refs.JsonMenuBox.TextYAlignment = Enum.TextYAlignment.Top

	Refs.JsonExportBtn = hBtn(jsonCard, "JSON Dışa Aktar", UDim2.fromOffset(8, 106), UDim2.new(0.49, -10, 0, 26), false, false)
	Refs.JsonImportSaveBtn = hBtn(jsonCard, "JSON Uygula & Kaydet", UDim2.new(0.51, 2, 0, 106), UDim2.new(0.49, -10, 0, 26), true, false)
end

-------------------------------------------------------------------------
-- LOGO ROZETLERİNİ BAĞLAMA & SENKRONİZE ETME
-------------------------------------------------------------------------
local function syncAllHasmordLogos()
	local visibleState = State.LogoVisible and true or false
	local targets = {
		{parent = Refs.PerfBadge, size = UDim2.fromOffset(18, 18), pos = UDim2.new(0, 5, 0.5, -9), z = 18, tr = 0, name = "PerfLogoBadge"},
		{parent = Refs.ChestFarmHeader, size = UDim2.fromOffset(16, 16), pos = UDim2.new(0, 6, 0.5, -8), z = 21, tr = 0, name = "ChestLogoBadge"},
		{parent = Refs.AlertBanner, size = UDim2.fromOffset(16, 16), pos = UDim2.new(0, 8, 0, 4), z = 24, tr = 0, name = "RadarHeaderLogoBadge"},
		{parent = Refs.Footer, size = UDim2.fromOffset(14, 14), pos = UDim2.new(0, 8, 0.5, -7), z = 8, tr = 0, name = "FooterLogoBadge"},
	}
	for _, item in ipairs(targets) do
		if item.parent then
			local logo = attachHasmordLogo(item.parent, item.size, item.pos, item.z, item.tr, item.name)
			if logo then
				logo.Visible = visibleState
			end
		end
	end
end

-------------------------------------------------------------------------
-- UI REFRESH & STATE SYNC FUNCTIONS
-------------------------------------------------------------------------
local function syncWhitelistButtonState()
	if not Refs.WhitelistSelBtn then return end
	local wlActive = State.SelectedPlayer and isPlayerWhitelisted(State.SelectedPlayer) or false
	Refs.WhitelistSelBtn.Text = wlActive and L("WhitelistRemove") or L("WhitelistAdd")
	Refs.WhitelistSelBtn.BackgroundColor3 = wlActive and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.WhitelistSelBtn.TextColor3 = wlActive and HasmordTheme.BgMain or HasmordTheme.TextPrimary
end

refreshWhitelistUI = function()
	if not Refs.WhitelistStrip then return end
	clearScrollChildren(Refs.WhitelistStrip)

	local shownKeys = {}
	for mapKey, entry in pairs(State.Whitelist) do
		if type(entry) == "table" then
			local uniqueToken = tostring(entry.UserId or entry.Name or mapKey)
			if not shownKeys[uniqueToken] then
				shownKeys[uniqueToken] = true
				local chip = hBtn(Refs.WhitelistStrip, "WL: " .. tostring(entry.Label or entry.Name or mapKey) .. " ×", UDim2.fromOffset(0, 0), UDim2.fromOffset(118, 26), false, false)
				chip.TextSize = 9
				chip.TextTruncate = Enum.TextTruncate.AtEnd
				trackConn(chip.MouseButton1Click:Connect(function()
					playOneShotSound("MenuClick")
					if entry.UserId then State.Whitelist["id:" .. tostring(entry.UserId)] = nil end
					local nk = normalizeWhitelistKey(entry.Name)
					if nk ~= "" then State.Whitelist["name:" .. nk] = nil end
					State.Whitelist[mapKey] = nil
					saveWhitelist()
					syncWhitelistButtonState()
					refreshWhitelistUI()
					if Refs.StatusLabel then Refs.StatusLabel.Text = "Whitelist'ten çıkarıldı: " .. tostring(entry.Label or mapKey) end
				end))
			end
		end
	end

	if next(shownKeys) == nil then
		hLabel(Refs.WhitelistStrip, "Whitelist boş (Radar uyarısı filtreli)", UDim2.fromOffset(0, 0), UDim2.fromOffset(240, 26), Enum.Font.Gotham, 9.5, HasmordTheme.TextMuted)
	end
end

local function applyFontAndColorsToAllGui()
	local fEnum = resolveFontEnum(Config.MenuFontName)
	local customTextColor = parseHexColor(Config.CustomTextHex, HasmordTheme.TextPrimary)
	local customAccentColor = parseHexColor(Config.CustomAccentHex, HasmordTheme.AccentPrimary)

	for _, obj in ipairs(ScreenGui:GetDescendants()) do
		if (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) and obj ~= Refs.JsonMenuBox then
			pcall(function() obj.Font = fEnum end)
		end
	end
	if Refs.DetailNameLabel then Refs.DetailNameLabel.TextColor3 = customAccentColor end
	if Refs.TargetIdBox then Refs.TargetIdBox.TextColor3 = customTextColor end
	if Refs.ScanSearchBox then Refs.ScanSearchBox.TextColor3 = customTextColor end
	if Refs.CustomSizeLabel then
		local activeKey = ToggleKeyChoices[State.ToggleKeyIndex] and ToggleKeyChoices[State.ToggleKeyIndex].label or "RightControl"
		Refs.CustomSizeLabel.Text = string.format("Boyut: %.2f | Font: %s | Keybind: %s", State.Scale, tostring(Config.MenuFontName), activeKey)
	end
	syncAllHasmordLogos()
end

local function applyMenuCustomFromTable(tbl)
	if type(tbl) ~= "table" then return false end
	if type(tbl.MenuFontName) == "string" and trim(tbl.MenuFontName) ~= "" then
		Config.MenuFontName = trim(tbl.MenuFontName)
		for idx, item in ipairs(AvailableFonts) do
			if item.label:lower() == Config.MenuFontName:lower() then State.FontIdx = idx break end
		end
	end
	if type(tbl.CustomTextHex) == "string" then Config.CustomTextHex = trim(tbl.CustomTextHex) end
	if type(tbl.CustomAccentHex) == "string" then Config.CustomAccentHex = trim(tbl.CustomAccentHex) end
	if type(tbl.LogoImageId) == "string" and trim(tbl.LogoImageId) ~= "" then Config.LogoImageId = trim(tbl.LogoImageId) end
	if type(tbl.LogoToggleVisible) == "boolean" then State.LogoVisible = tbl.LogoToggleVisible end
	if type(tbl.Scale) == "number" then
		State.Scale = math.clamp(tbl.Scale, 0.55, 1.35)
		if Refs.UiScale then Refs.UiScale.Scale = State.Scale end
	end
	if type(tbl.CornerIdx) == "number" then
		State.CornerIdx = math.clamp(math.floor(tbl.CornerIdx), 1, #cornerStyles)
		local r = (cornerStyles[State.CornerIdx] or cornerStyles[2])[1]
		addCorner(MainFrame, r)
	end
	if type(tbl.ToggleKeyIndex) == "number" then
		State.ToggleKeyIndex = math.clamp(math.floor(tbl.ToggleKeyIndex), 1, #ToggleKeyChoices)
	end
	if type(tbl.ChestTpKeyIndex) == "number" then
		State.ChestTpKeyIndex = math.clamp(math.floor(tbl.ChestTpKeyIndex), 0, #ChestTpKeyChoices - 1)
		Config.ChestTpKeyIndex = State.ChestTpKeyIndex
	end
	if type(tbl.NoFallDamageEnabled) == "boolean" then
		State.NoFallDamageEnabled = tbl.NoFallDamageEnabled
		Config.NoFallDamageEnabled = tbl.NoFallDamageEnabled
	end
	if type(tbl.AntiAfkEnabled) == "boolean" then
		State.AntiAfkEnabled = tbl.AntiAfkEnabled
		Config.AntiAfkEnabled = tbl.AntiAfkEnabled
	end
	if type(tbl.SmartCombatStick) == "boolean" then
		State.SmartCombatStick = tbl.SmartCombatStick
		Config.SmartCombatStick = tbl.SmartCombatStick
	end
	if type(tbl.Visible) == "boolean" then
		State.Visible = tbl.Visible
		MainFrame.Visible = State.Visible
	end
	if Refs.TextHexBox then Refs.TextHexBox.Text = Config.CustomTextHex end
	if Refs.AccentHexBox then Refs.AccentHexBox.Text = Config.CustomAccentHex end
	if Refs.LogoIdBox then Refs.LogoIdBox.Text = Config.LogoImageId end
	return true
end

local function loadMenuCustomJson()
	if not canScrollFile then return false end
	local readOk, raw = safeFileRead(menuJsonConfigPath)
	if not readOk then return false end
	local decOk, tbl = safeJsonDecode(raw)
	if not decOk then return false end
	local applyOk = pcall(function() applyMenuCustomFromTable(tbl) end)
	if applyOk and Refs.JsonMenuBox then Refs.JsonMenuBox.Text = raw end
	return applyOk
end

local function selectPlayerInfo(info)
	State.SelectedPlayer = info
	if not info then
		Refs.DetailNameLabel.Text = L("SelectPlayer")
		Refs.DetailRoleMetaLabel.Text = L("RoleMetaEmpty")
		Refs.DetailJinLabel.Text = L("JinEmpty")
		Refs.DetailEyesLabel.Text = L("EyesEmpty")
		Refs.DetailStatsLabel.Text = L("StatsEmpty")
		Refs.DetailInvLabel.Text = L("InvEmpty")
		Refs.DetailRyoLabel.Text = L("RyoEmpty")
		Refs.EspBtn.Text = L("EspSingleOff")
		syncSpectateButtonText()
		syncWhitelistButtonState()
		return
	end
	local _, _, hpStr, chakraStr = getLiveHealthAndChakra(info.Player)
	local dTxt = info.Distance and string.format(" (%.0fm)", info.Distance) or ""
	local wlTag = isPlayerWhitelisted(info) and " [WL]" or ""
	Refs.DetailNameLabel.Text = string.format("%s (@%s)%s%s", info.DisplayName, info.Name, dTxt, wlTag)
	Refs.DetailRoleMetaLabel.Text = string.format("Title: %s | Rank: %s | Köy: %s", info.Title, info.Rank, info.Village)
	Refs.DetailJinLabel.Text = string.format("Jinchuriki: %s", info.JinSummary)
	Refs.DetailEyesLabel.Text = string.format("Sol Göz: %s | Sağ Göz: %s", info.LeftEye, info.RightEye)
	Refs.DetailStatsLabel.Text = string.format("Can: %s | Chakra: %s\nFibre: %s | Soul: %s | Hearth: %s | Haste: %s", hpStr, chakraStr, info.Fibre, info.Soul, info.Hearth, info.Haste)
	Refs.DetailInvLabel.Text = "Inventory: " .. tostring(info.Inventory)
	Refs.DetailRyoLabel.Text = "Klan: " .. tostring(info.Clan) .. " | Ryo: " .. tostring(info.Ryo)
	Refs.EspBtn.Text = ((State.ActiveEspTarget == info.Player) and not State.EspAllEnabled) and L("EspSingleOn") or L("EspSingleOff")
	syncSpectateButtonText()
	syncWhitelistButtonState()
end

local function updateNearestPlayerUI(list)
	if not Refs.NearestCard then return end
	local nearest = (list and list[1]) or State.NearestPlayerInfo
	State.NearestPlayerInfo = nearest
	if not nearest or not nearest.Player or not nearest.Player.Parent then
		Refs.NearestCard.Text = "  " .. L("NearestEmpty")
		return
	end
	local _, _, hpStr, chakraStr = getLiveHealthAndChakra(nearest.Player)
	local dTxt = nearest.Distance and string.format("%.0fm", nearest.Distance) or "?m"
	Refs.NearestCard.Text = string.format("  En Yakın: %s (%s) • %s/%s • Can:%s Ch:%s", nearest.Name, dTxt, nearest.Clan, nearest.Village, hpStr, chakraStr)
end

refreshPlayerListUI = function(forceFresh)
	if not Refs.ScanScroll then return end
	local all = scanPlayers(forceFresh)
	State.CachedPlayers = all
	updateNearestPlayerUI(all)
	local q = trim(Refs.ScanSearchBox and Refs.ScanSearchBox.Text or ""):lower()
	clearScrollChildren(Refs.ScanScroll)
	local shown = 0
	for _, info in ipairs(all) do
		local hay = table.concat({info.Name, info.DisplayName, info.Clan, info.Village, info.Title, info.Rank, info.LeftEye, info.RightEye, info.JinSummary, info.Fibre, info.Soul, info.Hearth, info.Haste, info.Inventory}, " "):lower()
		if q == "" or hay:find(q, 1, true) then
			shown += 1
			local dTxt = info.Distance and string.format(" [%.0fm]", info.Distance) or ""
			local wlTxt = isPlayerWhitelisted(info) and " [WL]" or ""
			local isSel = (State.SelectedPlayer and State.SelectedPlayer.Player == info.Player)
			local row = hBtn(Refs.ScanScroll, string.format("%s%s%s • %s • %s", info.Name, dTxt, wlTxt, info.Clan, info.Village), UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 26), isSel, false)
			row.TextXAlignment = Enum.TextXAlignment.Left
			row.TextTruncate = Enum.TextTruncate.AtEnd
			trackConn(row.MouseButton1Click:Connect(function()
				playOneShotSound("MenuClick")
				selectPlayerInfo(info)
				refreshPlayerListUI(false)
			end))
		end
	end
	if shown == 0 then
		hLabel(Refs.ScanScroll, "Eşleşen oyuncu bulunamadı.", UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 26), Enum.Font.Gotham, 10, HasmordTheme.TextMuted, Enum.TextXAlignment.Center)
	end
end

local function refreshAnbuJinPanel()
	if not Refs.AnbuScroll or not Refs.AnbuTitleLabel then return end
	local matches = {}
	for _, info in ipairs(State.CachedPlayers) do
		if info.IsAnbu or info.IsJinchuriki or info.IsKage then table.insert(matches, info) end
	end
	Refs.AnbuTitleLabel.Text = string.format("ANBU & JINCHURIKI (%d)", #matches)
	clearScrollChildren(Refs.AnbuScroll)
	if #matches == 0 then
		hLabel(Refs.AnbuScroll, L("NoAnbuJin"), UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 24), Enum.Font.Gotham, 9, HasmordTheme.TextMuted)
		return
	end
	for _, info in ipairs(matches) do
		local tag = info.IsJinchuriki and info.JinBeast or (info.IsKage and "KAGE" or "ANBU")
		local dTxt = info.Distance and string.format(" [%.0fm]", info.Distance) or ""
		local btn = hBtn(Refs.AnbuScroll, string.format("%s [%s]%s", info.Name, tag, dTxt), UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 24), false, true)
		btn.TextSize = 9
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.TextTruncate = Enum.TextTruncate.AtEnd
		trackConn(btn.MouseButton1Click:Connect(function()
			playOneShotSound("MenuClick")
			selectPlayerInfo(info)
			startSpectate(info)
		end))
	end
end

refreshChestListUI = function()
	if not Refs.ChestScroll then return end
	local filtered, q = {}, getChestQuery()
	for _, ch in ipairs(State.ChestList) do
		if isExactChestModelName(ch.Name) and chestMatchesQuery(ch, q) and isWithinMaxChestRange(ch.Pos)
			and not hasOtherPlayerNearChest(ch.Pos, Config.ChestSafePlayerRadius) then
			table.insert(filtered, ch)
		end
	end
	local count = #filtered
	local targetPartName = getSelectedLockedPartTargetName()
	if Refs.ChestScanBtn then Refs.ChestScanBtn.Text = string.format(L("ChestScanBtn"), count) end
	if Refs.ChestSearchBox then Refs.ChestSearchBox.PlaceholderText = L("ChestSearchPh") end
	if Refs.ChestTpNearestBtn then Refs.ChestTpNearestBtn.Text = L("ChestTpNearest") end
	if Refs.LockedPartBox and Refs.LockedPartBox.Text == "" then
		Refs.LockedPartBox.Text = targetPartName
	end
	if Refs.ChestAutoBtn then
		Refs.ChestAutoBtn.Text = State.ChestAutoTp and string.format("Oto -> %s", targetPartName) or L("ChestAutoOff")
		Refs.ChestAutoBtn.BackgroundColor3 = State.ChestAutoTp and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
		Refs.ChestAutoBtn.TextColor3 = State.ChestAutoTp and HasmordTheme.BgMain or HasmordTheme.TextPrimary
	end
	clearScrollChildren(Refs.ChestScroll)
	if count == 0 then
		hLabel(Refs.ChestScroll, L("NoChestFound") .. string.format(" (M:%d Pr:%d)", State.ChestScanStats.Parts, State.ChestScanStats.Prompts), UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 28), Enum.Font.Gotham, 9.5, HasmordTheme.TextMuted)
		return
	end
	for i, ch in ipairs(filtered) do
		local distTxt = ch.Distance and string.format(" [%.0fm]", ch.Distance) or ""
		local itemBtn = hBtn(Refs.ChestScroll, string.format("%d. %s%s", i, ch.Name, distTxt), UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 24), false, false)
		itemBtn.TextSize = 9.5
		itemBtn.TextXAlignment = Enum.TextXAlignment.Left
		itemBtn.TextTruncate = Enum.TextTruncate.AtEnd
		trackConn(itemBtn.MouseButton1Click:Connect(function()
			playOneShotSound("MenuClick")
			executeChestToSpotFlow(ch, ch.Name)
			scanWorldChests()
			refreshChestListUI()
		end))
	end
end

refreshScrollUI = function()
	clearScrollChildren(Refs.ScrollCfgScroll)
	for _, cfgName in ipairs(listScrollConfigs()) do
		local isCur = (cfgName == State.ScrollCurrentName)
		local cBtn = hBtn(Refs.ScrollCfgScroll, (isCur and "▶ " or "") .. cfgName, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 20), isCur, false)
		cBtn.TextSize = 9
		cBtn.TextXAlignment = Enum.TextXAlignment.Left
		trackConn(cBtn.MouseButton1Click:Connect(function()
			playOneShotSound("MenuClick")
			loadScrollConfig(cfgName)
			refreshScrollUI()
		end))
	end
	Refs.ScrollActiveInfoLabel.Text = "Aktif Config: " .. tostring(State.ScrollCurrentName or "Geçici") .. string.format(" (%d konum)", #State.ScrollList)
	clearScrollChildren(Refs.ScrollLocScroll)
	for idx, loc in ipairs(State.ScrollList) do
		local row = hCard(Refs.ScrollLocScroll, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 26), HasmordTheme.StrokeSubtle)
		local tpB = hBtn(row, string.format("%d. %s (%.0f, %.0f, %.0f)", idx, loc.Name, loc.Pos.X, loc.Pos.Y, loc.Pos.Z), UDim2.fromOffset(2, 2), UDim2.new(0.76, -4, 1, -4), false, false)
		tpB.TextSize = 9
		tpB.TextXAlignment = Enum.TextXAlignment.Left
		tpB.TextTruncate = Enum.TextTruncate.AtEnd
		trackConn(tpB.MouseButton1Click:Connect(function()
			playOneShotSound("MenuClick")
			teleportToScrollPos(loc.Pos)
		end))
		local delB = hBtn(row, "Sil", UDim2.new(0.76, 0, 0, 2), UDim2.new(0.24, -2, 1, -4), true, true)
		delB.TextSize = 9
		trackConn(delB.MouseButton1Click:Connect(function()
			playOneShotSound("MenuClick")
			table.remove(State.ScrollList, idx)
			saveCurrentScrollConfig()
			refreshScrollUI()
		end))
	end
end

local function syncVillageStatInputs()
	local v = State.CurrentVillage or "Mist"
	local prof = Config.VillageStatProfiles[v] or {Fibre = 0, Soul = 0, Hearth = 0, Haste = 0}
	if Refs.StatFibreBox then Refs.StatFibreBox.Text = tostring(prof.Fibre or 0) end
	if Refs.StatSoulBox then Refs.StatSoulBox.Text = tostring(prof.Soul or 0) end
	if Refs.StatHearthBox then Refs.StatHearthBox.Text = tostring(prof.Hearth or 0) end
	if Refs.StatHasteBox then Refs.StatHasteBox.Text = tostring(prof.Haste or 0) end
	if Refs.VillageQuickTitle then
		Refs.VillageQuickTitle.Text = string.format("KÖY IŞINLANMA & STAT PROFİLİ [%s]", tostring(v))
	end
end

local function refreshStaticTexts()
	local targetPart = getSelectedLockedPartTargetName()
	Refs.SubTitle.Text = string.format("%s • Hedef: %s", L("SubTitle"), targetPart)
	Refs.TargetIdBox.PlaceholderText = L("TargetIdPh")
	Refs.FindJoinBtn.Text = L("FindJoinBtn")
	Refs.ScanSearchBox.PlaceholderText = L("ScanSearchPh")
	Refs.ScanRefreshBtn.Text = L("ScanRefreshBtn")
	Refs.EspAllBtn.Text = State.EspAllEnabled and L("EspAllOn") or L("EspAllOff")
	Refs.EspAllBtn.BackgroundColor3 = State.EspAllEnabled and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.EspAllBtn.TextColor3 = State.EspAllEnabled and HasmordTheme.BgMain or HasmordTheme.TextPrimary
	if Refs.WhitelistInputBox then Refs.WhitelistInputBox.PlaceholderText = L("WhitelistInputPh") end
	if Refs.WhitelistAddBtn then Refs.WhitelistAddBtn.Text = L("WhitelistToggleBtn") end
	syncWhitelistButtonState()

	Refs.TpBossBtn.Text = L("TpBoss")
	Refs.HitBossBtn.Text = L("HitBoss")
	if Refs.OrbitStickBtn then
		Refs.OrbitStickBtn.Text = State.SmartCombatStick and L("OrbitStickOn") or L("OrbitStickOff")
		Refs.OrbitStickBtn.BackgroundColor3 = State.SmartCombatStick and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
		Refs.OrbitStickBtn.TextColor3 = State.SmartCombatStick and HasmordTheme.BgMain or HasmordTheme.TextPrimary
	end
	Refs.AutoBossBtn.Text = State.Boss and L("AutoBossOn") or L("AutoBossOff")
	Refs.AutoBossBtn.BackgroundColor3 = State.Boss and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.AutoBossBtn.TextColor3 = State.Boss and HasmordTheme.BgMain or HasmordTheme.TextPrimary

	Refs.RankBypassToggleBtn.Text = State.RankBypassEnabled and L("RankBypassOn") or L("RankBypassOff")
	Refs.RankBypassToggleBtn.BackgroundColor3 = State.RankBypassEnabled and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.RankBypassToggleBtn.TextColor3 = State.RankBypassEnabled and HasmordTheme.BgMain or HasmordTheme.TextPrimary
	Refs.RankTriggerBtn.Text = L("RankTriggerBtn")

	Refs.EmptyServerBtn.Text = L("EmptyServer")
	Refs.RejoinBtn.Text = L("RejoinBtn")
	Refs.InstantResetBtn.Text = L("InstantResetBtn")
	Refs.GiveAllTrollBtn.Text = L("GiveAll")

	if Refs.ThreatSummaryLabel then
		Refs.ThreatSummaryLabel.Text = State.ThreatLog[1] and ("Son Uyarı: " .. State.ThreatLog[1]) or "Son Uyarı Kaydı: Henüz tehdit algılanmadı."
	end
	syncVillageStatInputs()

	Refs.StreamerModeBtn.Text = State.StreamerMode and L("StreamerOn") or L("StreamerOff")
	Refs.StreamerModeBtn.BackgroundColor3 = State.StreamerMode and HasmordTheme.AccentSuccess or HasmordTheme.AccentPrimary
	Refs.StreamerModeBtn.TextColor3 = HasmordTheme.BgMain

	Refs.RadarToggleBtn.Text = State.RadarAlertEnabled and L("RadarOn") or L("RadarOff")
	Refs.RadarToggleBtn.BackgroundColor3 = State.RadarAlertEnabled and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.RadarToggleBtn.TextColor3 = State.RadarAlertEnabled and HasmordTheme.BgMain or HasmordTheme.TextPrimary

	Refs.RadarMenuBtn.Text = State.RadarMenuOpen and L("RadarMenuOn") or L("RadarMenuOff")
	Refs.RadarMenuInfo.Text = L("RadarMenuInfo")
	Refs.RadarSilenceBtn.Text = L("RadarSilence")
	Refs.RadarResetAckBtn.Text = L("RadarResetAck")

	Refs.WebhookBox.PlaceholderText = L("WebhookPh")
	Refs.WebhookSaveBtn.Text = L("WebhookSaveBtn")
	Refs.AutoExecBtn.Text = State.AutoExecute and L("AutoExecOn") or L("AutoExecOff")
	Refs.AutoExecBtn.BackgroundColor3 = State.AutoExecute and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.AutoExecBtn.TextColor3 = State.AutoExecute and HasmordTheme.BgMain or HasmordTheme.TextPrimary

	Refs.AutoLoadBtn.Text = State.AutoLoad and L("AutoLoadOn") or L("AutoLoadOff")
	Refs.AutoLoadBtn.BackgroundColor3 = State.AutoLoad and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.AutoLoadBtn.TextColor3 = State.AutoLoad and HasmordTheme.BgMain or HasmordTheme.TextPrimary

	if Refs.NoFallBtn then
		Refs.NoFallBtn.Text = State.NoFallDamageEnabled and L("NoFallOn") or L("NoFallOff")
		Refs.NoFallBtn.BackgroundColor3 = State.NoFallDamageEnabled and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
		Refs.NoFallBtn.TextColor3 = State.NoFallDamageEnabled and HasmordTheme.BgMain or HasmordTheme.TextPrimary
	end

	if Refs.AntiAfkBtn then
		Refs.AntiAfkBtn.Text = State.AntiAfkEnabled and L("AntiAfkOn") or L("AntiAfkOff")
		Refs.AntiAfkBtn.BackgroundColor3 = State.AntiAfkEnabled and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
		Refs.AntiAfkBtn.TextColor3 = State.AntiAfkEnabled and HasmordTheme.BgMain or HasmordTheme.TextPrimary
	end

	if Refs.ChestTpKeyBtn then
		local kLbl = getChestTpKeyLabel()
		Refs.ChestTpKeyBtn.Text = string.format(L("ChestKeyPrefix"), kLbl)
	end

	Refs.PotatoBtn.Text = State.PotatoGraphics and L("PotatoOn") or L("PotatoOff")
	Refs.PotatoBtn.BackgroundColor3 = State.PotatoGraphics and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.PotatoBtn.TextColor3 = State.PotatoGraphics and HasmordTheme.BgMain or HasmordTheme.TextPrimary

	Refs.OptModeBtn.Text = State.OptimizeMode and L("OptOn") or L("OptOff")
	Refs.OptModeBtn.BackgroundColor3 = State.OptimizeMode and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.OptModeBtn.TextColor3 = State.OptimizeMode and HasmordTheme.BgMain or HasmordTheme.TextPrimary

	Refs.VoiceToggleBtn.Text = Config.VoiceEnabled and L("VoiceOn") or L("VoiceOff")
	Refs.VoiceToggleBtn.BackgroundColor3 = Config.VoiceEnabled and HasmordTheme.AccentSuccess or HasmordTheme.BgSurfaceHover
	Refs.VoiceToggleBtn.TextColor3 = Config.VoiceEnabled and HasmordTheme.BgMain or HasmordTheme.TextPrimary

	Refs.ScaleDownBtn.Text = L("ScaleDown")
	Refs.ScaleUpBtn.Text = L("ScaleUp")
	Refs.CornerCycleBtn.Text = string.format(L("CornerStyle"), getCornerLabel())
	Refs.ResetPosBtn.Text = L("ResetPos")
	Refs.AckAlertBtn.Text = L("AckBtn")

	local curKeyLabel = ToggleKeyChoices[State.ToggleKeyIndex] and ToggleKeyChoices[State.ToggleKeyIndex].label or "RightControl"
	if Refs.FontCycleBtn then Refs.FontCycleBtn.Text = "Yazı Stili (Font): " .. tostring(Config.MenuFontName) end
	if Refs.KeybindCycleBtn then Refs.KeybindCycleBtn.Text = "Aç/Kapa Tuşu: " .. curKeyLabel end
	if Refs.LogoToggleBtnCfg then
		Refs.LogoToggleBtnCfg.Text = State.LogoVisible and "Logo Overlay: AÇIK" or "Logo Overlay: KAPALI"
	end

	selectPlayerInfo(State.SelectedPlayer)
	refreshChestListUI()
	refreshWhitelistUI()
	applyFontAndColorsToAllGui()
end

-------------------------------------------------------------------------
-- WINDOW OPEN / CLOSE ANIMATION + DRAGGING + BUTTON WIRING
-------------------------------------------------------------------------
local fullSize = UDim2.fromOffset(FULL_W, FULL_H)

local function setMainMenuVisible(vis)
	if isSwitching then return end
	local wantOpen = vis and true or false
	if State.Visible == wantOpen and MainFrame.Visible == wantOpen then return end
	isSwitching = true
	State.Visible = wantOpen
	if wantOpen then
		MainFrame.Visible = true
		MainFrame.Size = UDim2.fromOffset(FULL_W - 30, 220)
		tween(MainFrame, Motion.Spring, {Size = fullSize})
		task.delay(0.26, function() isSwitching = false end)
	else
		tween(MainFrame, Motion.Snappy, {Size = UDim2.fromOffset(FULL_W - 30, 0)})
		task.delay(0.22, function()
			MainFrame.Visible = false
			isSwitching = false
		end)
	end
end

local function toggleAutoChestTpState()
	State.ChestAutoTp = not State.ChestAutoTp
	saveRuntimePrefs()
	syncChestFarmPanelVisibility()
	if State.ChestAutoTp then
		getMyVillage(true)
		local targetPart = getSelectedLockedPartTargetName()
		enableFullMapChestVisibility()
		setChestFarmStatus(string.format("[-> %s] chestModel farm başlatıldı...", targetPart))
	else
		restoreMapChestVisibility()
		restoreNormalFallStates()
		setChestFarmStatus(L("ChestFarmIdle"))
	end
	refreshStaticTexts()
end

do
	local dragging = false
	local dragStart = Vector2.zero
	local startPos = MainFrame.Position

	local function beginDrag(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = MainFrame.Position
		end
	end

	trackConn(TopBar.InputBegan:Connect(beginDrag))
	trackConn(BrandHeader.InputBegan:Connect(beginDrag))

	trackConn(UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			local targetPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			tween(MainFrame, Motion.Quick, {Position = targetPos})
		end
	end))

	trackConn(UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
end

trackConn(CloseBtn.MouseButton1Click:Connect(function() setMainMenuVisible(false) end))

trackConn(Refs.FindJoinBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local uid = tonumber(trim(Refs.TargetIdBox.Text))
	if not uid then Refs.StatusLabel.Text = "Geçerli bir UserId gir." return end
	syncQueueOnTeleport()
	local ok, _, placeId, jobId = pcall(function() return TeleportService:GetPlayerPlaceInstanceAsync(uid) end)
	if ok and placeId then
		registerIngamePlaceId(placeId)
		if jobId and jobId ~= "" then tryTeleportToInstance(placeId, jobId)
		else pcall(function() TeleportService:Teleport(placeId, lp) end) end
	else
		Refs.StatusLabel.Text = "Oyuncu aktif sunucuda bulunamadı veya gizli."
	end
end))

trackConn(Refs.NearestCard.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local list = scanPlayers(true)
	updateNearestPlayerUI(list)
	if list[1] then selectPlayerInfo(list[1]) togglePlayerEsp(list[1]) refreshStaticTexts() end
end))

trackConn(Refs.ScanRefreshBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	getMyVillage(true)
	refreshPlayerListUI(true)
	refreshAnbuJinPanel()
	refreshStaticTexts()
end))

trackConn(Refs.ScanSearchBox:GetPropertyChangedSignal("Text"):Connect(function() refreshPlayerListUI(false) end))
trackConn(Refs.EspBtn.MouseButton1Click:Connect(function() playOneShotSound("MenuClick") if State.SelectedPlayer then togglePlayerEsp(State.SelectedPlayer) refreshStaticTexts() end end))
trackConn(Refs.EspAllBtn.MouseButton1Click:Connect(function() playOneShotSound("MenuClick") toggleEspAll() refreshStaticTexts() end))
trackConn(Refs.TpPlayerBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	if State.SelectedPlayer and teleportToPlayer(State.SelectedPlayer) then
		Refs.StatusLabel.Text = "Işınlandı: " .. tostring(State.SelectedPlayer.Name)
	else
		Refs.StatusLabel.Text = "Oyuncu seç veya karakteri aktif değil."
	end
end))
trackConn(Refs.SpectateBtn.MouseButton1Click:Connect(function() playOneShotSound("MenuClick") if State.SelectedPlayer then toggleSpectate(State.SelectedPlayer) end end))

trackConn(Refs.WhitelistSelBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	if not State.SelectedPlayer then Refs.StatusLabel.Text = "Önce listeden bir oyuncu seç." return end
	local added = addOrToggleWhitelistByInfo(State.SelectedPlayer)
	selectPlayerInfo(State.SelectedPlayer)
	refreshPlayerListUI(false)
	Refs.StatusLabel.Text = added and ("Whitelist'e eklendi: " .. tostring(State.SelectedPlayer.Name))
		or ("Whitelist'ten çıkarıldı: " .. tostring(State.SelectedPlayer.Name))
end))

trackConn(Refs.WhitelistAddBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local _, msg = addOrToggleWhitelistByRawInput(Refs.WhitelistInputBox and Refs.WhitelistInputBox.Text or "")
	if Refs.WhitelistInputBox then Refs.WhitelistInputBox.Text = "" end
	selectPlayerInfo(State.SelectedPlayer)
	refreshPlayerListUI(false)
	Refs.StatusLabel.Text = tostring(msg)
end))

trackConn(Refs.SetLockedPartBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local chosen = trim(Refs.LockedPartBox and Refs.LockedPartBox.Text or "")
	if chosen == "" then chosen = "MistLockedChest" end
	State.SelectedLockedPartName = chosen
	Config.SelectedLockedPartName = chosen
	if Refs.LockedPartBox then Refs.LockedPartBox.Text = chosen end
	saveRuntimePrefs()
	refreshStaticTexts()
	Refs.StatusLabel.Text = "Hedef Locked Part seçildi: " .. chosen
end))

trackConn(Refs.ChestScanBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	task.spawn(function()
		loadFullMapBeforeAction(function(m) if Refs.StatusLabel then Refs.StatusLabel.Text = m end end)
		scanWorldChests()
		refreshChestListUI()
		Refs.StatusLabel.Text = string.format("chestModel: %d (Model:%d Prompt:%d)", #State.ChestList, State.ChestScanStats.Parts, State.ChestScanStats.Prompts)
	end)
end))
trackConn(Refs.ChestSearchBox:GetPropertyChangedSignal("Text"):Connect(function() refreshChestListUI() end))
trackConn(Refs.ChestTpNearestBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	task.spawn(function()
		loadFullMapBeforeAction(function(m) if Refs.StatusLabel then Refs.StatusLabel.Text = m end end)
		scanWorldChests()
		local q = getChestQuery()
		for _, ch in ipairs(State.ChestList) do
			if isExactChestModelName(ch.Name) and chestMatchesQuery(ch, q) and isWithinMaxChestRange(ch.Pos)
				and not hasOtherPlayerNearChest(ch.Pos, Config.ChestSafePlayerRadius) then
				executeChestToSpotFlow(ch, ch.Name)
				scanWorldChests()
				refreshChestListUI()
				return
			end
		end
		Refs.StatusLabel.Text = L("NoChestFound")
	end)
end))
trackConn(Refs.ChestAutoBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	toggleAutoChestTpState()
end))

trackConn(Refs.ScrollCreateBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local raw = trim(Refs.ScrollCfgBox.Text)
	local shared = parseScrollShare(raw)
	if shared then
		local nm = uniqueScrollConfigName("Shared")
		State.ScrollCurrentName = nm State.ScrollList = shared
		saveCurrentScrollConfig() saveLastScrollConfig(nm) refreshScrollUI()
		Refs.StatusLabel.Text = "Imported: " .. nm return
	end
	local nm = cleanScrollName(raw)
	if nm == "" then Refs.StatusLabel.Text = "Config adı veya JSON gir." return end
	if not scrollConfigExists(nm) then createScrollConfig(nm) end
	loadScrollConfig(nm) refreshScrollUI()
	Refs.StatusLabel.Text = "Config aktif: " .. nm
end))

trackConn(Refs.ScrollShareBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local code = serializeScrolls()
	if setclipboard then pcall(function() setclipboard(code) end) end
	if Refs.ScrollCfgBox then Refs.ScrollCfgBox.Text = code end
	Refs.StatusLabel.Text = "Scroll kodu kopyalandı!"
end))

trackConn(Refs.ScrollSaveBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local root = getRoot()
	if not root then return end
	if not State.ScrollCurrentName then
		local nm = uniqueScrollConfigName("Scroll")
		createScrollConfig(nm) State.ScrollCurrentName = nm saveLastScrollConfig(nm)
	end
	local name = trim(Refs.ScrollLocNameBox.Text)
	if name == "" then name = Config.ScrollAutoName .. " " .. tostring(#State.ScrollList + 1) end
	table.insert(State.ScrollList, {Name = name, Pos = root.Position})
	saveCurrentScrollConfig() refreshScrollUI()
	Refs.StatusLabel.Text = "Kaydedildi: " .. name
end))

trackConn(Refs.TpBossBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local t = nearestTarget(isAutoBoss) or nearestTarget(nil)
	if t then goToTarget(t) Refs.StatusLabel.Text = "Boss: " .. tostring(t.Model.Name)
	else Refs.StatusLabel.Text = "Boss/NPC bulunamadı." end
end))

trackConn(Refs.HitBossBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local t = nearestTarget(isAutoBoss) or nearestTarget(nil)
	if t then goToTarget(t) hitTarget(t) Refs.StatusLabel.Text = "Vuruş: " .. tostring(t.Model.Name)
	else Refs.StatusLabel.Text = "Hedef bulunamadı." end
end))

trackConn(Refs.OrbitStickBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.SmartCombatStick = not State.SmartCombatStick
	Config.SmartCombatStick = State.SmartCombatStick
	saveRuntimePrefs()
	refreshStaticTexts()
end))

trackConn(Refs.AutoBossBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.Boss = not State.Boss
	if State.Boss then State.NpcCache = getTargets() State.NpcCacheT = os.clock() end
	refreshStaticTexts()
end))

trackConn(Refs.SaveVillageStatBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local v = State.CurrentVillage or "Mist"
	Config.VillageStatProfiles[v] = {
		Fibre = tonumber(trim(Refs.StatFibreBox and Refs.StatFibreBox.Text or "0")) or 0,
		Soul = tonumber(trim(Refs.StatSoulBox and Refs.StatSoulBox.Text or "0")) or 0,
		Hearth = tonumber(trim(Refs.StatHearthBox and Refs.StatHearthBox.Text or "0")) or 0,
		Haste = tonumber(trim(Refs.StatHasteBox and Refs.StatHasteBox.Text or "0")) or 0,
	}
	local usedV, appliedCount, firedCount = loadVillageStatsForVillage(v, true)
	Refs.StatusLabel.Text = string.format("[%s] Stat profili kaydedildi (Stat:%d Remote:%d)", usedV, appliedCount, firedCount)
end))

trackConn(Refs.RankBypassToggleBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.RankBypassEnabled = not State.RankBypassEnabled
	if State.RankBypassEnabled then clearRankCooldownInstances() end
	refreshStaticTexts()
end))

trackConn(Refs.RankTriggerBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	local cleared, fired, curV, stApplied = triggerRankUpBypass()
	Refs.StatusLabel.Text = string.format("[%s] Stat:%d | CD:%d | Remote:%d", curV, stApplied, cleared, fired)
end))

trackConn(Refs.EmptyServerBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	task.spawn(function() hopToRandomServer(Refs.StatusLabel) end)
end))

trackConn(Refs.RejoinBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	task.spawn(function() rejoinCurrentServer(Refs.StatusLabel) end)
end))

trackConn(Refs.InstantResetBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	instantResetCharacter()
end))

trackConn(Refs.GiveAllTrollBtn.MouseButton1Click:Connect(function()
	playOneShotSound("TrollGiveAll", 2.4)
	task.spawn(function()
		local count, bp = 0, lp:FindFirstChildOfClass("Backpack")
		for _, svc in ipairs({ReplicatedStorage, workspace, Lighting}) do
			for _, d in ipairs(svc:GetDescendants()) do
				if d:IsA("Tool") and bp then
					pcall(function() local c = d:Clone() c.Parent = bp count += 1 end)
				elseif d:IsA("RemoteEvent") then
					local ln = d.Name:lower()
					if ln:find("give", 1, true) or ln:find("item", 1, true) or ln:find("tool", 1, true) or ln:find("weapon", 1, true) then
						pcall(function() d:FireServer("All") d:FireServer() count += 1 end)
					end
				end
			end
		end
		Refs.StatusLabel.Text = string.format("GiveAll tetiklendi (%d)", count)
	end)
end))

trackConn(Refs.StreamerModeBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.StreamerMode = not State.StreamerMode
	Config.StreamerMode = State.StreamerMode
	if State.StreamerMode then stopAlertLoop() Refs.AlertBanner.Visible = false end
	rebuildEspVisuals()
	refreshStaticTexts()
end))

trackConn(Refs.RadarToggleBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.RadarAlertEnabled = not State.RadarAlertEnabled
	Config.RadarAlertEnabled = State.RadarAlertEnabled
	if not State.RadarAlertEnabled then stopAlertLoop() Refs.AlertBanner.Visible = false end
	refreshStaticTexts()
end))

trackConn(Refs.RadarMenuBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.RadarMenuOpen = not State.RadarMenuOpen
	Refs.RadarMenuCard.Visible = State.RadarMenuOpen
	Refs.CustomBodyScroll.Position = State.RadarMenuOpen and UDim2.fromOffset(14, 114) or UDim2.fromOffset(14, 44)
	Refs.CustomBodyScroll.Size = State.RadarMenuOpen and UDim2.new(1, -28, 1, -122) or UDim2.new(1, -28, 1, -52)
	refreshStaticTexts()
end))

trackConn(Refs.RadarSilenceBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	stopAlertLoop()
	Refs.AlertBanner.Visible = false
	Refs.StatusLabel.Text = "Radar alarmı susturuldu."
end))

trackConn(Refs.RadarResetAckBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.DismissedAlertKey = ""
	State.LastAlertKey = ""
	Refs.StatusLabel.Text = "Radar uyarısı sıfırlandı."
end))

trackConn(Refs.WebhookSaveBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	Config.DiscordWebhookUrl = trim(Refs.WebhookBox.Text)
	saveRuntimePrefs()
	if Config.DiscordWebhookUrl == "" then Refs.StatusLabel.Text = "Webhook temizlendi." return end
	task.spawn(function()
		local ok = sendDiscordWebhookPayload({
			username = "Wukashi Hub • Chest Loot Logger",
			embeds = {{title = "Webhook Bağlantısı Aktif", description = "chestModel çıktıları bu kanala gönderilecek.", color = 13938487, timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")}},
		})
		Refs.StatusLabel.Text = ok and "Webhook kaydedildi ve test edildi!" or "Webhook testi başarısız (HTTP kontrol et)."
	end)
end))

trackConn(Refs.AutoExecBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.AutoExecute = not State.AutoExecute
	Config.AutoExecute = State.AutoExecute
	saveRuntimePrefs()
	syncQueueOnTeleport()
	refreshStaticTexts()
end))

trackConn(Refs.AutoLoadBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.AutoLoad = not State.AutoLoad
	Config.AutoLoad = State.AutoLoad
	saveRuntimePrefs()
	refreshStaticTexts()
end))

if Refs.NoFallBtn then
	trackConn(Refs.NoFallBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		State.NoFallDamageEnabled = not State.NoFallDamageEnabled
		Config.NoFallDamageEnabled = State.NoFallDamageEnabled
		if State.NoFallDamageEnabled then applyChestNoFallDamage() else restoreNormalFallStates() end
		saveRuntimePrefs()
		refreshStaticTexts()
	end))
end

if Refs.AntiAfkBtn then
	trackConn(Refs.AntiAfkBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		State.AntiAfkEnabled = not State.AntiAfkEnabled
		Config.AntiAfkEnabled = State.AntiAfkEnabled
		saveRuntimePrefs()
		refreshStaticTexts()
	end))
end

if Refs.ChestTpKeyBtn then
	trackConn(Refs.ChestTpKeyBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		State.ChestTpKeyIndex = ((State.ChestTpKeyIndex or 0) + 1) % #ChestTpKeyChoices
		Config.ChestTpKeyIndex = State.ChestTpKeyIndex
		saveRuntimePrefs()
		refreshStaticTexts()
	end))
end

trackConn(Refs.PotatoBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	task.spawn(function() setPotatoGraphics(not State.PotatoGraphics) refreshStaticTexts() end)
end))

trackConn(Refs.OptModeBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	setOptimizeMode(not State.OptimizeMode)
	refreshStaticTexts()
end))

trackConn(Refs.VoiceToggleBtn.MouseButton1Click:Connect(function()
	Config.VoiceEnabled = not Config.VoiceEnabled
	if not Config.VoiceEnabled then stopAlertLoop() end
	if Config.VoiceEnabled then playOneShotSound("MenuClick") end
	refreshStaticTexts()
end))

for tName, btn in pairs(Refs.ThemeButtons) do
	trackConn(btn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		local pal = Palettes[tName]
		if pal then
			State.ActivePalette = tName
			Config.CustomBgHex = colorToHex(pal.BgTop)
			Config.CustomPanelHex = colorToHex(pal.Panel2)
			Config.CustomAccentHex = colorToHex(pal.Accent)
			Config.CustomTextHex = colorToHex(pal.Text)
			if Refs.TextHexBox then Refs.TextHexBox.Text = Config.CustomTextHex end
			if Refs.AccentHexBox then Refs.AccentHexBox.Text = Config.CustomAccentHex end
			saveMenuCustomJson()
			refreshStaticTexts()
		end
	end))
end

trackConn(Refs.ScaleDownBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.Scale = math.clamp(State.Scale - 0.05, 0.55, 1.35)
	Refs.UiScale.Scale = State.Scale
	saveMenuCustomJson()
	refreshStaticTexts()
end))

trackConn(Refs.ScaleUpBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.Scale = math.clamp(State.Scale + 0.05, 0.55, 1.35)
	Refs.UiScale.Scale = State.Scale
	saveMenuCustomJson()
	refreshStaticTexts()
end))

trackConn(Refs.CornerCycleBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.CornerIdx = (State.CornerIdx % #cornerStyles) + 1
	local r = (cornerStyles[State.CornerIdx] or cornerStyles[2])[1]
	addCorner(MainFrame, r)
	saveMenuCustomJson()
	refreshStaticTexts()
end))

trackConn(Refs.ResetPosBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.Scale = 0.90
	Refs.UiScale.Scale = State.Scale
	MainFrame.Position = UDim2.fromScale(0.5, 0.5)
	Refs.PerfBadge.Position = UDim2.new(0.5, 0, 0, 108)
	Refs.AnbuPanel.Position = UDim2.fromOffset(14, 118)
	Refs.ChestFarmPanel.Position = UDim2.fromOffset(14, 306)
	saveMenuCustomJson()
	refreshStaticTexts()
end))

if Refs.FontCycleBtn then
	trackConn(Refs.FontCycleBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		State.FontIdx = (State.FontIdx % #AvailableFonts) + 1
		local chosen = AvailableFonts[State.FontIdx]
		if chosen then Config.MenuFontName = chosen.label end
		saveMenuCustomJson()
		refreshStaticTexts()
	end))
end

if Refs.KeybindCycleBtn then
	trackConn(Refs.KeybindCycleBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		State.ToggleKeyIndex = (State.ToggleKeyIndex % #ToggleKeyChoices) + 1
		saveMenuCustomJson()
		refreshStaticTexts()
	end))
end

if Refs.LogoToggleBtnCfg then
	trackConn(Refs.LogoToggleBtnCfg.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		State.LogoVisible = not State.LogoVisible
		Config.LogoToggleVisible = State.LogoVisible
		syncAllHasmordLogos()
		saveMenuCustomJson()
		refreshStaticTexts()
	end))
end

if Refs.ApplyCustomColorsBtn then
	trackConn(Refs.ApplyCustomColorsBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		if Refs.TextHexBox and trim(Refs.TextHexBox.Text) ~= "" then Config.CustomTextHex = trim(Refs.TextHexBox.Text) end
		if Refs.AccentHexBox and trim(Refs.AccentHexBox.Text) ~= "" then Config.CustomAccentHex = trim(Refs.AccentHexBox.Text) end
		if Refs.LogoIdBox and trim(Refs.LogoIdBox.Text) ~= "" then Config.LogoImageId = trim(Refs.LogoIdBox.Text) end
		saveMenuCustomJson()
		refreshStaticTexts()
		Refs.StatusLabel.Text = "Özel renk ve logo ayarları uygulandı!"
	end))
end

if Refs.JsonExportBtn then
	trackConn(Refs.JsonExportBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		local okEnc, jsonStr = safeJsonEncode(buildMenuCustomTable())
		if okEnc and Refs.JsonMenuBox then
			Refs.JsonMenuBox.Text = jsonStr
			if setclipboard then pcall(function() setclipboard(jsonStr) end) end
			Refs.StatusLabel.Text = "Menü JSON dışa aktarıldı ve kopyalandı!"
		end
	end))
end

if Refs.JsonImportSaveBtn then
	trackConn(Refs.JsonImportSaveBtn.MouseButton1Click:Connect(function()
		playOneShotSound("MenuClick")
		local rawJson = Refs.JsonMenuBox and Refs.JsonMenuBox.Text or ""
		local decOk, tbl = safeJsonDecode(rawJson)
		if not decOk then Refs.StatusLabel.Text = "Geçersiz JSON: " .. tostring(tbl) return end
		local applyOk = pcall(function() applyMenuCustomFromTable(tbl) end)
		if not applyOk then Refs.StatusLabel.Text = "JSON uygulanırken hata oluştu." return end
		local savedOk = saveMenuCustomJson(rawJson)
		refreshStaticTexts()
		Refs.StatusLabel.Text = savedOk and "JSON uygulandı ve kaydedildi!" or "JSON uygulandı (dosya yazılamadı)."
	end))
end

trackConn(Refs.AckAlertBtn.MouseButton1Click:Connect(function()
	playOneShotSound("MenuClick")
	State.DismissedAlertKey = State.LastAlertKey
	Refs.AlertBanner.Visible = false
	stopAlertLoop()
end))

-------------------------------------------------------------------------
-- ANTI-AFK, HOTKEYS & BACKGROUND LOOPS + CLEANUP API
-------------------------------------------------------------------------
trackConn(lp.Idled:Connect(function()
	if not State.AntiAfkEnabled then return end
	pcall(function()
		VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.RightShift, false, game)
		task.wait(0.05)
		VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.RightShift, false, game)
	end)
end))

trackConn(UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		setMainMenuVisible(not State.Visible)
		return
	end
	local activeToggle = ToggleKeyChoices[State.ToggleKeyIndex] and ToggleKeyChoices[State.ToggleKeyIndex].key
	if activeToggle and input.KeyCode == activeToggle then
		setMainMenuVisible(not State.Visible)
		return
	end
	for _, tk in ipairs(Config.ToggleKeys) do
		if input.KeyCode == tk then
			setMainMenuVisible(not State.Visible)
			return
		end
	end
	if input.KeyCode == Config.StreamerKey then
		State.StreamerMode = not State.StreamerMode
		Config.StreamerMode = State.StreamerMode
		if State.StreamerMode then stopAlertLoop() Refs.AlertBanner.Visible = false end
		rebuildEspVisuals()
		refreshStaticTexts()
	elseif input.KeyCode == Config.ScrollSaveKey then
		local root = getRoot()
		if root then
			if not State.ScrollCurrentName then
				local nm = uniqueScrollConfigName("Scroll")
				createScrollConfig(nm) State.ScrollCurrentName = nm saveLastScrollConfig(nm)
			end
			local name = trim(Refs.ScrollLocNameBox.Text)
			if name == "" then name = Config.ScrollAutoName .. " " .. tostring(#State.ScrollList + 1) end
			table.insert(State.ScrollList, {Name = name, Pos = root.Position})
			saveCurrentScrollConfig()
			if State.ActiveTab == "scroll" then refreshScrollUI() end
			Refs.StatusLabel.Text = "Kaydedildi: " .. name
		end
	elseif input.KeyCode == Config.QuickTpNearestKey then
		local list = scanPlayers(true)
		updateNearestPlayerUI(list)
		if list[1] and teleportToPlayer(list[1]) then
			selectPlayerInfo(list[1])
			Refs.StatusLabel.Text = "En yakına TP: " .. tostring(list[1].Name)
		end
	else
		local chestChoice = ChestTpKeyChoices[(State.ChestTpKeyIndex or 0) + 1]
		if chestChoice and chestChoice.key and input.KeyCode == chestChoice.key then
			toggleAutoChestTpState()
		end
	end
end))

-- FIX: RunService.Stepped yerine RenderStepped / Heartbeat güvenli FPS ve Spectate senkronizasyonu
local fpsFrames, fpsLast = 0, os.clock()
trackConn(RunService.RenderStepped:Connect(function()
	fpsFrames += 1
	local now = os.clock()
	if now - fpsLast >= 0.5 then
		local fps = math.floor((fpsFrames / (now - fpsLast)) + 0.5)
		fpsFrames, fpsLast = 0, now
		local pingMs = 0
		pcall(function()
			local item = StatsService and StatsService.Network and StatsService.Network.ServerStatsItem and StatsService.Network.ServerStatsItem["Data Ping"]
			if item and item.GetValue then pingMs = math.floor(item:GetValue() + 0.5) end
		end)
		local elapsedStr = formatElapsed(now - State.SessionStartClock)
		if Refs.PerfLabel then
			Refs.PerfLabel.Text = string.format("FPS: %d  |  Ping: %dms  |  Time: %s  |  Chests: %d", fps, pingMs, elapsedStr, State.ChestsCompletedSession)
		end
		if Refs.ChestFarmStatsLabel then
			local hours = math.max(1 / 3600, (now - State.SessionStartClock) / 3600)
			local cph = math.floor((State.ChestsCompletedSession / hours) + 0.5)
			local lph = math.floor((State.LootEventsSession / hours) + 0.5)
			Refs.ChestFarmStatsLabel.Text = string.format("Done: %d (%d/h) | Loot: %d (%d/h)", State.ChestsCompletedSession, cph, State.LootEventsSession, lph)
		end
	end

	if State.SpectatingPlayer then
		if not State.SpectatingPlayer.Parent then
			stopSpectate(true)
		else
			local subj = getSpectateSubject(State.SpectatingPlayer)
			local cam = workspace.CurrentCamera
			if subj and cam and cam.CameraSubject ~= subj then
				pcall(function() cam.CameraSubject = subj end)
			end
		end
	end
end))

task.spawn(function()
	while ScreenGui and ScreenGui.Parent do
		task.wait(Config.AlertCheckInterval)
		if not ScreenGui or not ScreenGui.Parent then break end
		local okLoop = pcall(function()
			local list = scanPlayers(false)
			State.CachedPlayers = list
			updateNearestPlayerUI(list)
			if State.ActiveTab == "scan" then refreshPlayerListUI(false) end
			refreshAnbuJinPanel()
			rebuildEspVisuals()

			local alerts, alertKeys = {}, {}
			for _, info in ipairs(list) do
				if not isPlayerWhitelisted(info) then
					local reasons = {}
					if info.IsStaff then table.insert(reasons, "STAFF") end
					if info.IsAnbu then table.insert(reasons, "ANBU") end
					if info.IsKage then table.insert(reasons, "KAGE") end
					if info.IsSoundVillage then table.insert(reasons, "SOUND") end
					if info.IsJinchuriki then table.insert(reasons, "JIN:" .. tostring(info.JinBeast)) end
					if #reasons > 0 then
						table.insert(alerts, info.Name .. " [" .. table.concat(reasons, ",") .. "]")
						table.insert(alertKeys, tostring(info.UserId or info.Name) .. ":" .. table.concat(reasons, ","))
					end
				end
			end

			table.sort(alertKeys)
			local combinedKey = table.concat(alertKeys, "|")
			if #alerts > 0 and State.RadarAlertEnabled and not State.StreamerMode then
				if combinedKey ~= State.LastAlertKey then
					State.ThreatsDetectedSession += #alerts
					pushThreatLog(table.concat(alerts, " | "))
					if Refs.ThreatSummaryLabel then
						Refs.ThreatSummaryLabel.Text = "Son Uyarı: " .. tostring(State.ThreatLog[1])
					end
				end
				State.LastAlertKey = combinedKey
				if combinedKey ~= State.DismissedAlertKey then
					Refs.AlertMainText.Text = "Dikkat: " .. table.concat(alerts, " | ")
					Refs.AlertBanner.Visible = true
					startAlertLoop()
				else
					Refs.AlertBanner.Visible = false
					stopAlertLoop()
				end
			else
				State.LastAlertKey = ""
				Refs.AlertBanner.Visible = false
				stopAlertLoop()
			end
		end)
		if not okLoop then task.wait(1) end
	end
end)

task.spawn(function()
	while ScreenGui and ScreenGui.Parent do
		task.wait(0.1)
		if not ScreenGui or not ScreenGui.Parent then break end
		if State.Boss then
			pcall(function()
				local t = nearestTarget(isAutoBoss) or nearestTarget(nil)
				if t then
					goToTarget(t)
					for _ = 1, Config.BurstHits do
						if not State.Boss or not isAliveHum(t) then break end
						hitTarget(t)
						if Config.HitDelay > 0 then task.wait(Config.HitDelay) end
					end
				end
			end)
			task.wait(Config.Interval)
		end
	end
end)

task.spawn(function()
	while ScreenGui and ScreenGui.Parent do
		task.wait(Config.AutoChestInterval)
		if not ScreenGui or not ScreenGui.Parent then break end
		if State.ChestAutoTp then
			local okStep = pcall(function()
				if not State.MapFullyLoaded then
					loadFullMapBeforeAction(function(msg) setChestFarmStatus(msg) end)
				end
				if not State.ChestAutoTp then return end

				local list = scanWorldChests()
				if #list > 0 then
					refreshChestListUI()
					for _, ch in ipairs(list) do
						if not State.ChestAutoTp then break end
						if isExactChestModelName(ch.Name) and isWithinMaxChestRange(ch.Pos)
							and not hasOtherPlayerNearChest(ch.Pos, Config.ChestSafePlayerRadius) then
							executeChestToSpotFlow(ch, ch.Name)
							break
						end
					end
				else
					local routeCount = #Config.ChestRouteCoords
					if routeCount > 0 then
						local idx = ((State.RouteIndex - 1) % routeCount) + 1
						local loc = Config.ChestRouteCoords[idx]
						State.RouteIndex = (idx % routeCount) + 1
						local locPos = Vector3.new(loc.x, loc.y, loc.z)
						focusStreamingAtPos(locPos)
						local root = getRoot()
						if root and isWithinMaxChestRange(locPos) then
							applyChestNoFallDamage()
							root.AssemblyLinearVelocity = Vector3.zero
							root.CFrame = CFrame.new(locPos + Vector3.new(0, 3.5, 0))
						end
						waitAtLocation(Config.RouteLocStayDelay, string.format("Rota [%s] bekleniyor", tostring(loc.n)))
					end
				end
			end)
			if not okStep then task.wait(0.5) end
		end
	end
end)

-------------------------------------------------------------------------
-- CLEANUP / DESTROY API & INITIALIZATION
-------------------------------------------------------------------------
local function destroyHub()
	State.Boss = false
	State.ChestAutoTp = false
	stopAlertLoop()
	stopSpectate(true)
	clearPlayerEsp()
	clearAllEspEntries()
	restoreMapChestVisibility()
	if State.PotatoGraphics then setPotatoGraphics(false) end
	for _, conn in ipairs(State.Connections) do
		pcall(function() conn:Disconnect() end)
	end
	State.Connections = {}
	if ScreenGui and ScreenGui.Parent then
		pcall(function() ScreenGui:Destroy() end)
	end
end

if getgenv then
	getgenv().HasmordHubDestroy = destroyHub
end

loadWhitelist()
loadRuntimePrefs()
loadMenuCustomJson()
if Refs.WebhookBox and Config.DiscordWebhookUrl ~= "" then
	Refs.WebhookBox.Text = Config.DiscordWebhookUrl
end

if State.AutoLoad and Config.ScrollAutoOpenLast then
	local lastCfg = getLastScrollConfig()
	if lastCfg and scrollConfigExists(lastCfg) then loadScrollConfig(lastCfg) end
end

syncChestFarmPanelVisibility()
if State.ChestAutoTp then
	setChestFarmStatus(string.format("[-> %s] AutoLoad ile chestModel farm devam ediyor...", getSelectedLockedPartTargetName()))
	task.spawn(function()
		loadFullMapBeforeAction(function(m) setChestFarmStatus(m) end)
	end)
else
	setChestFarmStatus(L("ChestFarmIdle"))
end

syncQueueOnTeleport()
refreshStaticTexts()
selectTabById("scan")
getMyVillage(true)
refreshPlayerListUI(true)
refreshAnbuJinPanel()
refreshScrollUI()
scanWorldChests()
refreshChestListUI()
refreshWhitelistUI()
syncAllHasmordLogos()

if Refs.StatusLabel then
	Refs.StatusLabel.Text = string.format("Hazır (%s • %s)", Config.Version, tostring(State.CurrentVillage or "Mist"))
end
