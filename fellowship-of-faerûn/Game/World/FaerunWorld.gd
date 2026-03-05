## FaerunWorld.gd
## Fabryka świata Forgotten Realms dla Fellowship of Faerûn.
## Tworzy i wypełnia WorldData danymi – lokacjami, NPC, przedmiotami,
## czarami, frakcjami i questami.
##
## Użycie:  var world = FaerunWorld.create()
class_name FaerunWorld

static func create() -> WorldData:
	var world := WorldData.new()
	world.world_name = "Faerûn"
	world.world_description = "Świat mieczy i magii, gdzie bohaterowie stają twarzą " \
		+ "w twarz z pradawnym złem. Rok 1496 DR."
	world.calendar_year = 1496
	world.calendar_month = 3     # Ches – wiosna
	world.calendar_day = 1
	world.time_of_day = 18.0     # Wieczór – gracze zaczynają w karczmie

	_add_factions(world)
	_add_spells(world)
	_add_items(world)
	_add_npcs(world)
	_add_locations(world)
	_add_quests(world)

	world.current_location_id = "waterdeep_yawning_portal"
	world.party_gold = 50
	world.build_caches()
	return world

# ═══════════════════════════════════════════════════════════════════════
# FRAKCJE
# ═══════════════════════════════════════════════════════════════════════

static func _add_factions(world: WorldData) -> void:
	world.factions = [
		_faction(GameEnums.Faction.HARPERS, "Harfiarze",
			"Tajna sieć czarodziejów, bardów i szpiegów działających na rzecz dobra i " \
			+ "równowagi na Faerûn. Zwalczają tyranię i nadużycia władzy.",
			"Magis magister – Wiedza jest patronem.",
			"waterdeep_yawning_portal",
			[GameEnums.Faction.EMERALD_ENCLAVE],
			[GameEnums.Faction.ZHENTARIM, GameEnums.Faction.CULT_OF_DRAGON]),

		_faction(GameEnums.Faction.ZHENTARIM, "Zhentarium",
			"Bezwzględne stowarzyszenie handlarzy, najemników i złodziei dążące " \
			+ "do monopolu handlowego i kontroli nad Morzem Traw.",
			"Bogactwo. Władza. Dominacja.",
			"waterdeep_dock_ward",
			[],
			[GameEnums.Faction.HARPERS, GameEnums.Faction.LORDS_ALLIANCE]),

		_faction(GameEnums.Faction.LORDS_ALLIANCE, "Przymierze Lordów",
			"Koalicja władców najważniejszych miast Północy: Waterdeep, Neverwinter, " \
			+ "Baldur's Gate i innych, chroniących wspólne interesy cywilizacji.",
			"Jedność wzmacnia nas wszystkich.",
			"waterdeep_castle",
			[GameEnums.Faction.ORDER_OF_GAUNTLET],
			[GameEnums.Faction.ZHENTARIM]),

		_faction(GameEnums.Faction.ORDER_OF_GAUNTLET, "Zakon Rękawicy",
			"Rycerze, paladyni i kapłani poświęceni walce ze złem i ochronie niewinnych. " \
			+ "Działają jawnie, bez ukrywania celów.",
			"Chwała w służbie dobru.",
			"waterdeep_temple_district",
			[GameEnums.Faction.LORDS_ALLIANCE],
			[GameEnums.Faction.CULT_OF_DRAGON]),

		_faction(GameEnums.Faction.EMERALD_ENCLAVE, "Szmaragdowy Okrąg",
			"Strażnicy naturalnej równowagi – druidzi, tropiciele i leśnicy zwalczający " \
			+ "siły chaosu i zagrożenia dla dzikiej przyrody.",
			"Równowaga jest wszystkim.",
			"neverwinter_wood",
			[GameEnums.Faction.HARPERS],
			[]),

		_faction(GameEnums.Faction.CULT_OF_DRAGON, "Kult Smoka",
			"Fanatycy czczący smoki jako boskie istoty, dążący do wskrzeszenia pramatki " \
			+ "Tiamat i ustanowienia jej rządów na Faerûn.",
			"W imię Tiamat! Królowa Smoków powróci!",
			"castle_naerytar",
			[],
			[GameEnums.Faction.ORDER_OF_GAUNTLET, GameEnums.Faction.HARPERS]),

		_faction(GameEnums.Faction.FLAMING_FIST, "Płonąca Pięść",
			"Potężna najemnicza kompania militarna stanowiąca siły zbrojne Baldur's Gate. " \
			+ "Znana z dyscypliny i bezwzględności.",
			"Żelazo za złoto, krew za chwałę.",
			"baldurs_gate",
			[GameEnums.Faction.LORDS_ALLIANCE],
			[]),
	]

# ═══════════════════════════════════════════════════════════════════════
# CZARY
# ═══════════════════════════════════════════════════════════════════════

