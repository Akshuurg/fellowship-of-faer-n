## CharacterStats.gd
## Statystyki postaci w stylu D&D 5e – używane przez graczy, NPC i wrogów.
class_name CharacterStats
extends Resource

# ── TOŻSAMOŚĆ ─────────────────────────────────────────────────────────
@export var character_name: String = ""
@export var race: GameEnums.Race = GameEnums.Race.HUMAN
@export var char_class: GameEnums.CharClass = GameEnums.CharClass.FIGHTER
@export var level: int = 1
@export var alignment: GameEnums.Alignment = GameEnums.Alignment.TRUE_NEUTRAL
@export var background: String = ""

# ── SZEŚĆ ATRYBUTÓW ───────────────────────────────────────────────────
@export_group("Atrybuty Podstawowe")
@export var strength: int = 10
@export var dexterity: int = 10
@export var constitution: int = 10
@export var intelligence: int = 10
@export var wisdom: int = 10
@export var charisma: int = 10

# ── PUNKTY ŻYCIA ──────────────────────────────────────────────────────
@export_group("Punkty Życia")
@export var max_hp: int = 10
@export var current_hp: int = 10
@export var temp_hp: int = 0

# ── OBRONA ────────────────────────────────────────────────────────────
@export_group("Obrona i Ruch")
@export var armor_class: int = 10
@export var initiative_bonus: int = 0
@export var speed: int = 30  # w stopach (30 = 9m)

# ── DOŚWIADCZENIE ─────────────────────────────────────────────────────
@export_group("Doświadczenie")
@export var experience_points: int = 0
@export var proficiency_bonus: int = 2

# ── UMIEJĘTNOŚCI ──────────────────────────────────────────────────────
@export_group("Umiejętności")
@export var proficient_skills: Array[String] = []
@export var expertise_skills: Array[String] = []  # podwojony bonus

# ── RZUTY OBRONNE ─────────────────────────────────────────────────────
@export_group("Rzuty Obronne – biegłość")
@export var saving_throw_proficiencies: Array[String] = []

# ── STANY ─────────────────────────────────────────────────────────────
@export_group("Stany Aktywne")
@export var active_conditions: Array[int] = []  # GameEnums.Condition

# ── ODPORNOŚCI ────────────────────────────────────────────────────────
@export_group("Odporności i Immunitet")
@export var damage_resistances: Array[int] = []   # GameEnums.DamageType
@export var damage_immunities: Array[int] = []    # GameEnums.DamageType
@export var condition_immunities: Array[int] = [] # GameEnums.Condition

# ── INNE ──────────────────────────────────────────────────────────────
@export_group("Inne")
@export var passive_perception: int = 10
@export var languages: Array[String] = ["Common"]
@export var portrait_texture: Texture2D = null
@export var description: String = ""

# ─────────────────────────────────────────────────────────────────────
# MODYFIKATORY ATRYBUTÓW
# ─────────────────────────────────────────────────────────────────────

func get_modifier(attribute_value: int) -> int:
	return floori((attribute_value - 10) / 2.0)

func str_mod() -> int: return get_modifier(strength)
func dex_mod() -> int: return get_modifier(dexterity)
func con_mod() -> int: return get_modifier(constitution)
func int_mod() -> int: return get_modifier(intelligence)
func wis_mod() -> int: return get_modifier(wisdom)
func cha_mod() -> int: return get_modifier(charisma)

# ─────────────────────────────────────────────────────────────────────
# BIEGŁOŚĆ I UMIEJĘTNOŚCI
# ─────────────────────────────────────────────────────────────────────

func calculate_proficiency_bonus() -> int:
	return ceili(level / 4.0) + 1

## Zwraca bonus do rzutu umiejętności (uwzględnia biegłość i ekspertyzę)
func get_skill_bonus(skill_name: String, base_attribute_value: int) -> int:
	var base = get_modifier(base_attribute_value)
	if expertise_skills.has(skill_name):
		return base + proficiency_bonus * 2
	elif proficient_skills.has(skill_name):
		return base + proficiency_bonus
	return base

## Zwraca bonus do rzutu obronnego
func get_saving_throw_bonus(attribute_name: String, attribute_value: int) -> int:
	var base = get_modifier(attribute_value)
	if saving_throw_proficiencies.has(attribute_name):
		return base + proficiency_bonus
	return base

# ─────────────────────────────────────────────────────────────────────
# PUNKTY ŻYCIA
# ─────────────────────────────────────────────────────────────────────

