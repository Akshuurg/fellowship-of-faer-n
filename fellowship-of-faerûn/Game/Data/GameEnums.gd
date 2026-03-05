## GameEnums.gd
## Centralne definicje wszystkich typylizowanych wyliczeń dla Fellowship of Faerûn.
## Użycie: GameEnums.Race.HUMAN, GameEnums.CharClass.FIGHTER itd.
class_name GameEnums

# ── RASY ──────────────────────────────────────────────────────────────
enum Race {
	HUMAN,
	HIGH_ELF,
	WOOD_ELF,
	DROW,           # Mroczny Elf
	MOUNTAIN_DWARF,
	HILL_DWARF,
	LIGHTFOOT_HALFLING,
	STOUT_HALFLING,
	ROCK_GNOME,
	FOREST_GNOME,
	HALF_ELF,
	HALF_ORC,
	TIEFLING,
	DRAGONBORN,
}

# ── KLASY POSTACI ─────────────────────────────────────────────────────
enum CharClass {
	FIGHTER,
	WIZARD,
	ROGUE,
	CLERIC,
	RANGER,
	PALADIN,
	BARBARIAN,
	BARD,
	DRUID,
	MONK,
	WARLOCK,
	SORCERER,
}

# ── WYRÓWNANIE ────────────────────────────────────────────────────────
enum Alignment {
	LAWFUL_GOOD,
	NEUTRAL_GOOD,
	CHAOTIC_GOOD,
	LAWFUL_NEUTRAL,
	TRUE_NEUTRAL,
	CHAOTIC_NEUTRAL,
	LAWFUL_EVIL,
	NEUTRAL_EVIL,
	CHAOTIC_EVIL,
}

# ── TYPY OBRAŻEŃ ──────────────────────────────────────────────────────
enum DamageType {
	SLASHING,
	PIERCING,
	BLUDGEONING,
	FIRE,
	COLD,
	LIGHTNING,
	THUNDER,
	ACID,
	POISON,
	NECROTIC,
	RADIANT,
	FORCE,
	PSYCHIC,
}

# ── STANY/KONDYCJE ────────────────────────────────────────────────────
enum Condition {
	NORMAL,
	POISONED,
	PARALYZED,
	FRIGHTENED,
	CHARMED,
	BLINDED,
	DEAFENED,
	PETRIFIED,
	STUNNED,
	UNCONSCIOUS,
	EXHAUSTION_1,
	EXHAUSTION_2,
	EXHAUSTION_3,
	EXHAUSTION_4,
	EXHAUSTION_5,
	DEAD,
}

# ── TYPY PRZEDMIOTÓW ──────────────────────────────────────────────────
enum ItemType {
	WEAPON,
	ARMOR,
	SHIELD,
	RING,
	AMULET,
	POTION,
	SCROLL,
	WAND,
	ROD,
	STAFF_ITEM,
	WONDROUS,
	QUEST_ITEM,
	GOLD,
	TOOL,
	FOOD,
}

# ── TYPY BRONI ────────────────────────────────────────────────────────
enum WeaponType {
	SHORTSWORD,
	LONGSWORD,
	GREATSWORD,
	DAGGER,
	HANDAXE,
	BATTLEAXE,
	GREATAXE,
	MACE,
	WARHAMMER,
	MAUL,
	SPEAR,
	QUARTERSTAFF,
	SHORTBOW,
	LONGBOW,
	CROSSBOW_LIGHT,
	CROSSBOW_HEAVY,
	RAPIER,
	SCIMITAR,
	FLAIL,
	MORNINGSTAR,
	TRIDENT,
	WAR_PICK,
	WHIP,
	DART,
	JAVELIN,
	HAND_CROSSBOW,
	GLAIVE,
	HALBERD,
	LANCE,
	PIKE,
}

# ── WŁAŚCIWOŚCI BRONI ─────────────────────────────────────────────────
enum WeaponProperty {
	FINESSE,
	THROWN,
	TWO_HANDED,
	VERSATILE,
	LIGHT,
	HEAVY,
	REACH,
	LOADING,
	AMMUNITION,
	SPECIAL,
	SILVERED,
	MAGIC,
}

# ── TYPY PANCERZA ─────────────────────────────────────────────────────
enum ArmorType {
	LIGHT,
	MEDIUM,
	HEAVY,
	NATURAL,
}

# ── SZKOŁY MAGII ──────────────────────────────────────────────────────
enum SpellSchool {
	ABJURATION,     # Zaklinanie ochronne
	CONJURATION,    # Przywoływanie
	DIVINATION,     # Wróżbiarstwo
	ENCHANTMENT,    # Zaklęcia
	EVOCATION,      # Wywoływanie
	ILLUSION,       # Iluzja
	NECROMANCY,     # Nekromancja
	TRANSMUTATION,  # Transmutacja
}

# ── TYPY LOKACJI ──────────────────────────────────────────────────────
enum LocationType {
	CITY,
	TOWN,
	VILLAGE,
	DUNGEON,
	WILDERNESS,
	CAVE,
	TEMPLE,
	KEEP,
	TOWER,
	INN,
	SHOP,
	CRYPT,
	RUINS,
	SEWERS,
	UNDERGROUND,
	PORTAL_HUB,
}

# ── TYPY QUESTÓW ──────────────────────────────────────────────────────
enum QuestType {
	MAIN,
	SIDE,
	BOUNTY,
	EXPLORATION,
	FACTION,
}

# ── STANY QUESTÓW ─────────────────────────────────────────────────────
enum QuestState {
	NOT_STARTED,
	ACTIVE,
	COMPLETED,
	FAILED,
	ABANDONED,
}

# ── FRAKCJE FAERÛN ────────────────────────────────────────────────────
enum Faction {
	NONE,
	HARPERS,          # Harfiarze – obrońcy wolności i wiedzy
	ZHENTARIM,        # Zhentarium – sieć przestępców i najemników
	LORDS_ALLIANCE,   # Przymierze Lordów – koalicja miast Północy
	ORDER_OF_GAUNTLET,# Zakon Rękawicy – rycerze walczący ze złem
	EMERALD_ENCLAVE,  # Szmaragdowy Okrąg – strażnicy natury
	CITY_WATCH,       # Straż Miejska Waterdeep
	CULT_OF_DRAGON,   # Kult Smoka – wyznawcy Tiamat
	RED_WIZARDS,      # Czerwoni Czarownicy z Thay
	FLAMING_FIST,     # Płonąca Pięść – siły zbrojne Baldur's Gate
	DROW_HOUSE_BAENRE,# Dom Baenre z Menzoberranzan
	MERCENARIES,      # Niezrzeszeni najemnicy
	COMMONERS,        # Pospólstwo
}

# ── POZIOMY REPUTACJI ─────────────────────────────────────────────────
enum ReputationLevel {
	HOSTILE    = -3,
	UNFRIENDLY = -2,
	SUSPICIOUS = -1,
	NEUTRAL    =  0,
	FRIENDLY   =  1,
	HONORED    =  2,
	EXALTED    =  3,
}

# ── TYPY ZDARZEŃ NA MAPIE ─────────────────────────────────────────────
enum MapEventType {
	NONE,
	NPC,
	ENEMY,
	CHEST,
	TRAP,
	PORTAL,
	TRIGGER,
	ITEM_PICKUP,
	STAIRS_UP,
	STAIRS_DOWN,
	NOTE,
	SHRINE,
	SHOP,
	AREA_TRANSITION,
}