static func _add_spells(world: WorldData) -> void:
	world.spells = [
		# ── Cantripy ──────────────────────────────────────────────────
		_spell("fire_bolt", "Ognisty Pocisk", GameEnums.SpellSchool.EVOCATION, 0,
			"1 akcja", "120 stóp", "V, S", "Chwilowe",
			1, 10, 0, GameEnums.DamageType.FIRE, "", true, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER]),

		_spell("sacred_flame", "Święty Płomień", GameEnums.SpellSchool.EVOCATION, 0,
			"1 akcja", "60 stóp", "V, S", "Chwilowe",
			1, 8, 0, GameEnums.DamageType.RADIANT, "DEX", false, 0, 0,
			[GameEnums.CharClass.CLERIC]),

		_spell("eldritch_blast", "Demoniczny Podmuch", GameEnums.SpellSchool.EVOCATION, 0,
			"1 akcja", "120 stóp", "V, S", "Chwilowe",
			1, 10, 0, GameEnums.DamageType.FORCE, "", true, 0, 0,
			[GameEnums.CharClass.WARLOCK]),

		_spell("toll_the_dead", "Dzwon Śmierci", GameEnums.SpellSchool.NECROMANCY, 0,
			"1 akcja", "60 stóp", "V, S", "Chwilowe",
			1, 8, 0, GameEnums.DamageType.NECROTIC, "WIS", false, 0, 0,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.WIZARD]),

		_spell("poison_spray", "Trujący Spray", GameEnums.SpellSchool.CONJURATION, 0,
			"1 akcja", "10 stóp", "V, S", "Chwilowe",
			1, 12, 0, GameEnums.DamageType.POISON, "CON", false, 0, 0,
			[GameEnums.CharClass.DRUID, GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER]),

		# ── 1. Krąg ───────────────────────────────────────────────────
		_spell("magic_missile", "Magiczny Pocisk", GameEnums.SpellSchool.EVOCATION, 1,
			"1 akcja", "120 stóp", "V, S", "Chwilowe",
			3, 4, 1, GameEnums.DamageType.FORCE, "", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER]),

		_spell("cure_wounds", "Leczenie Ran", GameEnums.SpellSchool.EVOCATION, 1,
			"1 akcja", "Dotyk", "V, S", "Chwilowe",
			0, 0, 0, GameEnums.DamageType.RADIANT, "", false, 1, 8,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.PALADIN, GameEnums.CharClass.DRUID, GameEnums.CharClass.RANGER, GameEnums.CharClass.BARD]),

		_spell("shield", "Tarcza", GameEnums.SpellSchool.ABJURATION, 1,
			"1 reakcja", "Na siebie", "V, S", "1 runda",
			0, 0, 0, GameEnums.DamageType.FORCE, "", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER]),

		_spell("thunderwave", "Fala Piorunów", GameEnums.SpellSchool.EVOCATION, 1,
			"1 akcja", "15-stop. sześcian", "V, S", "Chwilowe",
			2, 8, 0, GameEnums.DamageType.THUNDER, "CON", false, 0, 0,
			[GameEnums.CharClass.DRUID, GameEnums.CharClass.WIZARD, GameEnums.CharClass.BARD, GameEnums.CharClass.SORCERER]),

		_spell("hunters_mark", "Oznaczenie Łowcy", GameEnums.SpellSchool.DIVINATION, 1,
			"1 bonus", "90 stóp", "V", "1 godzina",
			1, 6, 0, GameEnums.DamageType.FORCE, "", false, 0, 0,
			[GameEnums.CharClass.RANGER]),

		_spell("hex", "Przekleństwo", GameEnums.SpellSchool.ENCHANTMENT, 1,
			"1 bonus", "90 stóp", "V, S, M", "1 godzina",
			1, 6, 0, GameEnums.DamageType.NECROTIC, "", false, 0, 0,
			[GameEnums.CharClass.WARLOCK]),

		_spell("divine_smite", "Boski Grom", GameEnums.SpellSchool.EVOCATION, 1,
			"Specjalna", "Dotyk", "V", "Chwilowe",
			2, 8, 0, GameEnums.DamageType.RADIANT, "", false, 0, 0,
			[GameEnums.CharClass.PALADIN]),

		_spell("bless", "Błogosławieństwo", GameEnums.SpellSchool.ENCHANTMENT, 1,
			"1 akcja", "30 stóp", "V, S, M", "1 minuta",
			0, 0, 0, GameEnums.DamageType.RADIANT, "", false, 0, 0,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.PALADIN]),

		# ── 2. Krąg ───────────────────────────────────────────────────
		_spell("misty_step", "Mglisty Krok", GameEnums.SpellSchool.CONJURATION, 2,
			"1 bonus", "Na siebie", "V", "Chwilowe",
			0, 0, 0, GameEnums.DamageType.FORCE, "", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER, GameEnums.CharClass.WARLOCK, GameEnums.CharClass.PALADIN]),

		_spell("hold_person", "Unieruchomienie Osoby", GameEnums.SpellSchool.ENCHANTMENT, 2,
			"1 akcja", "60 stóp", "V, S, M", "1 minuta",
			0, 0, 0, GameEnums.DamageType.PSYCHIC, "WIS", false, 0, 0,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.WIZARD, GameEnums.CharClass.BARD]),

		_spell("shatter", "Odłamki", GameEnums.SpellSchool.EVOCATION, 2,
			"1 akcja", "60 stóp", "V, S, M", "Chwilowe",
			3, 8, 0, GameEnums.DamageType.THUNDER, "CON", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER, GameEnums.CharClass.BARD, GameEnums.CharClass.WARLOCK]),

		# ── 3. Krąg ───────────────────────────────────────────────────
		_spell("fireball", "Kula Ognia", GameEnums.SpellSchool.EVOCATION, 3,
			"1 akcja", "150 stóp", "V, S, M", "Chwilowe",
			8, 6, 0, GameEnums.DamageType.FIRE, "DEX", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER]),

		_spell("lightning_bolt", "Piorun", GameEnums.SpellSchool.EVOCATION, 3,
			"1 akcja", "100-stop. linia", "V, S, M", "Chwilowe",
			8, 6, 0, GameEnums.DamageType.LIGHTNING, "DEX", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER]),

		_spell("revivify", "Reanimacja", GameEnums.SpellSchool.NECROMANCY, 3,
			"1 akcja", "Dotyk", "V, S, M (diamenty za 300 sz)", "Chwilowe",
			0, 0, 0, GameEnums.DamageType.RADIANT, "", false, 0, 0,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.PALADIN, GameEnums.CharClass.DRUID]),

		_spell("animate_dead", "Animacja Umarłych", GameEnums.SpellSchool.NECROMANCY, 3,
			"1 minuta", "10 stóp", "V, S, M", "24 godziny",
			0, 0, 0, GameEnums.DamageType.NECROTIC, "", false, 0, 0,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.WIZARD]),

		_spell("counterspell", "Kontrczar", GameEnums.SpellSchool.ABJURATION, 3,
			"1 reakcja", "60 stóp", "S", "Chwilowe",
			0, 0, 0, GameEnums.DamageType.FORCE, "", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER, GameEnums.CharClass.WARLOCK]),

		# ── 5. Krąg ───────────────────────────────────────────────────
		_spell("cone_of_cold", "Stożek Zimna", GameEnums.SpellSchool.EVOCATION, 5,
			"1 akcja", "60-stop. stożek", "V, S, M", "Chwilowe",
			8, 8, 0, GameEnums.DamageType.COLD, "CON", false, 0, 0,
			[GameEnums.CharClass.WIZARD, GameEnums.CharClass.SORCERER]),

		_spell("raise_dead", "Wskrzeszenie", GameEnums.SpellSchool.NECROMANCY, 5,
			"1 godzina", "Dotyk", "V, S, M (diamenty za 500 sz)", "Chwilowe",
			0, 0, 0, GameEnums.DamageType.RADIANT, "", false, 0, 0,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.PALADIN, GameEnums.CharClass.BARD]),

		# ── 8. Krąg ───────────────────────────────────────────────────
		_spell("sunburst", "Słoneczna Eksplozja", GameEnums.SpellSchool.EVOCATION, 8,
			"1 akcja", "150 stóp", "V, S, M", "Chwilowe",
			12, 10, 0, GameEnums.DamageType.RADIANT, "CON", false, 0, 0,
			[GameEnums.CharClass.CLERIC, GameEnums.CharClass.DRUID, GameEnums.CharClass.SORCERER]),
	]

# ═══════════════════════════════════════════════════════════════════════
# PRZEDMIOTY
# ═══════════════════════════════════════════════════════════════════════

