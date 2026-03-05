## ClassData.gd
## Statyczna baza danych klas postaci: sloty czarów, biegłości i cechy na poziomach.
## Wywołaj ClassData.setup_character(stats) aby zainicjalizować nową postać.
class_name ClassData

# ═══════════════════════════════════════════════════════════════════════
# TABELE SLOTÓW CZARÓW (poziom postaci → {krąg: liczba_slotów})
# ═══════════════════════════════════════════════════════════════════════

## Pełni rzucający (Wizard, Cleric, Druid, Sorcerer, Bard)
const FULL_CASTER_SLOTS: Array = [
	{},                              # indeks 0 – placeholder
	{1: 2},                          # poziom 1
	{1: 3},
	{1: 4, 2: 2},
	{1: 4, 2: 3},
	{1: 4, 2: 3, 3: 2},
	{1: 4, 2: 3, 3: 3},
	{1: 4, 2: 3, 3: 3, 4: 1},
	{1: 4, 2: 3, 3: 3, 4: 2},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1, 7: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1, 7: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1, 7: 1, 8: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1, 7: 1, 8: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2, 6: 1, 7: 1, 8: 1, 9: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 3, 6: 1, 7: 1, 8: 1, 9: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 3, 6: 2, 7: 1, 8: 1, 9: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 3, 6: 2, 7: 2, 8: 1, 9: 1},
]

## Połowie rzucający (Paladin, Ranger) – start na poziomie 2
const HALF_CASTER_SLOTS: Array = [
	{},          # 0 – placeholder
	{},          # 1 – brak slotów
	{1: 2},      # 2
	{1: 3},
	{1: 3},
	{1: 4, 2: 2},
	{1: 4, 2: 2},
	{1: 4, 2: 3},
	{1: 4, 2: 3},
	{1: 4, 2: 3, 3: 2},
	{1: 4, 2: 3, 3: 2},
	{1: 4, 2: 3, 3: 3},
	{1: 4, 2: 3, 3: 3},
	{1: 4, 2: 3, 3: 3, 4: 1},
	{1: 4, 2: 3, 3: 3, 4: 1},
	{1: 4, 2: 3, 3: 3, 4: 2},
	{1: 4, 2: 3, 3: 3, 4: 2},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 1},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2},
	{1: 4, 2: 3, 3: 3, 4: 3, 5: 2},
]

## Warlock – Pact Magic (sloty wracają po krótkim odpoczynku)
const WARLOCK_SLOTS: Array = [
	{},
	{1: 1},  # poziom 1
	{1: 2},
	{2: 2},
	{2: 2},
	{3: 2},
	{3: 2},
	{4: 2},
	{4: 2},
	{5: 2},
	{5: 2},
	{5: 3},
	{5: 3},
	{5: 3},
	{5: 3},
	{5: 3},
	{5: 3},
	{5: 4},
	{5: 4},
	{5: 4},
	{5: 4},
]

# ═══════════════════════════════════════════════════════════════════════
# ATRYBUTY RZUCANIA CZARÓW
# ═══════════════════════════════════════════════════════════════════════

const SPELLCASTING_ABILITY: Dictionary = {
	GameEnums.CharClass.WIZARD:    "intelligence",
	GameEnums.CharClass.CLERIC:    "wisdom",
	GameEnums.CharClass.DRUID:     "wisdom",
	GameEnums.CharClass.BARD:      "charisma",
	GameEnums.CharClass.SORCERER:  "charisma",
	GameEnums.CharClass.WARLOCK:   "charisma",
	GameEnums.CharClass.PALADIN:   "charisma",
	GameEnums.CharClass.RANGER:    "wisdom",
}

# ═══════════════════════════════════════════════════════════════════════
# BIEGŁOŚCI W PANCERZACH
# ═══════════════════════════════════════════════════════════════════════

const ARMOR_PROFICIENCIES: Dictionary = {
	GameEnums.CharClass.FIGHTER:   ["light", "medium", "heavy", "shields"],
	GameEnums.CharClass.PALADIN:   ["light", "medium", "heavy", "shields"],
	GameEnums.CharClass.CLERIC:    ["light", "medium", "shields"],
	GameEnums.CharClass.RANGER:    ["light", "medium", "shields"],
	GameEnums.CharClass.DRUID:     ["light", "medium", "shields"],
	GameEnums.CharClass.BARBARIAN: ["light", "medium", "shields"],
	GameEnums.CharClass.BARD:      ["light"],
	GameEnums.CharClass.ROGUE:     ["light"],
	GameEnums.CharClass.MONK:      [],
	GameEnums.CharClass.WIZARD:    [],
	GameEnums.CharClass.SORCERER:  [],
	GameEnums.CharClass.WARLOCK:   ["light"],
}

# ═══════════════════════════════════════════════════════════════════════
# BIEGŁOŚCI RZUTÓW OBRONNYCH
# ═══════════════════════════════════════════════════════════════════════

const SAVING_THROW_PROFICIENCIES: Dictionary = {
	GameEnums.CharClass.FIGHTER:   ["strength", "constitution"],
	GameEnums.CharClass.WIZARD:    ["intelligence", "wisdom"],
	GameEnums.CharClass.ROGUE:     ["dexterity", "intelligence"],
	GameEnums.CharClass.CLERIC:    ["wisdom", "charisma"],
	GameEnums.CharClass.RANGER:    ["strength", "dexterity"],
	GameEnums.CharClass.PALADIN:   ["wisdom", "charisma"],
	GameEnums.CharClass.BARBARIAN: ["strength", "constitution"],
	GameEnums.CharClass.BARD:      ["dexterity", "charisma"],
	GameEnums.CharClass.DRUID:     ["intelligence", "wisdom"],
	GameEnums.CharClass.MONK:      ["strength", "dexterity"],
	GameEnums.CharClass.WARLOCK:   ["wisdom", "charisma"],
	GameEnums.CharClass.SORCERER:  ["constitution", "charisma"],
}

# ═══════════════════════════════════════════════════════════════════════
# LICZBA BIEGŁOŚCI UMIEJĘTNOŚCI PRZY TWORZENIU POSTACI
# ═══════════════════════════════════════════════════════════════════════

