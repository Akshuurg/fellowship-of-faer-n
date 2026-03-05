## NPCData.gd
## Definicja postaci niezależnej – NPC, wróg, towarzysz, handlarz.
class_name NPCData
extends Resource

# ── TOŻSAMOŚĆ ─────────────────────────────────────────────────────────
@export var npc_id: String = ""
@export var npc_name: String = ""
@export var title: String = ""       # Tytuł/rola, np. "Karczmarz", "Kapitan Straży"
@export var stats: CharacterStats = null
@export var faction: GameEnums.Faction = GameEnums.Faction.NONE

# ── ROLE ──────────────────────────────────────────────────────────────
@export_group("Role")
@export var is_hostile: bool = false
@export var is_merchant: bool = false
@export var is_quest_giver: bool = false
@export var is_party_joinable: bool = false   # Może dołączyć do drużyny
@export var is_unique: bool = true             # Unikalna postać (nie spawn enemy)

# ── POŁOŻENIE ─────────────────────────────────────────────────────────
@export_group("Położenie")
@export var home_location_id: String = ""
@export var grid_position: Vector2i = Vector2i.ZERO
@export var patrol_path: Array[Vector2i] = []   # Dla patrolujących wrogów

# ── WYGLĄD ────────────────────────────────────────────────────────────
@export_group("Wygląd")
@export var portrait: Texture2D = null
@export var npc_scene: PackedScene = null

# ── DIALOGI ───────────────────────────────────────────────────────────
@export_group("Dialogi")
@export var greeting_text: String = ""
@export var dialogue_tree_id: String = ""
@export var topics: Array[String] = []         # Tematy rozmów dostępne dla gracza

# ── SKLEP ─────────────────────────────────────────────────────────────
@export_group("Sklep")
@export var shop_inventory_ids: Array[String] = []  # item_id dostępnych przedmiotów
@export var shop_buy_markup: float = 1.5       # Cena sprzedaży = wartość × markup
@export var shop_sell_ratio: float = 0.5       # Cena skupu = wartość × ratio
@export var shop_restocks: bool = true          # Czy sklep się uzupełnia

# ── WALKA ─────────────────────────────────────────────────────────────
@export_group("Walka")
@export var xp_reward: int = 0
@export var loot_table_ids: Array[String] = []  # item_id możliwego łupu
@export var loot_gold_min: int = 0
@export var loot_gold_max: int = 0
@export var preferred_weapon_id: String = ""
@export var combat_behavior: String = "melee"   # "melee","ranged","support","flee"
@export var aggro_range: int = 3                # Odległość w kafelkach do agresji

# ── LORE ──────────────────────────────────────────────────────────────
@export_group("Lore")
@export var background_lore: String = ""
@export var known_information: Array[String] = []  # Informacje, których NPC może udzielić

# ─────────────────────────────────────────────────────────────────────
# METODY POMOCNICZE
# ─────────────────────────────────────────────────────────────────────

func get_full_name() -> String:
	if title.is_empty():
		return npc_name
	return "%s, %s" % [npc_name, title]

func get_level() -> int:
	if stats:
		return stats.level
	return 1

func is_alive() -> bool:
	if stats:
		return stats.is_alive()
	return true

func get_faction_name() -> String:
	return GameEnums.Faction.keys()[faction].capitalize().replace("_", " ")

## Zwraca losowy łup po pokonaniu NPC
func roll_loot() -> Array[String]:
	var result: Array[String] = []
	for item_id in loot_table_ids:
		if randf() < 0.5:   # 50% szans na każdy przedmiot (do konfiguracji)
			result.append(item_id)
	return result

func roll_gold() -> int:
	if loot_gold_max <= 0:
		return 0
	return randi_range(loot_gold_min, loot_gold_max)