static func _add_items(world: WorldData) -> void:
	world.items = [
		# ── Broń podstawowa ───────────────────────────────────────────
		_weapon("longsword", "Długi Miecz",
			"Standardowy długi miecz ze stali wysokiej jakości. Oręż rycerzy i wojowników.",
			GameEnums.WeaponType.LONGSWORD, 1, 8, 0, GameEnums.DamageType.SLASHING, 15),

		_weapon("shortsword", "Krótki Miecz",
			"Szybki i poręczny miecz jednoręczny z właściwością finezji.",
			GameEnums.WeaponType.SHORTSWORD, 1, 6, 0, GameEnums.DamageType.PIERCING, 10),

		_weapon("dagger", "Sztylet",
			"Mały, lekki sztylet – oręż złodziei i skrytobójców.",
			GameEnums.WeaponType.DAGGER, 1, 4, 0, GameEnums.DamageType.PIERCING, 2),

		_weapon("greataxe", "Wielki Topór",
			"Dwuręczna broń barbarzyńców. Okrutna moc przy każdym trafieniu.",
			GameEnums.WeaponType.GREATAXE, 1, 12, 0, GameEnums.DamageType.SLASHING, 30),

		_weapon("warhammer", "Wojenny Młot",
			"Ciężki jednoręczny młot preferowany przez krasnoludów i kapłanów.",
			GameEnums.WeaponType.WARHAMMER, 1, 8, 0, GameEnums.DamageType.BLUDGEONING, 15),

		_weapon("rapier", "Rapier",
			"Cienka, elegancka broń szermierzy. Ma właściwość finezji.",
			GameEnums.WeaponType.RAPIER, 1, 8, 0, GameEnums.DamageType.PIERCING, 25),

		_weapon("quarterstaff", "Kij Bojowy",
			"Prosta dwuręczna broń czarodziejów. Może być używany jednoręcznie (1k6).",
			GameEnums.WeaponType.QUARTERSTAFF, 1, 6, 0, GameEnums.DamageType.BLUDGEONING, 2),

		_weapon("shortbow", "Krótki Łuk",
			"Szybki łuk krótkiego zasięgu, ulubiona broń elfów i łowców.",
			GameEnums.WeaponType.SHORTBOW, 1, 6, 0, GameEnums.DamageType.PIERCING, 25),

		_weapon("longbow", "Długi Łuk",
			"Potężny łuk dalekiego zasięgu. Wymaga siły do napinania cięciwy.",
			GameEnums.WeaponType.LONGBOW, 1, 8, 0, GameEnums.DamageType.PIERCING, 50),

		_weapon("handaxe", "Ręczny Topór",
			"Lekki topór można rzucać (20/60 stóp).",
			GameEnums.WeaponType.HANDAXE, 1, 6, 0, GameEnums.DamageType.SLASHING, 5),

		_weapon("scimitar", "Scimitar",
			"Zakrzywiony miecz Wschodu, lżejszy niż rapier ale z wyraźnym ostrzem.",
			GameEnums.WeaponType.SCIMITAR, 1, 6, 0, GameEnums.DamageType.SLASHING, 25),

		# ── Broń magiczna ─────────────────────────────────────────────
		_weapon_magic("longsword_plus1", "Długi Miecz +1",
			"Magiczny miecz subtelnie zwykły w wyglądzie, lecz silniejszy w walce.",
			GameEnums.WeaponType.LONGSWORD, 1, 8, 0, GameEnums.DamageType.SLASHING, 315, 1),

		_weapon_magic("staff_of_arcane", "Laska Arcymaga +1",
			"Żebrowana laska z kryształem mana na szczycie, wzmacniająca czary bojowe.",
			GameEnums.WeaponType.QUARTERSTAFF, 1, 6, 0, GameEnums.DamageType.BLUDGEONING, 5, 1),

		_weapon_magic("flame_tongue", "Ognisty Język",
			"Legendarny miecz wybucha płomieniami na rozkaz. Zadaje dodatkowe 2k6 ognia. " \
			+ "Wymaga dostrojenia.",
			GameEnums.WeaponType.LONGSWORD, 1, 8, 0, GameEnums.DamageType.SLASHING, 5000, 1,
			true, 2, 6, GameEnums.DamageType.FIRE),

		_weapon_magic("blackrazor", "Czarny Brzeszczot",
			"Jeden z Pradawnych Mieczy Faerûn – dwuręczny miecz pochłaniający dusze. " \
			+ "Wymaga dostrojenia. +3 do ataków i obrażeń.",
			GameEnums.WeaponType.GREATSWORD, 2, 6, 3, GameEnums.DamageType.SLASHING, 50000, 3,
			true),

		_weapon_magic("dawnbringer", "Świtowy Promień",
			"Starożytny miecz z solarne moce – lśni jak słońce, spala nieumarłych. " \
			+ "+1 do ataków, radiant damage, źródło światła (bright 20 stóp).",
			GameEnums.WeaponType.LONGSWORD, 1, 8, 0, GameEnums.DamageType.RADIANT, 8000, 1,
			true, 1, 6, GameEnums.DamageType.RADIANT),

		# ── Pancerz podstawowy ────────────────────────────────────────
		_armor("leather_armor", "Skórzany Pancerz",
			"Lekki pancerz z wyprawionej skóry. Nie ogranicza ruchów.",
			GameEnums.ArmorType.LIGHT, 11, 99, 10, false),

		_armor("studded_leather", "Wzmocniony Pancerz Skórzany",
			"Skóra nabijana stalowymi nitami – lepszy niż podstawowy, wciąż lekki.",
			GameEnums.ArmorType.LIGHT, 12, 99, 45, false),

		_armor("chain_shirt", "Kolcza Koszula",
			"Koszula z połączonych stalowych ogniw. Łatwiejsza w noszeniu niż pełna kolczuga.",
			GameEnums.ArmorType.MEDIUM, 13, 2, 50, false),

		_armor("scale_mail", "Pancerz Łuskowy",
			"Małe metalowe łuski naszyte na skórzany podkład.",
			GameEnums.ArmorType.MEDIUM, 14, 2, 50, true),

		_armor("half_plate", "Półzbroja Płytowa",
			"Połączenie płyt i kolczugi – solidna ochrona z zachowaniem mobilności.",
			GameEnums.ArmorType.MEDIUM, 15, 2, 750, true),

		_armor("chain_mail", "Kolczuga",
			"Klasyczna kolczuga ze stalowych ogniw. Ciężka ale niezawodna.",
			GameEnums.ArmorType.HEAVY, 16, 0, 75, true, 13),

		_armor("splint_armor", "Zbroja Przegubowa",
			"Pionowe pasy metalu nitowane do skórzanego podkładu.",
			GameEnums.ArmorType.HEAVY, 17, 0, 200, true, 15),

		_armor("plate_armor", "Zbroja Płytowa",
			"Pełna zbroja płytowa – najlepsza niemagiczna ochrona. Symbol potęgi rycerzy.",
			GameEnums.ArmorType.HEAVY, 18, 0, 1500, true, 15),

		# ── Magiczny pancerz ──────────────────────────────────────────
		_armor_magic("mithral_chain", "Kolczuga z Mithralu",
			"Niezwykle lekka magiczna kolczuga z mithralu. Nie nakłada niekorzyści do skradania.",
			GameEnums.ArmorType.MEDIUM, 14, 2, 5000, false, 0),

		_armor_magic("adamantine_armor", "Zbroja z Adamantytu",
			"Kryty adamantytem pancerz – trafienia krytyczne stają się normalnymi.",
			GameEnums.ArmorType.HEAVY, 18, 0, 8000, true, 15),

		# ── Tarcze ────────────────────────────────────────────────────
		_shield("shield_basic", "Tarcza",
			"Drewniana tarcza okuta stalą. +2 do AC.",
			10, false),

		_shield("shield_plus2", "Tarcza +2",
			"Magiczna tarcza dająca +4 do AC łącznie.",
			3000, true),

		# ── Eliksiry ──────────────────────────────────────────────────
		_potion("potion_healing", "Mikstura Leczenia",
			"Czerwony płyn przywracający 2k4+2 punkty życia.", 50, 2, 4, 2),

		_potion("potion_healing_greater", "Mikstura Lepszego Leczenia",
			"Silniejsza formuła – przywraca 4k4+4 punkty życia.", 150, 4, 4, 4),

		_potion("potion_healing_superior", "Mikstura Przełomowego Leczenia",
			"Potężna mikstura przywracająca 8k4+8 punkty życia.", 500, 8, 4, 8),

		_potion("potion_fire_resistance", "Mikstura Odporności na Ogień",
			"Przez 1 godzinę masz odporność na obrażenia od ognia.", 300, 0, 0, 0),

		_potion("potion_heroism", "Mikstura Heroizmu",
			"Przez 1 godzinę zyskujesz 10 tymczasowych HP i efekt Błogosławieństwa.", 180, 0, 0, 0),

		_potion("potion_speed", "Mikstura Szybkości",
			"Przez 1 minutę twoja prędkość podwaja się i możesz wykonać akcję bonus.", 400, 0, 0, 0),

		_potion("potion_giant_strength", "Mikstura Siły Olbrzyma (Kamiennego)",
			"Przez 1 godzinę twoja Siła wynosi 23.", 1300, 0, 0, 0),

		_potion("antitoxin", "Antytoksyna",
			"Daje przewagę na rzuty obronne CON przed trucizną przez 1 godzinę.", 50, 0, 0, 0),

		# ── Zwoje czarów ──────────────────────────────────────────────
		_scroll("scroll_fireball", "Zwój Kuli Ognia",
			"Jednorazowy zwój z czarem Kula Ognia (3. krąg).", "fireball", 150),

		_scroll("scroll_cure_wounds", "Zwój Leczenia Ran",
			"Jednorazowy zwój z czarem Leczenie Ran (1. krąg).", "cure_wounds", 50),

		_scroll("scroll_magic_missile", "Zwój Magicznego Pocisku",
			"Zwój z czarem Magiczny Pocisk – zawsze trafia.", "magic_missile", 50),

		_scroll("scroll_identify", "Zwój Identyfikacji",
			"Pozwala rozpoznać właściwości magicznego przedmiotu.", "identify", 20),

		_scroll("scroll_misty_step", "Zwój Mglistego Kroku",
			"Pozwala teleportować się na 30 stóp do widzianego miejsca.", "misty_step", 120),

		# ── Przedmioty cudowne ────────────────────────────────────────
		_wondrous("ring_protection", "Pierścień Ochrony",
			"Pierścień dający +1 do AC i rzutów obronnych. Wymaga dostrojenia.", 3500, true),

		_wondrous("cloak_elvenkind", "Płaszcz Elfiego Rodu",
			"Pozwala na przewagę do rzutów Skradania się. Wymaga dostrojenia.", 5000, true),

		_wondrous("boots_elvenkind", "Buty Elfiego Rodu",
			"Twoje kroki są ciche jak szelest liści. Przewaga do Skradania się.", 2500, true),

		_wondrous("bag_of_holding", "Torbatrzymacz",
			"Magiczna torba mieszcząca 64 kubiki stóp – waży zawsze 15 funtów.", 4000, false),

		_wondrous("amulet_health", "Amulet Zdrowia",
			"Twoja Kondycja wynosi 19 dopóki go nosisz. Wymaga dostrojenia.", 8000, true),

		_wondrous("headband_intellect", "Opaska Intelektu",
			"Twoja Inteligencja wynosi 19 dopóki ją nosisz. Wymaga dostrojenia.", 8000, true),

		# ── Przedmioty questowe ───────────────────────────────────────
		_quest_item("halaster_tome", "Tomik Halastera",
			"Zakodowana księga należąca do Halastera Blackcloaka. Strony migoczą rdzawym blaskiem."),

		_quest_item("harpers_sigil", "Pieczęć Harfiarzy",
			"Magiczny znaczek identyfikujący nosiciela jako agenta Harfiarzy."),

		_quest_item("neverwinter_seal", "Pieczęć Neverwinter",
			"Oficjalna pieczęć Otwartego Władcy. Uprawnia do działania w jego imieniu."),

		_quest_item("zhentarim_ledger", "Księga Długów Zhentarium",
			"Zaszyfrowana księga zawierająca listę kontaktów i transakcji Zhentarium w Waterdeep."),

		_quest_item("bhaal_relic", "Relikwia Bhaala",
			"Mroczny przedmiot wypromieniowujący nekrotyczną energię. Pochodzi z krypty pod Baldur's Gate."),

		_quest_item("undermountain_key", "Klucz Halastera",
			"Magiczny klucz otwierający tajną bramę do komnat arcymaga w Undermountain."),

		# ── Ekwipunek adventurers ─────────────────────────────────────
		_misc("torch", "Pochodnia", "Oświetla obszar 20 stóp. Gaśnie po 1 godzinie.", 0),
		_misc("rope_hemp", "Konopna Lina (50 stóp)", "Wytrzymuje 500 funtów nacisku.", 1),
		_misc("thieves_tools", "Narzędzia Złodzieja", "Wymagane do otwierania zamków i rozbrajania pułapek.", 25),
		_misc("healers_kit", "Zestaw Medyczny", "10 użyć. Stabilizuje umierające stworzenie.", 5),
	]