func get_hit_die() -> int:
	match char_class:
		GameEnums.CharClass.BARBARIAN:
			return 12
		GameEnums.CharClass.FIGHTER, GameEnums.CharClass.PALADIN, GameEnums.CharClass.RANGER:
			return 10
		GameEnums.CharClass.BARD, GameEnums.CharClass.CLERIC, GameEnums.CharClass.DRUID, \
		GameEnums.CharClass.MONK, GameEnums.CharClass.ROGUE, GameEnums.CharClass.WARLOCK:
			return 8
		GameEnums.CharClass.SORCERER, GameEnums.CharClass.WIZARD:
			return 6
		_:
			return 8

## Oblicza maksymalne HP według reguł D&D 5e
func calculate_max_hp() -> int:
	var hd: int = get_hit_die()
	var hp: int = hd + con_mod()           # Poziom 1: max kości
	for i in range(1, level):
		hp += ceili(hd / 2.0) + 1 + con_mod()  # Kolejne poziomy: średnia + CON
	return max(1, hp)

# ─────────────────────────────────────────────────────────────────────
# AKCJE BOJOWE
# ─────────────────────────────────────────────────────────────────────

func is_alive() -> bool:
	return current_hp > 0

func is_unconscious() -> bool:
	return current_hp <= 0

func take_damage(amount: int, damage_type: GameEnums.DamageType = GameEnums.DamageType.SLASHING) -> int:
	var actual_damage := amount
	if damage_immunities.has(damage_type):
		actual_damage = 0
	elif damage_resistances.has(damage_type):
		actual_damage = ceili(amount / 2.0)
	if temp_hp > 0:
		var absorbed := mini(temp_hp, actual_damage)
		temp_hp -= absorbed
		actual_damage -= absorbed
	current_hp = max(0, current_hp - actual_damage)
	return actual_damage

func heal(amount: int) -> int:
	var healed := mini(amount, max_hp - current_hp)
	current_hp += healed
	return healed

func add_temp_hp(amount: int) -> void:
	temp_hp = max(temp_hp, amount)  # Tymczasowe HP się nie sumują

# ─────────────────────────────────────────────────────────────────────
# POSTĘP POZIOMÓW
# ─────────────────────────────────────────────────────────────────────

const XP_THRESHOLDS: Array[int] = [
	0, 300, 900, 2700, 6500, 14000, 23000,
	34000, 48000, 64000, 85000, 100000,
	120000, 140000, 165000, 195000, 225000,
	265000, 305000, 355000
]

func get_xp_for_next_level() -> int:
	if level >= 20:
		return 0
	return XP_THRESHOLDS[level]

func can_level_up() -> bool:
	if level >= 20:
		return false
	return experience_points >= XP_THRESHOLDS[level]

# ─────────────────────────────────────────────────────────────────────
# STANY
# ─────────────────────────────────────────────────────────────────────

func add_condition(condition: GameEnums.Condition) -> void:
	if not active_conditions.has(condition) and not condition_immunities.has(condition):
		active_conditions.append(condition)

func remove_condition(condition: GameEnums.Condition) -> void:
	active_conditions.erase(condition)

func has_condition(condition: GameEnums.Condition) -> bool:
	return active_conditions.has(condition)

# ─────────────────────────────────────────────────────────────────────
# POMOCNICZE
# ─────────────────────────────────────────────────────────────────────

func get_race_name() -> String:
	return GameEnums.Race.keys()[race].capitalize().replace("_", " ")

func get_class_name_str() -> String:
	return GameEnums.CharClass.keys()[char_class].capitalize()

func get_alignment_name() -> String:
	const NAMES = {
		GameEnums.Alignment.LAWFUL_GOOD:    "Praworządny Dobry",
		GameEnums.Alignment.NEUTRAL_GOOD:   "Neutralny Dobry",
		GameEnums.Alignment.CHAOTIC_GOOD:   "Chaotyczny Dobry",
		GameEnums.Alignment.LAWFUL_NEUTRAL: "Praworządny Neutralny",
		GameEnums.Alignment.TRUE_NEUTRAL:   "Prawdziwie Neutralny",
		GameEnums.Alignment.CHAOTIC_NEUTRAL:"Chaotyczny Neutralny",
		GameEnums.Alignment.LAWFUL_EVIL:    "Praworządny Zły",
		GameEnums.Alignment.NEUTRAL_EVIL:   "Neutralny Zły",
		GameEnums.Alignment.CHAOTIC_EVIL:   "Chaotyczny Zły",
	}
	return NAMES.get(alignment, "Nieznane")
