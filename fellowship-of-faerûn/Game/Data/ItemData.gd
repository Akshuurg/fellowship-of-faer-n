## ItemData.gd
## Definicja przedmiotu – broń, pancerz, eliksir, zwój, przedmiot questowy itp.
class_name ItemData
extends Resource

# ── OGÓLNE ────────────────────────────────────────────────────────────
@export var item_id: String = ""
@export var item_name: String = ""
@export var description: String = ""
@export var item_type: GameEnums.ItemType = GameEnums.ItemType.WEAPON
@export var icon: Texture2D = null
@export var model_scene: PackedScene = null

# ── EKONOMIA ──────────────────────────────────────────────────────────
@export_group("Ekonomia")
@export var value_gp: int = 0        # Wartość w złotych monetach
@export var weight: float = 1.0      # Waga w funtach
@export var stackable: bool = false  # Czy można łączyć w stosy (np. strzały, mikstury)
@export var stack_count: int = 1

# ── MAGICZNE WŁAŚCIWOŚCI ──────────────────────────────────────────────
@export_group("Magia")
@export var is_magical: bool = false
@export var requires_attunement: bool = false
@export var magic_bonus: int = 0      # +1, +2, +3 do ataków i obrażeń
@export var special_properties: Dictionary = {}  # Klucz-wartość dla unikalnych efektów

# ── BROŃ ──────────────────────────────────────────────────────────────
@export_group("Broń")
@export var weapon_type: GameEnums.WeaponType = GameEnums.WeaponType.SHORTSWORD
@export var damage_dice_count: int = 1
@export var damage_dice_sides: int = 6
@export var damage_bonus: int = 0
@export var damage_type: GameEnums.DamageType = GameEnums.DamageType.SLASHING
@export var weapon_properties: Array[int] = []   # GameEnums.WeaponProperty
@export var weapon_range_normal: int = 5         # w stopach (melee = 5)
@export var weapon_range_long: int = 5
@export var extra_damage_dice: int = 0           # Dodatkowe kości (np. Flame Tongue)
@export var extra_damage_sides: int = 6
@export var extra_damage_type: GameEnums.DamageType = GameEnums.DamageType.FIRE

# ── PANCERZ ───────────────────────────────────────────────────────────
@export_group("Pancerz")
@export var armor_type: GameEnums.ArmorType = GameEnums.ArmorType.LIGHT
@export var armor_class_base: int = 11
@export var max_dex_bonus: int = 99    # 99 = brak limitu (pancerze lekkie)
@export var strength_requirement: int = 0
@export var stealth_disadvantage: bool = false

# ── ELIKSIRY / ZWOJE ──────────────────────────────────────────────────
@export_group("Eliksiry i Zwoje")
@export var heal_dice_count: int = 0
@export var heal_dice_sides: int = 4
@export var heal_bonus: int = 0
@export var duration_rounds: int = 0   # 0 = chwilowe
@export var linked_spell_id: String = ""  # Dla zwojów – ID czaru

# ─────────────────────────────────────────────────────────────────────
# METODY POMOCNICZE
# ─────────────────────────────────────────────────────────────────────

func is_weapon() -> bool:
	return item_type == GameEnums.ItemType.WEAPON

func is_armor() -> bool:
	return item_type == GameEnums.ItemType.ARMOR or item_type == GameEnums.ItemType.SHIELD

func is_consumable() -> bool:
	return item_type == GameEnums.ItemType.POTION or item_type == GameEnums.ItemType.SCROLL or item_type == GameEnums.ItemType.FOOD

func is_quest_item() -> bool:
	return item_type == GameEnums.ItemType.QUEST_ITEM

func get_damage_string() -> String:
	if not is_weapon():
		return ""
	var s := "%dd%d" % [damage_dice_count, damage_dice_sides]
	if damage_bonus + magic_bonus > 0:
		s += "+%d" % (damage_bonus + magic_bonus)
	elif damage_bonus + magic_bonus < 0:
		s += "%d" % (damage_bonus + magic_bonus)
	if extra_damage_dice > 0:
		s += " + %dd%d %s" % [extra_damage_dice, extra_damage_sides,
			GameEnums.DamageType.keys()[extra_damage_type].capitalize()]
	return s

func get_heal_string() -> String:
	if heal_dice_count == 0 and heal_bonus == 0:
		return ""
	var s := ""
	if heal_dice_count > 0:
		s = "%dd%d" % [heal_dice_count, heal_dice_sides]
	if heal_bonus > 0:
		s += "+%d" % heal_bonus
	return s

func get_item_type_name() -> String:
	return GameEnums.ItemType.keys()[item_type].capitalize().replace("_", " ")