# ═══════════════════════════════════════════════════════════════════════
# NPC
# ═══════════════════════════════════════════════════════════════════════

static func _add_npcs(world: WorldData) -> void:
	world.npcs = [
		# ── Waterdeep – Yawning Portal ────────────────────────────────
		_npc("durnan", "Durnan", "Karczmarz Ziewającej Bramy",
			GameEnums.Race.HUMAN, GameEnums.CharClass.FIGHTER, 10,
			GameEnums.Alignment.LAWFUL_NEUTRAL, GameEnums.Faction.NONE,
			false, true, true, false,
			"waterdeep_yawning_portal",
			"Milczący, potężny karczmarz. Niegdyś słynny awanturnik, pierwszy który " \
			+ "pokonał 20 poziomów Undermountain i powrócił żywy. Teraz zarządza szybem.",
			"Co podać? Mam ale, wino i informacje. Ale to ostatnie kosztuje drożej.",
			["shortsword", "dagger", "potion_healing", "antitoxin", "torch", "rope_hemp",
			 "thieves_tools", "healers_kit", "longsword"],
			200, 50, 100),

		_npc("volo", "Volo", "Podróżnik i Pisarz",
			GameEnums.Race.HUMAN, GameEnums.CharClass.BARD, 7,
			GameEnums.Alignment.CHAOTIC_GOOD, GameEnums.Faction.HARPERS,
			false, false, true, false,
			"waterdeep_yawning_portal",
			"Volothamp Geddarm – autor Przewodnika Volo po Potworach, Przewodnika Volo " \
			+ "po Tavernach Waterdeep i wielu innych. Zawsze ma historię i kłopoty.",
			"Witaj, przyjacielu! Volothamp Geddarm – moje imię! " \
			+ "Szukasz przygody? Ja też, właśnie znowu!",
			[], 0, 0, 0),

		_npc("elminster_cameo", "Elminster Aumar", "Mędrzec z Shadowdale",
			GameEnums.Race.HUMAN, GameEnums.CharClass.WIZARD, 25,
			GameEnums.Alignment.CHAOTIC_GOOD, GameEnums.Faction.HARPERS,
			false, false, true, false,
			"waterdeep_yawning_portal",
			"Legendarny arcymag, jeden z Wybrańców Mystrą. Pojawia się niespodziewanie " \
			+ "wszędzie tam, gdzie dzieje się coś ważnego dla Faerûn.",
			"Hmm... tak, tak. Myśl dobrze zanim zrobisz cokolwiek, chłopcze. " \
			+ "Albo nie myśl. Chaos też ma swój urok.",
			[], 0, 0, 0),

		# ── Waterdeep – Targ ──────────────────────────────────────────
		_npc("merchant_calanthar", "Calanthar Silverquill", "Handlarz Magicznymi Przedmiotami",
			GameEnums.Race.HIGH_ELF, GameEnums.CharClass.WIZARD, 8,
			GameEnums.Alignment.TRUE_NEUTRAL, GameEnums.Faction.LORDS_ALLIANCE,
			false, true, false, false,
			"waterdeep_market",
			"Elegancki elf prowadzący ekskluzywny sklep z magicznymi przedmiotami " \
			+ "na Wielkim Targu. Zna wartość każdego magicznego drobiazgu.",
			"Ah, witaj w moim skromnym przybytku. Mam właśnie kilka... wyjątkowych okazji.",
			["longsword_plus1", "staff_of_arcane", "ring_protection", "cloak_elvenkind",
			 "boots_elvenkind", "bag_of_holding", "scroll_fireball", "scroll_magic_missile",
			 "scroll_misty_step", "scroll_identify",
			 "potion_heroism", "potion_speed", "potion_fire_resistance"],
			2000, 500, 3000),

		_npc("blacksmith_marta", "Marta Ironforge", "Kowal i Zbrojmistrz",
			GameEnums.Race.MOUNTAIN_DWARF, GameEnums.CharClass.FIGHTER, 5,
			GameEnums.Alignment.LAWFUL_NEUTRAL, GameEnums.Faction.LORDS_ALLIANCE,
			false, true, false, false,
			"waterdeep_market",
			"Krasnoludzka kowalka słynąca z wysokiej jakości wyrobów. Jej zbroje " \
			+ "są znane w całej Północy.",
			"Na kowadle Moradin! Chcesz dobrego ostrza? Trafiłeś we właściwe miejsce.",
			["longsword", "shortsword", "dagger", "greataxe", "warhammer", "rapier",
			 "shortbow", "longbow", "handaxe", "scimitar",
			 "leather_armor", "studded_leather", "chain_shirt", "scale_mail",
			 "half_plate", "chain_mail", "plate_armor", "shield_basic"],
			800, 100, 1000),

		_npc("alchemist_tobias", "Tobiasz Quickfingers", "Alchemik i Handlarz Miksturami",
			GameEnums.Race.ROCK_GNOME, GameEnums.CharClass.WIZARD, 4,
			GameEnums.Alignment.NEUTRAL_GOOD, GameEnums.Faction.NONE,
			false, true, false, false,
			"waterdeep_market",
			"Gnom-alchemik z lekko osmalonymi brwiami, wielkim entuzjazmem do eksperymentów " \
			+ "i skromnym magazynem mikstury.",
			"Uwaga, uwaga! Właśnie skończyłem nową serię mikstur! Chyba. Prawie na pewno.",
			["potion_healing", "potion_healing_greater", "antitoxin",
			 "potion_fire_resistance", "potion_heroism", "healers_kit"],
			300, 50, 200),

		# ── Waterdeep – Dzielnica Portowa ─────────────────────────────
		_npc("zhent_contact", "Skarrix", "Agent Zhentarium",
			GameEnums.Race.HALF_ELF, GameEnums.CharClass.ROGUE, 5,
			GameEnums.Alignment.NEUTRAL_EVIL, GameEnums.Faction.ZHENTARIM,
			false, false, true, false,
			"waterdeep_dock_ward",
			"Cichy agent Zhentarium operujący w Dzielnicy Portowej. Handluje informacjami " \
			+ "i kontrabandą. Niebezpieczny gdy poczuje się zagrożony.",
			"*szeptem* Słyszałem, że szukasz czegoś szczególnego. " \
			+ "Może możemy się dogadać... za odpowiednią cenę.",
			[], 0, 0, 0),

		# ── Waterdeep – Świątynia ─────────────────────────────────────
		_npc("priest_oghma", "Brat Aldric", "Kapłan Oghmana",
			GameEnums.Race.HUMAN, GameEnums.CharClass.CLERIC, 6,
			GameEnums.Alignment.LAWFUL_NEUTRAL, GameEnums.Faction.ORDER_OF_GAUNTLET,
			false, true, true, false,
			"waterdeep_temple_district",
			"Spokojny i uczony kapłan Oghmana, Boga Wiedzy. Prowadzi małą bibliotekę " \
			+ "w świątyni i oferuje usługi lecznicze za datki.",
			"Wiedza jest darem Oghmana dla śmiertelnych. Czego poszukujesz, przyjacielu?",
			["potion_healing", "potion_healing_greater", "scroll_cure_wounds",
			 "scroll_identify", "healers_kit"],
			400, 50, 200),

		_npc("cleric_tymora", "Siostra Brianna", "Kapłanka Tymory",
			GameEnums.Race.HUMAN, GameEnums.CharClass.CLERIC, 5,
			GameEnums.Alignment.CHAOTIC_GOOD, GameEnums.Faction.ORDER_OF_GAUNTLET,
			false, false, true, false,
			"waterdeep_temple_district",
			"Energiczna kapłanka Tymory, Pani Szczęścia. Błogosławi awanturników " \
			+ "wyruszających na misje.",
			"Tymora ci sprzyja! Pamiętaj – odważni zawsze mają więcej szczęścia!",
			[], 0, 0, 0),

		# ── Neverwinter ───────────────────────────────────────────────
		_npc("lord_neverember", "Dagult Neverember", "Otwarty Władca Neverwinter",
			GameEnums.Race.HUMAN, GameEnums.CharClass.FIGHTER, 12,
			GameEnums.Alignment.LAWFUL_NEUTRAL, GameEnums.Faction.LORDS_ALLIANCE,
			false, false, true, false,
			"neverwinter",
			"Ambitny, charyzmatyczny i sprawny politycznie władca odbudowujący Neverwinter " \
			+ "po erupcji Mount Hotenow. Ma wielu sojuszników i równie wielu wrogów.",
			"Neverwinter powstanie z popiołów do dawnej chwały. Z waszą pomocą – lub bez niej.",
			[], 0, 0, 0),

		# ── Baldur's Gate ─────────────────────────────────────────────
		_npc("duke_silvershield", "Entar Silvershield", "Wielki Książę Baldur's Gate",
			GameEnums.Race.HUMAN, GameEnums.CharClass.FIGHTER, 14,
			GameEnums.Alignment.LAWFUL_NEUTRAL, GameEnums.Faction.FLAMING_FIST,
			false, false, true, false,
			"baldurs_gate",
			"Jeden z czterech Wielkich Książąt rządzących Baldur's Gate. Stary weteran " \
			+ "Płonącej Pięści z żelaznym uściskiem na władzę.",
			"Baldur's Gate nie potrzebuje bohaterów. Potrzebuje żołnierzy i dyscypliny.",
			[], 0, 0, 0),

		# ── Halaster (boss) ───────────────────────────────────────────
		_npc("halaster_blackcloak", "Halaster Blackcloak", "Szalony Arcymag Undermountain",
			GameEnums.Race.HUMAN, GameEnums.CharClass.WIZARD, 30,
			GameEnums.Alignment.CHAOTIC_EVIL, GameEnums.Faction.NONE,
			true, false, false, false,
			"undermountain_halaster_lair",
			"Legendarny arcymag który porzucił ludzkość tysiące lat temu i spędził wieczność " \
			+ "na tworzeniu śmiertelnych labiryntów. Jest szalony ale niewyobrażalnie potężny.",
			"AH-HA-HA! Kolejne muszki wpadły w moje PIĘKNE sidła! Witajcie w mym pałacu!",
			[], 5000, 1000, 10000),

		# ── Towarzysze ────────────────────────────────────────────────
		_npc("companion_aelindra", "Aelindra Moonwhisper", "Łowczyni z Lasu Neverwinter",
			GameEnums.Race.WOOD_ELF, GameEnums.CharClass.RANGER, 4,
			GameEnums.Alignment.NEUTRAL_GOOD, GameEnums.Faction.EMERALD_ENCLAVE,
			false, false, false, true,
			"neverwinter_wood",
			"Elficka łowczyni chroniąca Las Neverwinter przed Kultem Smoka i kłusownikami. " \
			+ "Odludna i bezpośrednia, ale lojalna tym którym zaufa.",
			"Widziałam was z daleka. Macie cel. Może nasze drogi biegną w tym samym kierunku.",
			[], 0, 0, 0),

		_npc("companion_tordek", "Tordek Stonefist", "Wojownik Klanu Brightblade",
			GameEnums.Race.MOUNTAIN_DWARF, GameEnums.CharClass.FIGHTER, 5,
			GameEnums.Alignment.LAWFUL_GOOD, GameEnums.Faction.ORDER_OF_GAUNTLET,
			false, false, false, true,
			"waterdeep_yawning_portal",
			"Waleczny krasnoludzki wojownik szukający chwały i śmierci godnej opiewania przez bardów. " \
			+ "Bezbłędny w walce, nieco mniej w dyplomacji.",
			"Na brodę Moradin! Czego stoisz? Tam są wrogowie do zabicia!",
			[], 0, 0, 0),

		_npc("companion_liria", "Liria Ashvane", "Kleryk Tymory",
			GameEnums.Race.HUMAN, GameEnums.CharClass.CLERIC, 4,
			GameEnums.Alignment.CHAOTIC_GOOD, GameEnums.Faction.ORDER_OF_GAUNTLET,
			false, false, false, true,
			"waterdeep_temple_district",
			"Młoda kleryk bogini szczęścia Tymory. Wesoła, optymistyczna i niezłomna " \
			+ "nawet gdy los obraca się przeciwko niej.",
			"Tymora uśmiecha się do odważnych! Chodźcie, razem mamy więcej szczęścia!",
			[], 0, 0, 0),

		_npc("companion_mevris", "Mevris Shadowmantle", "Czarodziejka o Burzliwej Przeszłości",
			GameEnums.Race.TIEFLING, GameEnums.CharClass.WIZARD, 5,
			GameEnums.Alignment.LAWFUL_NEUTRAL, GameEnums.Faction.NONE,
			false, false, false, true,
			"candlekeep",
			"Tieflingowa czarodziejka z tajemniczą przeszłością powiązaną z Czerwonymi " \
			+ "Czarownikami Thay. Szuka wiedzy i może odkupienia.",
			"Nie pytaj o moją przeszłość. Skupmy się na tym, co przed nami.",
			[], 0, 0, 0),
	]

