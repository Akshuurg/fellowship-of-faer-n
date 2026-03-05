## SpellData.gd
## Definicja czaru – używana przez klasy caster i zwoje.
class_name SpellData
extends Resource

# ── IDENTYFIKACJA ─────────────────────────────────────────────────────
@export var spell_id: String = ""
@export var spell_name: String = ""
@export var description: String = ""
@export var school: GameEnums.SpellSchool = GameEnums.SpellSchool.EVOCATION
@export var level: int = 0           # 0 = cantrip, 1-9 = krągi

# ── PARAMETRY RZUCANIA ────────────────────────────────────────────────
@export_group("Parametry")
@export var casting_time: String = "1 akcja"
@export var spell_range: String = "60 stóp"
@export var components: String = "V, S"
@export var duration: String = "Chwilowe"
@export var concentration: bool = false
@export var ritual: bool = false
@export var area_of_effect: String = ""  # np. "20-stop. sfera", "15-stop. stożek"

# ── MECHANIKA OBRAŻEŃ ─────────────────────────────────────────────────
@export_group("Obrażenia")
@export var damage_dice_count: int = 0
@export var damage_dice_sides: int = 6
@export var damage_bonus: int = 0
@export var damage_type: GameEnums.DamageType = GameEnums.DamageType.FIRE
@export var saving_throw_attribute: String = ""  # "STR","DEX","CON","INT","WIS","CHA"
@export var attack_roll_required: bool = false

# ── LECZENIE ──────────────────────────────────────────────────────────
@export_group("Leczenie")
@export var heal_dice_count: int = 0
@export var heal_dice_sides: int = 8
@export var heal_bonus: int = 0

# ── STANY I EFEKTY ────────────────────────────────────────────────────
@export_group("Efekty")
@export var applies_conditions: Array[int] = []   # GameEnums.Condition
@export var removes_conditions: Array[int] = []   # GameEnums.Condition

# ── SKALOWANIE ────────────────────────────────────────────────────────
@export_group("Wyższe Kręgi (Upcasting)")
@export var upcast_damage_dice_per_slot: int = 0  # Dodatkowe kości obrażeń na poziom slotu
@export var upcast_heal_dice_per_slot: int = 0

# ── DOSTĘPNOŚĆ ────────────────────────────────────────────────────────
@export_group("Dostępność")
@export var available_to_classes: Array[int] = []  # GameEnums.CharClass

# ─────────────────────────────────────────────────────────────────────
# METODY POMOCNICZE
# ─────────────────────────────────────────────────────────────────────

func is_cantrip() -> bool:
	return level == 0

func is_damaging() -> bool:
	return damage_dice_count > 0 or damage_bonus > 0

func is_healing() -> bool:
	return heal_dice_count > 0 or heal_bonus > 0

func get_level_name() -> String:
	if is_cantrip():
		return "Cantrip"
	return "%d. Krąg" % level

func get_damage_string(slot_level: int = -1) -> String:
	if not is_damaging():
		return ""
	var dice := damage_dice_count
	if slot_level > level and upcast_damage_dice_per_slot > 0:
		dice += upcast_damage_dice_per_slot * (slot_level - level)
	var s := "%dd%d" % [dice, damage_dice_sides]
	if damage_bonus > 0:
		s += "+%d" % damage_bonus
	return s

func get_school_name() -> String:
	const NAMES := {
		GameEnums.SpellSchool.ABJURATION:    "Abjuracja",
		GameEnums.SpellSchool.CONJURATION:   "Koniunkcja",
		GameEnums.SpellSchool.DIVINATION:    "Wróżbiarstwo",
		GameEnums.SpellSchool.ENCHANTMENT:   "Zaklęcia",
		GameEnums.SpellSchool.EVOCATION:     "Wywoływanie",
		GameEnums.SpellSchool.ILLUSION:      "Iluzja",
		GameEnums.SpellSchool.NECROMANCY:    "Nekromancja",
		GameEnums.SpellSchool.TRANSMUTATION: "Transmutacja",
	}
	return NAMES.get(school, "Nieznana")