const SKILL_PROFICIENCY_COUNT: Dictionary = {
	GameEnums.CharClass.FIGHTER:   2,
	GameEnums.CharClass.WIZARD:    2,
	GameEnums.CharClass.ROGUE:     4,
	GameEnums.CharClass.CLERIC:    2,
	GameEnums.CharClass.RANGER:    3,
	GameEnums.CharClass.PALADIN:   2,
	GameEnums.CharClass.BARBARIAN: 2,
	GameEnums.CharClass.BARD:      3,
	GameEnums.CharClass.DRUID:     2,
	GameEnums.CharClass.MONK:      2,
	GameEnums.CharClass.WARLOCK:   2,
	GameEnums.CharClass.SORCERER:  2,
}

## Umiejętności dostępne do wyboru dla każdej klasy
const AVAILABLE_SKILLS: Dictionary = {
	GameEnums.CharClass.FIGHTER:   ["Acrobatics","Athletics","History","Insight","Intimidation","Perception","Survival"],
	GameEnums.CharClass.WIZARD:    ["Arcana","History","Insight","Investigation","Medicine","Religion"],
	GameEnums.CharClass.ROGUE:     ["Acrobatics","Athletics","Deception","Insight","Intimidation","Investigation","Perception","Performance","Persuasion","Sleight of Hand","Stealth"],
	GameEnums.CharClass.CLERIC:    ["History","Insight","Medicine","Persuasion","Religion"],
	GameEnums.CharClass.RANGER:    ["Animal Handling","Athletics","Insight","Investigation","Nature","Perception","Stealth","Survival"],
	GameEnums.CharClass.PALADIN:   ["Athletics","Insight","Intimidation","Medicine","Persuasion","Religion"],
	GameEnums.CharClass.BARBARIAN: ["Animal Handling","Athletics","Intimidation","Nature","Perception","Survival"],
	GameEnums.CharClass.BARD:      ["Acrobatics","Animal Handling","Arcana","Athletics","Deception","History","Insight","Intimidation","Investigation","Medicine","Nature","Perception","Performance","Persuasion","Religion","Sleight of Hand","Stealth","Survival"],
	GameEnums.CharClass.DRUID:     ["Arcana","Animal Handling","Insight","Medicine","Nature","Perception","Religion","Survival"],
	GameEnums.CharClass.MONK:      ["Acrobatics","Athletics","History","Insight","Religion","Stealth"],
	GameEnums.CharClass.WARLOCK:   ["Arcana","Deception","History","Intimidation","Investigation","Nature","Religion"],
	GameEnums.CharClass.SORCERER:  ["Arcana","Deception","Insight","Intimidation","Persuasion","Religion"],
}

# ═══════════════════════════════════════════════════════════════════════
# CECHY KLAS (FEATURE PROGRESSION)
## Format: { level: [{id, name, desc, type, max_uses, rest, action, effect}] }
# ═══════════════════════════════════════════════════════════════════════

static func get_features_for_class(char_class: GameEnums.CharClass) -> Dictionary:
	match char_class:
		GameEnums.CharClass.FIGHTER:   return _fighter_features()
		GameEnums.CharClass.WIZARD:    return _wizard_features()
		GameEnums.CharClass.ROGUE:     return _rogue_features()
		GameEnums.CharClass.CLERIC:    return _cleric_features()
		GameEnums.CharClass.RANGER:    return _ranger_features()
		GameEnums.CharClass.PALADIN:   return _paladin_features()
		GameEnums.CharClass.BARBARIAN: return _barbarian_features()
		GameEnums.CharClass.BARD:      return _bard_features()
		GameEnums.CharClass.DRUID:     return _druid_features()
		GameEnums.CharClass.MONK:      return _monk_features()
		GameEnums.CharClass.WARLOCK:   return _warlock_features()
		GameEnums.CharClass.SORCERER:  return _sorcerer_features()
	return {}