# ═══════════════════════════════════════════════════════════════════════
# LOKACJE
# ═══════════════════════════════════════════════════════════════════════

static func _add_locations(world: WorldData) -> void:
	world.locations = [
		# ── WATERDEEP ────────────────────────────────────────────────
		_loc("waterdeep", "Waterdeep", "Miasto Splendorów",
			"Największe i najpotężniejsze miasto-państwo Północy. Tętniąca życiem metropolia " \
			+ "nad Morzem Mieczy – dom ponad dwóch milionów dusz.",
			GameEnums.LocationType.CITY,
			["waterdeep_yawning_portal", "waterdeep_dock_ward", "waterdeep_castle",
			 "waterdeep_temple_district", "waterdeep_market"],
			true, GameEnums.Faction.LORDS_ALLIANCE,
			[], [], 0),

		_loc("waterdeep_yawning_portal", "Ziewająca Brama", "Karczma nad Przepaścią",
			"Słynna karczma wybudowana nad ogromnym szybem prowadzącym do Undermountain. " \
			+ "Punkt startowy tysięcy awanturników, z których wielu nie wróciło.",
			GameEnums.LocationType.INN,
			["waterdeep", "undermountain_level1"],
			true, GameEnums.Faction.NONE,
			["durnan", "volo", "elminster_cameo", "companion_tordek"],
			[], 0,
			[{"grid_pos": Vector2i(3, 3), "type": GameEnums.MapEventType.STAIRS_DOWN,
			  "data": {"destination": "undermountain_level1", "label": "Szyb do Undermountain"}},
			 {"grid_pos": Vector2i(6, 2), "type": GameEnums.MapEventType.NPC,
			  "data": {"npc_id": "durnan"}},
			 {"grid_pos": Vector2i(2, 4), "type": GameEnums.MapEventType.NPC,
			  "data": {"npc_id": "volo"}},
			 {"grid_pos": Vector2i(8, 5), "type": GameEnums.MapEventType.NOTE,
			  "data": {"text": "Na tablicy ogłoszeń wisi zaproszenie: 'Poszukiwani: dzielni " \
			  + "awanturniczy do zbadania Undermountain. Kontakt z Durnanem.'"}}]),

		_loc("waterdeep_dock_ward", "Dzielnica Portowa", "Waterdeep – Dock Ward",
			"Hałaśliwa dzielnica portowa. Śmierdzi rybami, smołą i nieszczęściem. " \
			+ "Gniazdo przemytników, złodziei i agentów Zhentarium.",
			GameEnums.LocationType.CITY,
			["waterdeep"],
			false, GameEnums.Faction.ZHENTARIM,
			["zhent_contact"],
			[], 0),

		_loc("waterdeep_castle", "Zamek Waterdeep", "Siedziba Tajemniczych Lordów",
			"Potężna twierdza górująca nad miastem. Siedziba władzy Waterdeep – " \
			+ "tajemniczych masek rządzących miastem.",
			GameEnums.LocationType.KEEP,
			["waterdeep"],
			true, GameEnums.Faction.LORDS_ALLIANCE,
			[], [], 0),

		_loc("waterdeep_temple_district", "Dzielnica Świątyń", "Waterdeep – Serce Wiary",
			"Miejsce gdzie bogowie Faerûn mają swoje przybytki: Tymora, Oghman, Tempus, " \
			+ "Lathandar i wielu innych. Kapłani oferują leczenie i błogosławieństwa.",
			GameEnums.LocationType.TEMPLE,
			["waterdeep"],
			true, GameEnums.Faction.ORDER_OF_GAUNTLET,
			["priest_oghma", "cleric_tymora", "companion_liria"],
			[], 0),

		_loc("waterdeep_market", "Wielki Targ", "Centrum Handlowe Waterdeep",
			"Ogromny targ gdzie można kupić niemal wszystko. Sklepy magiczne, kuźnie, " \
			+ "apteki alchemiczne i stragany z egzotycznymi towarami.",
			GameEnums.LocationType.SHOP,
			["waterdeep"],
			true, GameEnums.Faction.NONE,
			["merchant_calanthar", "blacksmith_marta", "alchemist_tobias"],
			[], 0),

		# ── UNDERMOUNTAIN ────────────────────────────────────────────
		_loc("undermountain_level1", "Undermountain – Poziom 1", "Hala Dungeoneering",
			"Pierwszy poziom legendarnego megalochu Undermountain, zwanego Grobowcem Pod Górą. " \
			+ "Tu zaczyna się szaleństwo Halastera. Gobliny, pająki i stare pułapki.",
			GameEnums.LocationType.DUNGEON,
			["waterdeep_yawning_portal", "undermountain_level2"],
			false, GameEnums.Faction.NONE,
			[], ["goblin_patrol", "zombie", "giant_spider"], 1,
			[{"grid_pos": Vector2i(0, 0), "type": GameEnums.MapEventType.STAIRS_UP,
			  "data": {"destination": "waterdeep_yawning_portal"}},
			 {"grid_pos": Vector2i(5, 8), "type": GameEnums.MapEventType.STAIRS_DOWN,
			  "data": {"destination": "undermountain_level2"}},
			 {"grid_pos": Vector2i(3, 4), "type": GameEnums.MapEventType.CHEST,
			  "data": {"items": ["potion_healing", "torch", "dagger"]}},
			 {"grid_pos": Vector2i(7, 2), "type": GameEnums.MapEventType.TRAP,
			  "data": {"type": "pressure_plate", "damage": "2d4", "damage_type": "Piercing",
			           "description": "Ukryta płyta naciskowa uruchamia salwę bełtów."}}]),

		_loc("undermountain_level2", "Undermountain – Poziom 2", "Labirynt Halastera",
			"Drugi poziom słynący z dezorientujących korytarzy. Halaster zbudował go tak, " \
			+ "by intruzi błądzili latami. Ork i hobgoblinowie toczą tu wieczne wojny.",
			GameEnums.LocationType.DUNGEON,
			["undermountain_level1", "undermountain_level3"],
			false, GameEnums.Faction.NONE,
			[], ["orc_warrior", "hobgoblin", "mimic", "troll"], 2,
			[{"grid_pos": Vector2i(0, 0), "type": GameEnums.MapEventType.STAIRS_UP,
			  "data": {"destination": "undermountain_level1"}},
			 {"grid_pos": Vector2i(9, 9), "type": GameEnums.MapEventType.STAIRS_DOWN,
			  "data": {"destination": "undermountain_level3"}},
			 {"grid_pos": Vector2i(4, 5), "type": GameEnums.MapEventType.CHEST,
			  "data": {"items": ["potion_healing_greater", "scroll_magic_missile",
			                     "chain_shirt"]}},
			 {"grid_pos": Vector2i(6, 3), "type": GameEnums.MapEventType.SHRINE,
			  "data": {"deity": "Tempus", "effect": "Tymczasowy +1 do ataków przez 10 minut"}}]),

		_loc("undermountain_level3", "Undermountain – Poziom 3", "Krypty Starych Bohaterów",
			"Trzeci poziom gdzie spoczywają szczątki dawnych awanturników. " \
			+ "Nieumarłe stworzenia są tu powszechne. Powietrze pachnie śmiercią.",
			GameEnums.LocationType.CRYPT,
			["undermountain_level2", "undermountain_halaster_lair"],
			false, GameEnums.Faction.NONE,
			[], ["skeleton_warrior", "wight", "shadow", "vampire_spawn"], 3,
			[{"grid_pos": Vector2i(0, 0), "type": GameEnums.MapEventType.STAIRS_UP,
			  "data": {"destination": "undermountain_level2"}},
			 {"grid_pos": Vector2i(7, 7), "type": GameEnums.MapEventType.PORTAL,
			  "data": {"destination": "undermountain_halaster_lair",
			           "requires_key": "undermountain_key",
			           "label": "Magiczna brama z runami Halastera"}},
			 {"grid_pos": Vector2i(3, 6), "type": GameEnums.MapEventType.ITEM_PICKUP,
			  "data": {"item_id": "halaster_tome"}},
			 {"grid_pos": Vector2i(5, 4), "type": GameEnums.MapEventType.CHEST,
			  "data": {"items": ["scroll_fireball", "mithral_chain", "ring_protection"]}}]),

		_loc("undermountain_halaster_lair", "Komnaty Halastera", "Siedziba Szalonego Arcymaga",
			"Najgłębsze poziomy Undermountain. Komnaty Halastera Blackcloaka – magicznie " \
			+ "szalenie udekorowane, pełne bezholdersów i umysłożerców. On tu wciąż jest.",
			GameEnums.LocationType.DUNGEON,
			["undermountain_level3"],
			false, GameEnums.Faction.NONE,
			["halaster_blackcloak"],
			["beholder", "mind_flayer"], 5,
			[{"grid_pos": Vector2i(0, 0), "type": GameEnums.MapEventType.PORTAL,
			  "data": {"destination": "undermountain_level3"}},
			 {"grid_pos": Vector2i(5, 5), "type": GameEnums.MapEventType.NPC,
			  "data": {"npc_id": "halaster_blackcloak"}},
			 {"grid_pos": Vector2i(8, 8), "type": GameEnums.MapEventType.CHEST,
			  "data": {"items": ["blackrazor", "flame_tongue", "potion_healing_superior",
			                     "adamantine_armor"]}}]),

		# ── NEVERWINTER ───────────────────────────────────────────────
		_loc("neverwinter", "Neverwinter", "Miasto Zręcznych Rąk",
			"Tętniące życiem miasto na północnym wybrzeżu odbudowywane po erupcji Mount Hotenow. " \
			+ "Znane z doskonałych rzemieślników i zegarów. Dom Lorda Neverembera.",
			GameEnums.LocationType.CITY,
			["neverwinter_wood", "mount_hotenow"],
			true, GameEnums.Faction.LORDS_ALLIANCE,
			["lord_neverember"],
			[], 0),

		_loc("neverwinter_wood", "Las Neverwinter", "Pradawny Las Cieni",
			"Pradawny las na południe od Neverwinter. Dom elfów leśnych, druidów i szmaragdowego " \
			+ "okręgu. Kult Smoka zaczął tu działalność – niepokojące znaki.",
			GameEnums.LocationType.WILDERNESS,
			["neverwinter"],
			false, GameEnums.Faction.EMERALD_ENCLAVE,
			["companion_aelindra"],
			["wolf_pack", "owlbear", "dryad"], 0),

		_loc("mount_hotenow", "Mount Hotenow", "Wulkan nad Neverwinter",
			"Aktywny wulkan który zniszczył Neverwinter 30 lat temu. Wciąż dymiący, " \
			+ "zamieszkały przez ognie elemental i popiołowych karłów.",
			GameEnums.LocationType.DUNGEON,
			["neverwinter"],
			false, GameEnums.Faction.NONE,
			[], ["fire_elemental", "ash_zombie", "fire_snake"], 2),

		# ── CANDLEKEEP ────────────────────────────────────────────────
		_loc("candlekeep", "Candlekeep", "Twierdza Wiedzy",
			"Niezwykła biblioteka-twierdza zawierająca jedne z największych zbiorów ksiąg " \
			+ "na całym Faerûn. Dostęp wymaga przyniesienia unikatowej księgi.",
			GameEnums.LocationType.KEEP,
			["baldurs_gate"],
			true, GameEnums.Faction.NONE,
			["companion_mevris"],
			[], 0),

		# ── BALDUR'S GATE ─────────────────────────────────────────────
		_loc("baldurs_gate", "Baldur's Gate", "Miasto Łez i Złota",
			"Potężne miasto handlowe nad rzeką Chionthar. Centrum handlu całego zachodniego " \
			+ "Faerûn. Znane z bogactwa, korupcji i władzy Płonącej Pięści.",
			GameEnums.LocationType.CITY,
			["candlekeep", "crypt_of_bhaal"],
			true, GameEnums.Faction.FLAMING_FIST,
			["duke_silvershield"],
			[], 0),

		_loc("crypt_of_bhaal", "Krypta Bhaala", "Sanktuarium Boga Mordu",
			"Mroczna krypta pod Baldur's Gate. Czciciele Bhaala, Boga Mordu, dokonują tu " \
			+ "swoich rytuałów. Relikwia Bhaala tu drzema.",
			GameEnums.LocationType.CRYPT,
			["baldurs_gate"],
			false, GameEnums.Faction.NONE,
			[], ["bhaal_cultist", "death_knight"], 4,
			[{"grid_pos": Vector2i(5, 5), "type": GameEnums.MapEventType.ITEM_PICKUP,
			  "data": {"item_id": "bhaal_relic"}},
			 {"grid_pos": Vector2i(4, 4), "type": GameEnums.MapEventType.TRIGGER,
			  "data": {"event": "cult_ambush",
			           "description": "Kult Bhaala atakuje każdego kto tu wchodzi"}}]),
	]

