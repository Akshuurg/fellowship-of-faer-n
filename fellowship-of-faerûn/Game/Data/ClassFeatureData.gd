## ClassFeatureData.gd
## Jedna cecha klasy (class feature) – pasywna lub aktywna zdolność klasowa.
## Instancje tworzy ClassData.make_feature() i są przechowywane w CharacterStats.
class_name ClassFeatureData
extends Resource

## Typy cech
enum FeatureType {
	PASSIVE,       # Stale aktywna, brak użyć
	ACTIVE,        # Wymaga akcji/bonus-akcji/reakcji do użycia
	REACTION,      # Reakcja na zdarzenie
	TOGGLE,        # Włącz/wyłącz (np. Rage)
	CHOICE,        # Gracz wybiera podstyl/opcję
}

## Rodzaj odnowy użyć
enum RestType {
	NONE,           # Nie dotyczy (pasywna)
	SHORT_REST,     # Odnawia się po odpoczynku krótkim
	LONG_REST,      # Odnawia się po odpoczynku długim
	TURN,           # Odnawia się co turę
}

# ── IDENTYFIKACJA ─────────────────────────────────────────────────────
@export var feature_id: String = ""
@export var feature_name: String = ""
@export var description: String = ""
@export var char_class: GameEnums.CharClass = GameEnums.CharClass.FIGHTER
@export var min_level: int = 1

# ── MECHANIKA ─────────────────────────────────────────────────────────
@export_group("Mechanika")
@export var feature_type: FeatureType = FeatureType.PASSIVE
@export var action_cost: String = "action"  # "action", "bonus_action", "reaction", "free"
@export var range: String = "Self"
@export var duration: String = "Chwilowe"
@export var concentration: bool = false

# ── UŻYCIA ────────────────────────────────────────────────────────────
@export_group("Użycia")
@export var max_uses: int = 0       # 0 = nieograniczone / pasywna
@export var current_uses: int = 0
@export var rest_type: RestType = RestType.LONG_REST
@export var uses_scale_with_level: bool = false  # Np. Fury of Blows skaluje się z poziomem

# ── EFEKTY ────────────────────────────────────────────────────────────
@export_group("Efekty")
@export var effect: Dictionary = {}
## Przykładowe klucze w effect:
##  "damage_dice":    "1d10"
##  "heal_hp":        10
##  "bonus_ac":       2
##  "add_condition":  GameEnums.Condition.FRIGHTENED
##  "remove_condition": GameEnums.Condition.POISONED
##  "temp_hp":        10
##  "speed_bonus":    10
##  "attack_bonus":   2
##  "save_bonus":     1d4  (Bless)

# ── SKALOWANIE ────────────────────────────────────────────────────────
@export_group("Skalowanie")
@export var scales_with: String = ""         # "level", "prof_bonus", "ability_mod"
@export var scaling_attribute: String = ""   # np. "charisma" dla Bardic Inspiration

# ─────────────────────────────────────────────────────────────────────
# METODY
# ─────────────────────────────────────────────────────────────────────

func can_use() -> bool:
	if feature_type == FeatureType.PASSIVE:
		return false
	if max_uses == 0:
		return true
	return current_uses < max_uses

func use() -> bool:
	if not can_use():
		return false
	if max_uses > 0:
		current_uses += 1
	return true

func restore() -> void:
	current_uses = 0

func get_uses_remaining() -> int:
	if max_uses == 0:
		return -1   # Nieograniczone
	return max_uses - current_uses

func is_passive() -> bool:
	return feature_type == FeatureType.PASSIVE

func get_type_name() -> String:
	match feature_type:
		FeatureType.PASSIVE:  return "Pasywna"
		FeatureType.ACTIVE:   return "Aktywna"
		FeatureType.REACTION: return "Reakcja"
		FeatureType.TOGGLE:   return "Przełącznik"
		FeatureType.CHOICE:   return "Wybór"
	return "Nieznana"

func get_action_cost_name() -> String:
	match action_cost:
		"action":       return "Akcja"
		"bonus_action": return "Akcja Bonusowa"
		"reaction":     return "Reakcja"
		"free":         return "Bezpłatna"
	return action_cost

func get_rest_name() -> String:
	match rest_type:
		RestType.SHORT_REST: return "Krótki Odpoczynek"
		RestType.LONG_REST:  return "Długi Odpoczynek"
		RestType.TURN:       return "Co Turę"
	return "–"