# ── WOJOWNIK ──────────────────────────────────────────────────────────
static func _fighter_features() -> Dictionary:
	return {
		1: [
			_f("fighting_style", "Styl Walki", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz specjalizację: Obrona (+1 AC w zbroi), Dueling (+2 obrażeń bronią jednoręczną), Great Weapon (+rzuty obrażeń na 1 i 2 → 2), Archery (+2 do ataków dystansowych).",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("second_wind", "Drugie Tchnienie", ClassFeatureData.FeatureType.ACTIVE,
				"Jako akcja bonusowa odnawiasz 1k10 + poziom HP. Raz na krótki lub długi odpoczynek.",
				1, ClassFeatureData.RestType.SHORT_REST, "bonus_action",
				{"heal_dice": "1d10", "heal_bonus_equals_level": true}),
		],
		2: [
			_f("action_surge", "Przypływ Energii", ClassFeatureData.FeatureType.ACTIVE,
				"Raz na turę możesz podjąć dodatkową akcję (poza bonusową). Raz na krótki odpoczynek.",
				1, ClassFeatureData.RestType.SHORT_REST, "free",
				{"grant_extra_action": true}),
		],
		3: [
			_f("martial_archetype", "Archetyp Bojowy", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz specjalizację: Champion (ulepszone trafienia krytyczne), Battle Master (Superiority Dice), Eldritch Knight (magia wojownika).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		4: [_asi("asi_fighter_4")],
		5: [
			_f("extra_attack", "Dodatkowy Atak", ClassFeatureData.FeatureType.PASSIVE,
				"Atakujesz dwukrotnie zamiast raz podczas akcji Atak.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"extra_attacks": 1}),
		],
		6: [_asi("asi_fighter_6")],
		7: [
			_f("indomitable_1", "Niezłomność (1/dzień)", ClassFeatureData.FeatureType.ACTIVE,
				"Możesz powtórzyć nieudany rzut obronny. Wynik powtórzonego rzutu jest ostateczny.",
				1, ClassFeatureData.RestType.LONG_REST, "reaction"),
		],
		8: [_asi("asi_fighter_8")],
		9: [
			_f("indomitable_2", "Niezłomność (2/dzień)", ClassFeatureData.FeatureType.PASSIVE,
				"Możesz teraz używać Niezłomności dwa razy między długimi odpoczynkami.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		10: [
			_f("archetype_feature_10", "Cecha Archetypu (poz. 10)", ClassFeatureData.FeatureType.PASSIVE,
				"Cecha wynikająca z wybranego Archetypu Bojowego na 10. poziomie.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		11: [
			_f("extra_attack_2", "Dodatkowy Atak II", ClassFeatureData.FeatureType.PASSIVE,
				"Atakujesz trzykrotnie zamiast raz podczas akcji Atak.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"extra_attacks": 2}),
		],
	}

# ── CZARODZIEJ ────────────────────────────────────────────────────────
static func _wizard_features() -> Dictionary:
	return {
		1: [
			_f("spellcasting_wizard", "Rzucanie Czarów", ClassFeatureData.FeatureType.PASSIVE,
				"Rzucasz czary z listy Czarodzieja. Atrybut rzucania: Inteligencja. " \
				+ "Uczysz się 6 czarów 1. kręgu i 2 cantrips na poziomie 1.",
				0, ClassFeatureData.RestType.NONE, "action"),
			_f("arcane_recovery", "Odzysk Magii", ClassFeatureData.FeatureType.ACTIVE,
				"Raz na długi odpoczynek, po krótkim odpoczynku, odnawiasz sloty czarów " \
				+ "o łącznym poziomie ≤ połowa twojego poziomu (zaokrąglone w górę). Nie odnawiasz slotów 6.+ kręgu.",
				1, ClassFeatureData.RestType.LONG_REST, "free",
				{"recover_spell_slots": true, "max_level": 5}),
		],
		2: [
			_f("arcane_tradition", "Tradycja Magii", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz szkołę magii: Wywołanie, Abjuracja, Nekromancja, Iluzja i inne. " \
				+ "Każda szkoła daje specjalne cechy.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		4: [_asi("asi_wizard_4")],
		6: [
			_f("arcane_tradition_6", "Cecha Tradycji (poz. 6)", ClassFeatureData.FeatureType.PASSIVE,
				"Dalsza cecha z wybranej Tradycji Magii.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		8: [_asi("asi_wizard_8")],
		10: [
			_f("arcane_tradition_10", "Cecha Tradycji (poz. 10)", ClassFeatureData.FeatureType.PASSIVE,
				"Kolejna cecha z wybranej Tradycji Magii.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
	}

# ── ŁOTRZYK ───────────────────────────────────────────────────────────
static func _rogue_features() -> Dictionary:
	return {
		1: [
			_f("expertise_1", "Ekspertyza I", ClassFeatureData.FeatureType.PASSIVE,
				"Wybierz 2 umiejętności z biegłości lub Narzędzia Złodzieja. " \
				+ "Podwajasz bonus biegłości do tych rzutów.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"expertise_count": 2}),
			_f("sneak_attack", "Atak Podstępny", ClassFeatureData.FeatureType.PASSIVE,
				"Raz na turę, gdy atakujesz z przewagą LUB gdy wróg jest w zasięgu 5 stóp od sojusznika, " \
				+ "dodajesz dodatkowe kości obrażeń (1k6 na poz. 1, rośnie o 1k6 co 2 poziomy).",
				0, ClassFeatureData.RestType.NONE, "action",
				{"sneak_attack_dice": 1, "sneak_dice_sides": 6}),
			_f("thieves_cant", "Złodziejski Slang", ClassFeatureData.FeatureType.PASSIVE,
				"Znasz tajny język złodziei i przemytników. Możesz ukrywać wiadomości w zwykłej mowie.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		2: [
			_f("cunning_action", "Sprytna Akcja", ClassFeatureData.FeatureType.ACTIVE,
				"Jako akcja bonusowa możesz: Dash, Disengage lub Hide.",
				0, ClassFeatureData.RestType.NONE, "bonus_action"),
		],
		3: [
			_f("roguish_archetype", "Archetyp Łotrzyka", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz archetyp: Thief (szybkie ręce), Assassin (trafienia krytyczne z zaskoczenia), " \
				+ "Arcane Trickster (magia iluzji), Mastermind (pomoc z dystansu).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		4: [_asi("asi_rogue_4")],
		5: [
			_f("uncanny_dodge", "Niesamowity Unik", ClassFeatureData.FeatureType.REACTION,
				"Gdy widzialny napastnik trafi cię atakiem, możesz reakcją zmniejszyć obrażenia o połowę.",
				0, ClassFeatureData.RestType.NONE, "reaction"),
		],
		6: [
			_f("expertise_2", "Ekspertyza II", ClassFeatureData.FeatureType.PASSIVE,
				"Wybierz kolejne 2 umiejętności – podwajasz ich bonus biegłości.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"expertise_count": 2}),
		],
		7: [
			_f("evasion", "Unik", ClassFeatureData.FeatureType.PASSIVE,
				"Gdy rzut obronny DEX pozwala uniknąć połowy obrażeń obszarowych: " \
				+ "sukces = brak obrażeń, niepowodzenie = połowa obrażeń.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		8: [_asi("asi_rogue_8")],
	}

# ── KLERYK ────────────────────────────────────────────────────────────
static func _cleric_features() -> Dictionary:
	return {
		1: [
			_f("spellcasting_cleric", "Rzucanie Czarów (Kleryk)", ClassFeatureData.FeatureType.PASSIVE,
				"Rzucasz czary z listy Kleryka. Atrybut: Mądrość. " \
				+ "Przygotowujesz modyfikator WIS + poziom czarów dziennie.",
				0, ClassFeatureData.RestType.NONE, "action"),
			_f("divine_domain", "Boska Domena", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz Domenę boga: Życie (leczenie), Światło (wywołanie), Wiedza (historia/arcana), " \
				+ "Trickery (Charisma/Deception), War (atak/Combat).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		2: [
			_f("channel_divinity_1", "Kanał Boskości (1/odpoczynek)", ClassFeatureData.FeatureType.ACTIVE,
				"Turn Undead: nieumarłe w 30 stopach muszą zdać rzut WIS lub uciekają przez 1 minutę. " \
				+ "Efekty Domeny dają dodatkowe użycia.",
				1, ClassFeatureData.RestType.SHORT_REST, "action"),
			_f("turn_undead", "Odpędzenie Nieumarłych", ClassFeatureData.FeatureType.ACTIVE,
				"Jako akcja: nieumarłe w 30 stopach które nie zdadzą rzutu WIS muszą uciekać od ciebie przez 1 minutę.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"turn_undead": true}),
		],
		4: [_asi("asi_cleric_4")],
		5: [
			_f("destroy_undead", "Zniszczenie Nieumarłych (CR ≤ 1/2)", ClassFeatureData.FeatureType.PASSIVE,
				"Nieumarłe z CR ≤ 1/2 zamiast uciekać są niszczone przez Turn Undead.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		6: [
			_f("channel_divinity_2", "Kanał Boskości (2/odpoczynek)", ClassFeatureData.FeatureType.PASSIVE,
				"Możesz teraz używać Kanału Boskości dwa razy między odpoczynkami.",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("divine_domain_6", "Cecha Domeny (poz. 6)", ClassFeatureData.FeatureType.PASSIVE,
				"Cecha wynikająca z wybranej Boskiej Domeny.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		8: [_asi("asi_cleric_8")],
		9: [
			_f("destroy_undead_cr1", "Zniszczenie Nieumarłych (CR ≤ 1)", ClassFeatureData.FeatureType.PASSIVE,
				"Nieumarłe z CR ≤ 1 są teraz niszczone przez Turn Undead.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		10: [
			_f("divine_intervention", "Boska Interwencja", ClassFeatureData.FeatureType.ACTIVE,
				"Wzywasz swojego boga o pomoc. Szansa sukcesu równa poziomowi (%): rzucisz k100. " \
				+ "Powodzenie: bóg wysyła pomoc (efekt czaru lub inną łaskę). Raz na długi odpoczynek po sukcesie.",
				1, ClassFeatureData.RestType.LONG_REST, "action"),
		],
	}

# ── TROPICIEL ─────────────────────────────────────────────────────────
static func _ranger_features() -> Dictionary:
	return {
		1: [
			_f("favored_enemy", "Ulubiony Wróg", ClassFeatureData.FeatureType.PASSIVE,
				"Wybierz typ wroga (np. Nieumarłe, Humanoidy, Demony). Przewaga do śledzenia, " \
				+ "wiedza o nim (dodatkowy język), Historia/Natura dotycząca tego typu.",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("natural_explorer", "Naturalny Odkrywca", ClassFeatureData.FeatureType.PASSIVE,
				"Wybierz typ terenu (las, loch, wybrzeże). W tym terenie: podwojona prędkość podróży, " \
				+ "brak dezorientacji w dziczy, brak niekorzyści do Stealth przy szybkim marszu.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		2: [
			_f("fighting_style_ranger", "Styl Walki (Tropiciel)", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz: Archery (+2 ataki dystansowe), Defense (+1 AC), Two-Weapon Fighting.",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("spellcasting_ranger", "Rzucanie Czarów (Tropiciel)", ClassFeatureData.FeatureType.PASSIVE,
				"Rzucasz czary z listy Tropiciela. Atrybut: Mądrość.",
				0, ClassFeatureData.RestType.NONE, "action"),
		],
		3: [
			_f("ranger_archetype", "Archetyp Tropiciela", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz: Hunter (Colossus Slayer/Giant Killer/Horde Breaker), " \
				+ "Beast Master (zwierzęcy kompan), Gloom Stalker (ciemność).",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("primeval_awareness", "Pierwotna Świadomość", ClassFeatureData.FeatureType.ACTIVE,
				"Wydaj slot czaru 1. kręgu: poczujesz obecność zaklinanych, wróżbiarskich, " \
				+ "nieziemskich, nieumarłych lub shapechanger w promieniu 1 mili przez 1 minutę.",
				0, ClassFeatureData.RestType.NONE, "action"),
		],
		4: [_asi("asi_ranger_4")],
		5: [
			_f("extra_attack_ranger", "Dodatkowy Atak", ClassFeatureData.FeatureType.PASSIVE,
				"Atakujesz dwukrotnie podczas akcji Atak.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"extra_attacks": 1}),
		],
		6: [
			_f("favored_enemy_2", "Ulubiony Wróg II", ClassFeatureData.FeatureType.PASSIVE,
				"Wybierz drugi typ Ulubionego Wroga i dodatkowy język.",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("natural_explorer_2", "Naturalny Odkrywca II", ClassFeatureData.FeatureType.PASSIVE,
				"Wybierz drugi typ terenu.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		8: [_asi("asi_ranger_8")],
	}

# ── PALADYN ───────────────────────────────────────────────────────────
static func _paladin_features() -> Dictionary:
	return {
		1: [
			_f("divine_sense", "Boski Zmysł", ClassFeatureData.FeatureType.ACTIVE,
				"Do końca następnej tury wyczuwasz obecność zła/dobra/nieziemskiego w promieniu 60 stóp. " \
				+ "Użycia: 1 + modyfikator CHA. Odnawia się po długim odpoczynku.",
				0, ClassFeatureData.RestType.LONG_REST, "action",
				{"uses_equals_cha_plus_one": true}),
			_f("lay_on_hands", "Nałożenie Rąk", ClassFeatureData.FeatureType.ACTIVE,
				"Pula HP do leczenia dotykiem: poziom × 5. Możesz też wydać 5 HP z puli by leczyć chorobę/truciznę. " \
				+ "Odnawia się po długim odpoczynku.",
				0, ClassFeatureData.RestType.LONG_REST, "action",
				{"heal_pool_equals_level_times_5": true}),
		],
		2: [
			_f("fighting_style_paladin", "Styl Walki (Paladyn)", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz: Defense (+1 AC), Dueling (+2 obrażeń), Great Weapon Fighting.",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("spellcasting_paladin", "Rzucanie Czarów (Paladyn)", ClassFeatureData.FeatureType.PASSIVE,
				"Rzucasz czary z listy Paladyna. Atrybut: Charyzma.",
				0, ClassFeatureData.RestType.NONE, "action"),
			_f("divine_smite", "Boski Grom", ClassFeatureData.FeatureType.ACTIVE,
				"Po trafieniu bronią melee, wydaj slot czaru by zadać dodatkowe obrażenia radiant: " \
				+ "2k8 za 1. krąg, +1k8 za każdy wyższy krąg. +1k8 dodatkowe vs nieumarłe/byty.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"smite_dice": "slot_level_plus_1_d8", "bonus_vs_undead": true}),
		],
		3: [
			_f("divine_health", "Boskie Zdrowie", ClassFeatureData.FeatureType.PASSIVE,
				"Odporność na choroby (immunitet).",
				0, ClassFeatureData.RestType.NONE, "free",
				{"immune_disease": true}),
			_f("sacred_oath", "Święta Przysięga", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz przysięgę: Devotion (ochrona i dobro), Ancients (natura i życie), " \
				+ "Vengeance (kara i ściganie zła), Conquest (tyrania i porządek).",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("channel_divinity_paladin", "Kanał Boskości (Paladyn)", ClassFeatureData.FeatureType.ACTIVE,
				"Użycie Kanału Boskości zależy od wybranej Przysięgi. " \
				+ "Raz na krótki/długi odpoczynek.",
				1, ClassFeatureData.RestType.SHORT_REST, "action"),
		],
		4: [_asi("asi_paladin_4")],
		5: [
			_f("extra_attack_paladin", "Dodatkowy Atak", ClassFeatureData.FeatureType.PASSIVE,
				"Atakujesz dwukrotnie podczas akcji Atak.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"extra_attacks": 1}),
		],
		6: [
			_f("aura_of_protection", "Aura Ochrony", ClassFeatureData.FeatureType.PASSIVE,
				"Ty i przyjazne istoty w promieniu 10 stóp dodajecie modyfikator CHA (min. +1) " \
				+ "do wszystkich rzutów obronnych, o ile jesteś przytomny.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"aura_range": 10, "bonus_saving_throws_cha": true}),
		],
		8: [_asi("asi_paladin_8")],
		10: [
			_f("aura_of_courage", "Aura Odwagi", ClassFeatureData.FeatureType.PASSIVE,
				"Ty i przyjazne istoty w promieniu 10 stóp nie mogą być przestraszone " \
				+ "dopóki jesteś przytomny.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"aura_range": 10, "immune_frightened": true}),
		],
	}

# ── BARBARZYŃCA ───────────────────────────────────────────────────────
static func _barbarian_features() -> Dictionary:
	return {
		1: [
			_f("rage", "Furia", ClassFeatureData.FeatureType.TOGGLE,
				"Wejdź w furię jako akcja bonusowa: +2 do melee obrażeń (rośnie), " \
				+ "odporność na fizyczne obrażenia (tnące/kłute/obuchowe). Trwa 1 minutę. " \
				+ "Użycia: 2 na poz. 1 (rośnie do 6 na poz. 17). Długi odpoczynek.",
				2, ClassFeatureData.RestType.LONG_REST, "bonus_action",
				{"damage_bonus": 2, "resistance_physical": true, "duration_rounds": 10}),
			_f("unarmored_defense_barb", "Obrona bez Zbroi (Barbarzyńca)", ClassFeatureData.FeatureType.PASSIVE,
				"Bez zbroi i tarczy twoje AC = 10 + modyfikator DEX + modyfikator CON.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"ac_formula": "10+dex+con"}),
		],
		2: [
			_f("reckless_attack", "Atak na Oślep", ClassFeatureData.FeatureType.ACTIVE,
				"Pierwszy atak w turze z przewagą, ale wszystkie ataki na ciebie do początku " \
				+ "następnej tury też mają przewagę.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"grant_advantage": true, "grant_disadvantage_to_defense": true}),
			_f("danger_sense", "Zmysł Niebezpieczeństwa", ClassFeatureData.FeatureType.PASSIVE,
				"Przewaga do rzutów DEX vs widzialne pułapki, zaklęcia obszarowe itp. " \
				+ "Nie działa gdy oślepiony/ogłuszony/unieruchomiony.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"advantage_dex_saves_traps": true}),
		],
		3: [
			_f("primal_path", "Pierwotna Ścieżka", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz ścieżkę: Berserker (Frenzy – atak bonus podczas furii), " \
				+ "Totem Warrior (zwierzęce moce), Ancestral Guardian (duchy przodków).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		4: [_asi("asi_barb_4")],
		5: [
			_f("extra_attack_barb", "Dodatkowy Atak", ClassFeatureData.FeatureType.PASSIVE,
				"Atakujesz dwukrotnie podczas akcji Atak.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"extra_attacks": 1}),
			_f("fast_movement", "Szybki Ruch", ClassFeatureData.FeatureType.PASSIVE,
				"+10 do prędkości gdy nie masz zbroi ciężkiej.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"speed_bonus": 10}),
		],
		7: [
			_f("feral_instinct", "Dzikie Instynkty", ClassFeatureData.FeatureType.PASSIVE,
				"Przewaga do rzutów Inicjatywy. Możesz wejść w furię jako reakcja na zaskoczenie, " \
				+ "i działać normalnie w pierwszej rundzie.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"advantage_initiative": true}),
		],
		8: [_asi("asi_barb_8")],
		9: [
			_f("brutal_critical_1", "Brutalne Trafienie Kryt. I", ClassFeatureData.FeatureType.PASSIVE,
				"Przy krytyku rzucasz 1 dodatkową kość obrażeń broni.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"crit_extra_weapon_dice": 1}),
		],
	}

# ── BARD ──────────────────────────────────────────────────────────────
static func _bard_features() -> Dictionary:
	return {
		1: [
			_f("spellcasting_bard", "Rzucanie Czarów (Bard)", ClassFeatureData.FeatureType.PASSIVE,
				"Rzucasz czary z listy Barda. Atrybut: Charyzma. Znasz 4 czary 1. kręgu i 2 cantripy.",
				0, ClassFeatureData.RestType.NONE, "action"),
			_f("bardic_inspiration", "Natchnienie Barda", ClassFeatureData.FeatureType.ACTIVE,
				"Jako akcja bonusowa, daj sojusznikowi w 60 stopach kość natchnienia (1k6). " \
				+ "Może jej użyć w ciągu 10 minut do dowolnego rzutu. Użycia: mod. CHA. Długi odpoczynek.",
				0, ClassFeatureData.RestType.LONG_REST, "bonus_action",
				{"inspiration_dice": "1d6", "uses_equals_cha_mod": true}),
		],
		2: [
			_f("jack_of_all_trades", "Złota Rączka", ClassFeatureData.FeatureType.PASSIVE,
				"Dodajesz połowę bonusu biegłości (zaokrąglone w dół) do każdego rzutu umiejętności " \
				+ "w której nie masz biegłości.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"half_prof_all_skills": true}),
			_f("song_of_rest", "Pieśń Wypoczynku (1k6)", ClassFeatureData.FeatureType.PASSIVE,
				"Podczas krótkiego odpoczynku twoja muzyka pomaga: przyjazne istoty leczą +1k6 HP " \
				+ "gdy użyją Kości Życia.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"rest_heal_bonus_dice": "1d6"}),
		],
		3: [
			_f("bard_college", "Kolegium Bardów", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz kolegium: Lore (bonus umiejętności, Cutting Words), " \
				+ "Valor (walczący bard, Combat Inspiration), Glamour (magia fey).",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("expertise_bard", "Ekspertyza (Bard)", ClassFeatureData.FeatureType.PASSIVE,
				"Wybierz 2 umiejętności z biegłości – podwajasz ich bonus.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"expertise_count": 2}),
		],
		4: [_asi("asi_bard_4")],
		5: [
			_f("bardic_inspiration_d8", "Natchnienie Barda (1k8)", ClassFeatureData.FeatureType.PASSIVE,
				"Kości natchnienia rosną do 1k8.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"inspiration_dice": "1d8"}),
			_f("font_of_inspiration", "Zdrój Natchnienia", ClassFeatureData.FeatureType.PASSIVE,
				"Kości natchnienia odnawiają się teraz po krótkim lub długim odpoczynku.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		6: [
			_f("countercharm", "Kontrczar Muzyczny", ClassFeatureData.FeatureType.ACTIVE,
				"Jako akcja zacznij grać: przyjazne istoty w promieniu 30 stóp mają przewagę " \
				+ "do rzutów vs Charm i Frightened. Trwa dopóki nie przestaniesz grać.",
				0, ClassFeatureData.RestType.NONE, "action"),
		],
		8: [_asi("asi_bard_8")],
		10: [
			_f("magical_secrets_10", "Magiczne Sekrety", ClassFeatureData.FeatureType.PASSIVE,
				"Poznaj 2 czary z DOWOLNEJ listy czarów (do poziomu który możesz rzucić).",
				0, ClassFeatureData.RestType.NONE, "free",
				{"learn_any_spells": 2}),
			_f("bardic_inspiration_d10", "Natchnienie Barda (1k10)", ClassFeatureData.FeatureType.PASSIVE,
				"Kości natchnienia rosną do 1k10.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"inspiration_dice": "1d10"}),
		],
	}

# ── DRUID ─────────────────────────────────────────────────────────────
static func _druid_features() -> Dictionary:
	return {
		1: [
			_f("druidic", "Język Druidów", ClassFeatureData.FeatureType.PASSIVE,
				"Znasz tajny język druidów. Możesz pozostawiać ukryte wiadomości w naturze.",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("spellcasting_druid", "Rzucanie Czarów (Druid)", ClassFeatureData.FeatureType.PASSIVE,
				"Rzucasz czary z listy Druida. Atrybut: Mądrość. " \
				+ "Przygotowujesz mod. WIS + poziom czarów dziennie.",
				0, ClassFeatureData.RestType.NONE, "action"),
		],
		2: [
			_f("wild_shape", "Dzika Postać", ClassFeatureData.FeatureType.ACTIVE,
				"Transformujesz się w zwierzę (CR ≤ 1/4 na poz. 2, CR ≤ 1/2 na poz. 4, " \
				+ "CR ≤ 1 na poz. 8). Trwa godz. × połowa poziomu. 2 razy/odpoczynek krótki.",
				2, ClassFeatureData.RestType.SHORT_REST, "bonus_action",
				{"transform_beast": true}),
			_f("druid_circle", "Krąg Druidów", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz Krąg: Land (bonus czary terenu), Moon (potężniejsza Dzika Postać), " \
				+ "Dreams (fey magia), Spores (grzyby i nekromancja).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		4: [_asi("asi_druid_4")],
		8: [_asi("asi_druid_8")],
		10: [
			_f("hide_in_plain_sight_druid", "Ukrycie w Naturze", ClassFeatureData.FeatureType.ACTIVE,
				"Nie możesz być magicznie śledzony/wykrywany przez Scryi i magię dywenacji.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
	}

# ── MNICH ─────────────────────────────────────────────────────────────
static func _monk_features() -> Dictionary:
	return {
		1: [
			_f("unarmored_defense_monk", "Obrona bez Zbroi (Mnich)", ClassFeatureData.FeatureType.PASSIVE,
				"Bez zbroi i tarczy: AC = 10 + DEX + WIS.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"ac_formula": "10+dex+wis"}),
			_f("martial_arts", "Sztuki Walki", ClassFeatureData.FeatureType.PASSIVE,
				"Z broniami mnich (shortsword, proste) i gołymi pięściami: " \
				+ "użyj DEX zamiast STR do ataków i obrażeń, kości obrażeń = 1k4 (rośnie), " \
				+ "bonus: jeden gołopięsty atak po ataku bronią jako akcja bonusowa.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"martial_arts_dice": "1d4"}),
		],
		2: [
			_f("ki", "Ki", ClassFeatureData.FeatureType.PASSIVE,
				"Ki = poziom. Odnawia się po krótkim odpoczynku. Wydawaj ki na specjalne akcje.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"ki_pool_equals_level": true}),
			_f("flurry_of_blows", "Nawałnica Ciosów", ClassFeatureData.FeatureType.ACTIVE,
				"Wydaj 1 ki po akcji Atak: wykonaj 2 dodatkowe ataki gołymi pięściami jako akcja bonus.",
				0, ClassFeatureData.RestType.NONE, "bonus_action",
				{"ki_cost": 1, "extra_unarmed_attacks": 2}),
			_f("patient_defense", "Obrona Cierpliwości", ClassFeatureData.FeatureType.ACTIVE,
				"Wydaj 1 ki: podejmij akcję Dodge jako akcja bonusowa.",
				0, ClassFeatureData.RestType.NONE, "bonus_action",
				{"ki_cost": 1, "grant_dodge": true}),
			_f("step_of_wind", "Krok Wiatru", ClassFeatureData.FeatureType.ACTIVE,
				"Wydaj 1 ki: podejmij akcję Dash lub Disengage jako akcja bonusowa. Skok ×2.",
				0, ClassFeatureData.RestType.NONE, "bonus_action",
				{"ki_cost": 1}),
			_f("unarmored_movement", "Ruch bez Zbroi", ClassFeatureData.FeatureType.PASSIVE,
				"Prędkość +10 stóp bez zbroi i tarczy (rośnie o +5 co 4 poziomy).",
				0, ClassFeatureData.RestType.NONE, "free",
				{"speed_bonus": 10}),
		],
		3: [
			_f("monastic_tradition", "Klasztorna Tradycja", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz tradycję: Open Hand (pchnięcia i unieruchomienia), Shadow (ciemność i telportacja), " \
				+ "Four Elements (magia żywiołów), Kensei (broń artystyczna).",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("deflect_missiles", "Odchylenie Pocisków", ClassFeatureData.FeatureType.REACTION,
				"Reakcja na trafienie przez dystansowy atak: zmniejsz obrażenia o 1k10 + DEX + poziom. " \
				+ "Jeśli obrażenia = 0, złap pocisk i rzuć go za 1 ki jako atak.",
				0, ClassFeatureData.RestType.NONE, "reaction"),
		],
		4: [_asi("asi_monk_4"), _f("slow_fall", "Powolne Opadanie", ClassFeatureData.FeatureType.REACTION,
				"Reakcja podczas upadku: zmniejsz obrażenia z upadku o 5 × poziom.",
				0, ClassFeatureData.RestType.NONE, "reaction")],
		5: [
			_f("extra_attack_monk", "Dodatkowy Atak", ClassFeatureData.FeatureType.PASSIVE,
				"Atakujesz dwukrotnie podczas akcji Atak.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"extra_attacks": 1}),
			_f("stunning_strike", "Ogłuszający Cios", ClassFeatureData.FeatureType.ACTIVE,
				"Po trafieniu w melee wydaj 1 ki: wróg rzuca CON save (DC = 8+Prof+WIS). " \
				+ "Porażka: ogłuszony do końca twojej następnej tury.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"ki_cost": 1, "apply_condition": GameEnums.Condition.STUNNED}),
		],
	}

# ── ZAKLINACZ ─────────────────────────────────────────────────────────
static func _warlock_features() -> Dictionary:
	return {
		1: [
			_f("otherworldly_patron", "Pozaziemski Patron", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz patrona: The Fiend (piekielna moc), The Archfey (fey magia), " \
				+ "The Great Old One (aberracje, telepata), Celestial (uzdrowiciel), Hexblade (broń cienia).",
				0, ClassFeatureData.RestType.NONE, "free"),
			_f("pact_magic", "Magia Paktu", ClassFeatureData.FeatureType.PASSIVE,
				"Sloty czarów wracają po KRÓTKIM odpoczynku. Na 1-10 poziomie wszystkie sloty " \
				+ "są tego samego wysokiego poziomu (rośnie co 2 poz). Maksymalnie 2-4 sloty.",
				0, ClassFeatureData.RestType.NONE, "action",
				{"pact_magic": true}),
		],
		2: [
			_f("eldritch_invocations", "Diaboliczne Inwokacje", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz 2 Inwokacje spośród dostępnych (np. Agonizing Blast, Devil's Sight, " \
				+ "Misty Visions, Armor of Shadows, Repelling Blast). Więcej co 2 poziomy.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		3: [
			_f("pact_boon", "Dar Paktu", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz dar: Pact of the Chain (znajomy do ataków), " \
				+ "Pact of the Blade (magiczna broń), Pact of the Tome (Księga Cieni z 3 cantripami).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		4: [_asi("asi_warlock_4")],
		5: [
			_f("contact_patron", "Kontakt z Patronem", ClassFeatureData.FeatureType.ACTIVE,
				"Cecha wynikająca z wybranego Patrona na 5. poziomie.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		8: [_asi("asi_warlock_8")],
	}

# ── CZAROWNIK ─────────────────────────────────────────────────────────
static func _sorcerer_features() -> Dictionary:
	return {
		1: [
			_f("spellcasting_sorcerer", "Rzucanie Czarów (Czarownik)", ClassFeatureData.FeatureType.PASSIVE,
				"Rzucasz czary z listy Czarownika. Atrybut: Charyzma. " \
				+ "Znasz 2 cantripy i 2 czary 1. kręgu na poz. 1.",
				0, ClassFeatureData.RestType.NONE, "action"),
			_f("sorcerous_origin", "Czarodziejskie Pochodzenie", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz źródło mocy: Draconic Bloodline (smocza krew), Wild Magic (chaos), " \
				+ "Divine Soul (boski wybraniec), Storm Sorcery (burza).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		2: [
			_f("font_of_magic", "Zdrój Magii", ClassFeatureData.FeatureType.PASSIVE,
				"Punkty Czarodziejstwa = poziom. Używaj do tworzenia slotów czarów lub wydawania " \
				+ "na Metamagię. Sloty wracają po długim odpoczynku, czarodziejstwo po krótkim.",
				0, ClassFeatureData.RestType.NONE, "free",
				{"sorcery_points_equals_level": true}),
		],
		3: [
			_f("metamagic", "Metamagia", ClassFeatureData.FeatureType.CHOICE,
				"Wybierz 2 opcje Metamagii: Careful (ocal sojuszników), Distant (2× zasięg), " \
				+ "Empowered (przerzuć kości obrażeń), Extended (2× czas trwania), " \
				+ "Heightened (niekorzyść do rzutu obronnego), Quickened (cast jako bonus action), " \
				+ "Subtle (bez gestów i słów), Twinned (rzuć na 2 cele).",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
		4: [_asi("asi_sorc_4")],
		8: [_asi("asi_sorc_8")],
		10: [
			_f("metamagic_2", "Metamagia II", ClassFeatureData.FeatureType.CHOICE,
				"Naucz się dodatkowej opcji Metamagii.",
				0, ClassFeatureData.RestType.NONE, "free"),
		],
	}

# ═══════════════════════════════════════════════════════════════════════
# GŁÓWNE API
# ═══════════════════════════════════════════════════════════════════════

## Zwraca sloty czarów dla danej klasy i poziomu
static func get_spell_slots(char_class: GameEnums.CharClass, level: int) -> Dictionary:
	var clamped := clampi(level, 0, 20)
	match char_class:
		GameEnums.CharClass.WIZARD, GameEnums.CharClass.CLERIC, \
		GameEnums.CharClass.DRUID, GameEnums.CharClass.SORCERER, \
		GameEnums.CharClass.BARD:
			return FULL_CASTER_SLOTS[clamped].duplicate()
		GameEnums.CharClass.PALADIN, GameEnums.CharClass.RANGER:
			return HALF_CASTER_SLOTS[clamped].duplicate()
		GameEnums.CharClass.WARLOCK:
			return WARLOCK_SLOTS[clamped].duplicate()
	return {}

## Sprawdza czy klasa jest pełnym rzucającym
static func is_full_caster(char_class: GameEnums.CharClass) -> bool:
	return char_class in [
		GameEnums.CharClass.WIZARD, GameEnums.CharClass.CLERIC,
		GameEnums.CharClass.DRUID,  GameEnums.CharClass.SORCERER,
		GameEnums.CharClass.BARD,
	]

static func is_half_caster(char_class: GameEnums.CharClass) -> bool:
	return char_class in [GameEnums.CharClass.PALADIN, GameEnums.CharClass.RANGER]

static func is_caster(char_class: GameEnums.CharClass) -> bool:
	return is_full_caster(char_class) or is_half_caster(char_class) \
		or char_class == GameEnums.CharClass.WARLOCK

## Zwraca atrybut rzucania dla klasy
static func get_spellcasting_attribute(char_class: GameEnums.CharClass) -> String:
	return SPELLCASTING_ABILITY.get(char_class, "")

## Zwraca wszystkie cechy dla danej klasy na poziomach 1–level
static func get_features_up_to_level(char_class: GameEnums.CharClass, level: int) -> Array[ClassFeatureData]:
	var all_feats := get_features_for_class(char_class)
	var result: Array[ClassFeatureData] = []
	for lvl in range(1, level + 1):
		if all_feats.has(lvl):
			for feat_data in all_feats[lvl]:
				result.append(_build_feature(feat_data, char_class))
	return result

## Inicjalizuje CharacterStats zgodnie z klasą i poziomem
static func setup_character(stats: CharacterStats) -> void:
	# Sloty czarów
	var slots := get_spell_slots(stats.char_class, stats.level)
	stats.spell_slots_max = slots
	stats.spell_slots_current = slots.duplicate()

	# Atrybut rzucania
	stats.spellcasting_ability = get_spellcasting_attribute(stats.char_class)

	# Rzuty obronne
	var saves := SAVING_THROW_PROFICIENCIES.get(stats.char_class, []) as Array
	stats.saving_throw_proficiencies.clear()
	for s in saves:
		stats.saving_throw_proficiencies.append(s)

	# Bonus biegłości
	stats.proficiency_bonus = stats.calculate_proficiency_bonus()

	# HP
	stats.max_hp = stats.calculate_max_hp()
	stats.current_hp = stats.max_hp

	# Cechy klasy
	stats.class_features = get_features_up_to_level(stats.char_class, stats.level)

# ═══════════════════════════════════════════════════════════════════════
# HELPERS WEWNĘTRZNE
# ═══════════════════════════════════════════════════════════════════════

## Tworzy słownik opisu cechy (uproszczony format wewnętrzny)
static func _f(id: String, name: String,
		ftype: ClassFeatureData.FeatureType, desc: String,
		max_uses: int, rest: ClassFeatureData.RestType,
		action: String, effect: Dictionary = {}) -> Dictionary:
	return {
		"id": id, "name": name, "type": ftype, "desc": desc,
		"max_uses": max_uses, "rest": rest, "action": action, "effect": effect
	}

## Skrót: Wzrost Atrybutu / Feat
static func _asi(id: String) -> Dictionary:
	return _f(id, "Wzrost Atrybutu / Feat", ClassFeatureData.FeatureType.CHOICE,
		"Zwiększ jeden atrybut o 2 lub dwa atrybuty o 1 (max 20), " \
		+ "albo weź cechę specjalną (Feat).",
		0, ClassFeatureData.RestType.NONE, "free")

## Buduje ClassFeatureData z Dictionary
static func _build_feature(data: Dictionary, char_class: GameEnums.CharClass) -> ClassFeatureData:
	var feat := ClassFeatureData.new()
	feat.feature_id    = data.get("id", "")
	feat.feature_name  = data.get("name", "")
	feat.description   = data.get("desc", "")
	feat.feature_type  = data.get("type", ClassFeatureData.FeatureType.PASSIVE)
	feat.max_uses      = data.get("max_uses", 0)
	feat.rest_type     = data.get("rest", ClassFeatureData.RestType.NONE)
	feat.action_cost   = data.get("action", "free")
	feat.effect        = data.get("effect", {})
	feat.char_class    = char_class
	return feat