# ═══════════════════════════════════════════════════════════════════════
# QUESTY
# ═══════════════════════════════════════════════════════════════════════

static func _add_quests(world: WorldData) -> void:
	world.quests = [
		# ── GŁÓWNA FABUŁA ─────────────────────────────────────────────
		_quest("main_01_descent", "Zejście do Piekieł",
			"Durnan z Ziewającej Bramy informuje, że z głębin Undermountain przybywają " \
			+ "coraz potężniejsze stworzenia. Coś poruszyło się w ciemności. Zbadajcie to.",
			GameEnums.QuestType.MAIN, "durnan",
			[{"id": "enter_undermountain",
			  "description": "Wejdź do Undermountain przez szyb Ziewającej Bramy",
			  "type": "reach", "target_id": "undermountain_level1",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "reach_level2",
			  "description": "Dotrzyj do drugiego poziomu Undermountain",
			  "type": "reach", "target_id": "undermountain_level2",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "find_clue",
			  "description": "Znajdź dowód na to, co porusza stworzenia (zwiedź poziom 2)",
			  "type": "trigger", "target_id": "undermountain_level2",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false}],
			200, 50, ["harpers_sigil"],
			{GameEnums.Faction.HARPERS: 5}, GameEnums.Faction.NONE, ""),

		_quest("main_02_halaster", "Szaleństwo Arcymaga",
			"Elminster potwierdza – sam Halaster Blackcloak za czymś poluje w swoich własnych " \
			+ "lochach. Znajdźcie jego Tomik i zmierzcie się z arcymagiem.",
			GameEnums.QuestType.MAIN, "elminster_cameo",
			[{"id": "find_tome",
			  "description": "Znajdź Tomik Halastera na trzecim poziomie",
			  "type": "collect", "target_id": "halaster_tome",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "reach_lair",
			  "description": "Przejdź przez magiczną bramę do komnat Halastera",
			  "type": "reach", "target_id": "undermountain_halaster_lair",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "confront_halaster",
			  "description": "Staw czoła Halasterowi Blackcloakowi",
			  "type": "talk", "target_id": "halaster_blackcloak",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "collect_blackrazor",
			  "description": "Zdobądź Czarny Brzeszczot ze skarbu Halastera (opcjonalne)",
			  "type": "collect", "target_id": "blackrazor",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": true}],
			1000, 500, ["flame_tongue"],
			{GameEnums.Faction.HARPERS: 15, GameEnums.Faction.ORDER_OF_GAUNTLET: 10},
			GameEnums.Faction.HARPERS,
			"main_01_descent"),

		_quest("main_03_tiamat", "Cień Tiamat",
			"W lochach Halastera znaleziono symbole Kultu Smoka. Kult planuje coś " \
			+ "kataklizmicznego – czas odwiedzić Zamek Naerytar i odkryć prawdę.",
			GameEnums.QuestType.MAIN, "elminster_cameo",
			[{"id": "investigate_cult",
			  "description": "Dowiedz się od Skarrixa co Kult planuje w Waterdeep",
			  "type": "talk", "target_id": "zhent_contact",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "warn_neverember",
			  "description": "Ostrzeż Lorda Neverembera o zagrożeniu",
			  "type": "talk", "target_id": "lord_neverember",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false}],
			500, 250, [],
			{GameEnums.Faction.LORDS_ALLIANCE: 10, GameEnums.Faction.CULT_OF_DRAGON: -20},
			GameEnums.Faction.LORDS_ALLIANCE,
			"main_02_halaster"),

		# ── QUESTY POBOCZNE ────────────────────────────────────────────
		_quest("side_volo_research", "Badania Volo",
			"Volo pisze nową książkę o potworach Undermountain. Potrzebuje szczegółowych " \
			+ "obserwacji z pierwszej ręki. Zgódź się pomóc.",
			GameEnums.QuestType.SIDE, "volo",
			[{"id": "observe_goblins",
			  "description": "Obserwuj zachowanie 5 goblinów (lub pokonaj je)",
			  "type": "kill", "target_id": "goblin_patrol",
			  "required_count": 5, "current_count": 0, "completed": false, "optional": false},
			 {"id": "observe_undead",
			  "description": "Zbadaj 3 nieumarłe stworzenia na poziomie 3",
			  "type": "kill", "target_id": "zombie",
			  "required_count": 3, "current_count": 0, "completed": false, "optional": false},
			 {"id": "find_mimic",
			  "description": "Odkryj mimica w labiryncie (opcjonalne – rzadkie!)",
			  "type": "kill", "target_id": "mimic",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": true}],
			150, 30, ["potion_heroism"],
			{}, GameEnums.Faction.NONE, ""),

		_quest("side_neverwinter_threat", "Stwory z Lasu",
			"Lord Neverember prosi o pomoc – karawany handlowe są atakowane przy Lesie " \
			+ "Neverwinter. Zbadaj i wyeliminuj zagrożenie.",
			GameEnums.QuestType.SIDE, "lord_neverember",
			[{"id": "investigate_wood",
			  "description": "Zbadaj Las Neverwinter w poszukiwaniu zagrożenia",
			  "type": "reach", "target_id": "neverwinter_wood",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "defeat_monsters",
			  "description": "Pokonaj zagrażające stworzenia (3 wilki lub 1 sowoniedźwiedź)",
			  "type": "kill", "target_id": "wolf_pack",
			  "required_count": 3, "current_count": 0, "completed": false, "optional": false}],
			250, 75, ["neverwinter_seal"],
			{GameEnums.Faction.LORDS_ALLIANCE: 10, GameEnums.Faction.EMERALD_ENCLAVE: 5},
			GameEnums.Faction.LORDS_ALLIANCE, ""),

		_quest("side_aelindra_join", "Sojusznik z Puszczy",
			"Aelindra Moonwhisper, łowczyni Szmaragdowego Okręgu, jest gotowa dołączyć " \
			+ "do drużyny. Najpierw musisz zdobyć jej zaufanie wykonując jej zlecenie.",
			GameEnums.QuestType.SIDE, "companion_aelindra",
			[{"id": "help_enclave",
			  "description": "Pokonaj kłusowników Kultu Smoka w Lesie Neverwinter",
			  "type": "kill", "target_id": "bhaal_cultist",
			  "required_count": 4, "current_count": 0, "completed": false, "optional": false},
			 {"id": "talk_aelindra",
			  "description": "Wróć do Aelindry z raportem",
			  "type": "talk", "target_id": "companion_aelindra",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false}],
			200, 0, [],
			{GameEnums.Faction.EMERALD_ENCLAVE: 15},
			GameEnums.Faction.EMERALD_ENCLAVE, ""),

		# ── QUESTY FRAKCYJNE ───────────────────────────────────────────
		_quest("faction_harpers_spy", "Szpieg w Porcie",
			"Harfiarze wiedzą, że agent Zhentarium szpieguje w Dzielnicy Portowej Waterdeep. " \
			+ "Zlokalizuj go i zdecyduj co z nim zrobić.",
			GameEnums.QuestType.FACTION, "elminster_cameo",
			[{"id": "reach_dock_ward",
			  "description": "Udaj się do Dzielnicy Portowej Waterdeep",
			  "type": "reach", "target_id": "waterdeep_dock_ward",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "find_skarrix",
			  "description": "Znajdź i skonfrontuj agenta Skarrixa",
			  "type": "talk", "target_id": "zhent_contact",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "get_ledger",
			  "description": "Zdobądź Księgę Długów Zhentarium",
			  "type": "collect", "target_id": "zhentarim_ledger",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false}],
			300, 100, ["scroll_misty_step"],
			{GameEnums.Faction.HARPERS: 20, GameEnums.Faction.ZHENTARIM: -15},
			GameEnums.Faction.HARPERS, ""),

		_quest("bounty_undermountain", "Łowy: Orzeł Nocy",
			"Na tablicy Ziewającej Bramy: 'Poszukiwany żywy lub martwy: Garrik the Troll Lord, " \
			+ "trollowy watażka na poziomie 2 Undermountain. Nagroda: 200 sz.'",
			GameEnums.QuestType.BOUNTY, "durnan",
			[{"id": "find_troll_lord",
			  "description": "Znajdź i pokonaj Garrika Trolliego Lorda na poziomie 2",
			  "type": "kill", "target_id": "troll",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "return_to_durnan",
			  "description": "Wróć do Durnana z dowodem",
			  "type": "talk", "target_id": "durnan",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false}],
			150, 200, [],
			{}, GameEnums.Faction.NONE, ""),

		_quest("exploration_candlekeep", "Wiedza to Potęga",
			"Mevris wspomina o starożytnym tomie w Candlekeep zawierającym informacje " \
			+ "o rytuałach Kultu Smoka. Być może tam jest odpowiedź na ich plany.",
			GameEnums.QuestType.EXPLORATION, "companion_mevris",
			[{"id": "reach_candlekeep",
			  "description": "Dotrzyj do Candlekeep (wymagana unikalna księga jako wstęp)",
			  "type": "reach", "target_id": "candlekeep",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false},
			 {"id": "find_tome_candlekeep",
			  "description": "Znajdź tom o rytuałach Smoczego Kultu w bibliotece",
			  "type": "trigger", "target_id": "candlekeep",
			  "required_count": 1, "current_count": 0, "completed": false, "optional": false}],
			300, 0, ["scroll_identify"],
			{}, GameEnums.Faction.NONE, ""),
	]

# ═══════════════════════════════════════════════════════════════════════
# HELPER FUNCTIONS
# ═══════════════════════════════════════════════════════════════════════

static func _faction(id: GameEnums.Faction, name: String, desc: String,
		motto: String, hq: String,
		allies: Array, enemies: Array) -> FactionData:
	var f := FactionData.new()
	f.faction_id = id
	f.faction_name = name
	f.description = desc
	f.motto = motto
	f.headquarters_location_id = hq
	for a in allies:
		f.allied_faction_ids.append(a)
	for e in enemies:
		f.enemy_faction_ids.append(e)
	return f

static func _spell(id: String, name: String, school: GameEnums.SpellSchool, lvl: int,
		cast_time: String, rng: String, comp: String, dur: String,
		dmg_count: int, dmg_sides: int, dmg_bonus: int,
		dmg_type: GameEnums.DamageType, save: String, attack: bool,
		heal_count: int, heal_sides: int,
		classes: Array) -> SpellData:
	var s := SpellData.new()
	s.spell_id = id
	s.spell_name = name
	s.school = school
	s.level = lvl
	s.casting_time = cast_time
	s.spell_range = rng
	s.components = comp
	s.duration = dur
	s.damage_dice_count = dmg_count
	s.damage_dice_sides = dmg_sides
	s.damage_bonus = dmg_bonus
	s.damage_type = dmg_type
	s.saving_throw_attribute = save
	s.attack_roll_required = attack
	s.heal_dice_count = heal_count
	s.heal_dice_sides = heal_sides
	for c in classes:
		s.available_to_classes.append(c)
	return s

static func _weapon(id: String, name: String, desc: String,
		wtype: GameEnums.WeaponType, dice_count: int, dice_sides: int, bonus: int,
		dmg_type: GameEnums.DamageType, value: int) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.WEAPON
	item.weapon_type = wtype
	item.damage_dice_count = dice_count
	item.damage_dice_sides = dice_sides
	item.damage_bonus = bonus
	item.damage_type = dmg_type
	item.value_gp = value
	return item

static func _weapon_magic(id: String, name: String, desc: String,
		wtype: GameEnums.WeaponType, dice_count: int, dice_sides: int, bonus: int,
		dmg_type: GameEnums.DamageType, value: int, magic_bonus: int,
		attune: bool = false,
		extra_dice: int = 0, extra_sides: int = 6,
		extra_type: GameEnums.DamageType = GameEnums.DamageType.FIRE) -> ItemData:
	var item := _weapon(id, name, desc, wtype, dice_count, dice_sides, bonus, dmg_type, value)
	item.is_magical = true
	item.magic_bonus = magic_bonus
	item.requires_attunement = attune
	item.extra_damage_dice = extra_dice
	item.extra_damage_sides = extra_sides
	item.extra_damage_type = extra_type
	return item

static func _armor(id: String, name: String, desc: String,
		atype: GameEnums.ArmorType, ac_base: int, max_dex: int,
		value: int, stealth_disadv: bool, str_req: int = 0) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.ARMOR
	item.armor_type = atype
	item.armor_class_base = ac_base
	item.max_dex_bonus = max_dex
	item.value_gp = value
	item.stealth_disadvantage = stealth_disadv
	item.strength_requirement = str_req
	return item

static func _armor_magic(id: String, name: String, desc: String,
		atype: GameEnums.ArmorType, ac_base: int, max_dex: int,
		value: int, stealth_disadv: bool, str_req: int) -> ItemData:
	var item := _armor(id, name, desc, atype, ac_base, max_dex, value, stealth_disadv, str_req)
	item.is_magical = true
	return item

static func _shield(id: String, name: String, desc: String, value: int, magical: bool) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.SHIELD
	item.armor_class_base = 2   # +2 AC
	item.value_gp = value
	item.is_magical = magical
	return item

static func _potion(id: String, name: String, desc: String, value: int,
		heal_dice: int, heal_sides: int, heal_bonus: int) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.POTION
	item.value_gp = value
	item.heal_dice_count = heal_dice
	item.heal_dice_sides = heal_sides
	item.heal_bonus = heal_bonus
	item.stackable = true
	return item

static func _scroll(id: String, name: String, desc: String, spell_id: String, value: int) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.SCROLL
	item.linked_spell_id = spell_id
	item.value_gp = value
	item.stackable = false
	return item

static func _wondrous(id: String, name: String, desc: String, value: int, attune: bool) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.WONDROUS
	item.value_gp = value
	item.is_magical = true
	item.requires_attunement = attune
	return item

static func _quest_item(id: String, name: String, desc: String) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.QUEST_ITEM
	item.value_gp = 0
	return item

static func _misc(id: String, name: String, desc: String, value: int) -> ItemData:
	var item := ItemData.new()
	item.item_id = id
	item.item_name = name
	item.description = desc
	item.item_type = GameEnums.ItemType.TOOL
	item.value_gp = value
	item.stackable = true
	return item

static func _npc(id: String, name: String, title: String,
		race: GameEnums.Race, char_class: GameEnums.CharClass, lvl: int,
		alignment: GameEnums.Alignment, faction: GameEnums.Faction,
		hostile: bool, merchant: bool, quest_giver: bool, joinable: bool,
		home_loc: String, lore: String, greeting: String,
		shop_items: Array, xp: int, gold_min: int, gold_max: int) -> NPCData:
	var npc := NPCData.new()
	npc.npc_id = id
	npc.npc_name = name
	npc.title = title
	npc.faction = faction
	npc.is_hostile = hostile
	npc.is_merchant = merchant
	npc.is_quest_giver = quest_giver
	npc.is_party_joinable = joinable
	npc.home_location_id = home_loc
	npc.background_lore = lore
	npc.greeting_text = greeting
	npc.xp_reward = xp
	npc.loot_gold_min = gold_min
	npc.loot_gold_max = gold_max
	for item_id in shop_items:
		npc.shop_inventory_ids.append(item_id)
	var stats := CharacterStats.new()
	stats.character_name = name
	stats.race = race
	stats.char_class = char_class
	stats.level = lvl
	stats.alignment = alignment
	stats.max_hp = stats.calculate_max_hp()
	stats.current_hp = stats.max_hp
	npc.stats = stats
	return npc

static func _loc(id: String, name: String, subtitle: String, desc: String,
		ltype: GameEnums.LocationType, connections: Array, safe: bool,
		faction: GameEnums.Faction, npc_ids: Array, encounters: Array,
		dungeon_lvl: int, events: Array = []) -> LocationData:
	var loc := LocationData.new()
	loc.location_id = id
	loc.location_name = name
	loc.subtitle = subtitle
	loc.description = desc
	loc.location_type = ltype
	loc.is_safe_zone = safe
	loc.faction_controlling = faction
	loc.dungeon_level = dungeon_lvl
	loc.is_indoor = (ltype == GameEnums.LocationType.DUNGEON \
		or ltype == GameEnums.LocationType.INN \
		or ltype == GameEnums.LocationType.SHOP \
		or ltype == GameEnums.LocationType.TEMPLE \
		or ltype == GameEnums.LocationType.CRYPT)
	for c in connections:
		loc.connected_location_ids.append(c)
	for n in npc_ids:
		loc.npc_ids.append(n)
	for e in encounters:
		loc.encounter_table.append(e)
	for ev in events:
		loc.tile_events.append(ev)
	return loc

static func _quest(id: String, title: String, desc: String,
		qtype: GameEnums.QuestType, giver_id: String,
		objectives: Array, xp: int, gold: int,
		item_rewards: Array, rep_rewards: Dictionary,
		faction: GameEnums.Faction, prerequisite: String) -> QuestData:
	var q := QuestData.new()
	q.quest_id = id
	q.title = title
	q.description = desc
	q.quest_type = qtype
	q.quest_giver_id = giver_id
	q.objectives = objectives
	q.reward_xp = xp
	q.reward_gold = gold
	q.faction = faction
	q.reward_reputation = rep_rewards
	if not prerequisite.is_empty():
		q.prerequisite_quest_ids.append(prerequisite)
	for item_id in item_rewards:
		q.reward_item_ids.append(item_id)
	return q
