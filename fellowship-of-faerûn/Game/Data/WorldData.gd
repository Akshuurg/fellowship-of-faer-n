## WorldData.gd
## Główny kontener modelu świata – przechowuje wszystkie dane Faerûn.
## Używany jako singleton przez GameState lub Global.
class_name WorldData
extends Resource

# ── METADANE ──────────────────────────────────────────────────────────
@export var world_name: String = "Faerûn"
@export var world_description: String = ""
@export var calendar_day: int = 1
@export var calendar_month: int = 1     # 1–12 (miesiące Rolan)
@export var calendar_year: int = 1496  # DR – Dale Reckoning
@export var time_of_day: float = 8.0   # Godzina 0.0–24.0

# ── KOLEKCJE DANYCH ───────────────────────────────────────────────────
@export_group("Dane Świata")
@export var locations: Array[LocationData] = []
@export var npcs: Array[NPCData] = []
@export var items: Array[ItemData] = []
@export var spells: Array[SpellData] = []
@export var factions: Array[FactionData] = []
@export var quests: Array[QuestData] = []

# ── STAN GRY ──────────────────────────────────────────────────────────
@export_group("Stan Gry")
@export var current_location_id: String = "waterdeep_yawning_portal"
@export var party_members: Array[CharacterStats] = []  # Gracze + towarzysze
@export var party_gold: int = 50
@export var discovered_location_ids: Array[String] = []
@export var active_quest_ids: Array[String] = []
@export var completed_quest_ids: Array[String] = []
@export var global_flags: Dictionary = {}  # Flagi fabularne klucz->wartość

# ─────────────────────────────────────────────────────────────────────
# CACHE – szybki dostęp po ID
# ─────────────────────────────────────────────────────────────────────

var _loc_cache: Dictionary = {}
var _npc_cache: Dictionary = {}
var _item_cache: Dictionary = {}
var _spell_cache: Dictionary = {}
var _faction_cache: Dictionary = {}
var _quest_cache: Dictionary = {}

## Musi być wywołane po załadowaniu danych
func build_caches() -> void:
	_loc_cache.clear()
	_npc_cache.clear()
	_item_cache.clear()
	_spell_cache.clear()
	_faction_cache.clear()
	_quest_cache.clear()

	for loc in locations:
		_loc_cache[loc.location_id] = loc
	for npc in npcs:
		_npc_cache[npc.npc_id] = npc
	for item in items:
		_item_cache[item.item_id] = item
	for spell in spells:
		_spell_cache[spell.spell_id] = spell
	for faction in factions:
		_faction_cache[faction.faction_id] = faction
	for quest in quests:
		_quest_cache[quest.quest_id] = quest

# ─────────────────────────────────────────────────────────────────────
# GETTERY
# ─────────────────────────────────────────────────────────────────────

func get_location(id: String) -> LocationData:
	return _loc_cache.get(id, null)

func get_npc(id: String) -> NPCData:
	return _npc_cache.get(id, null)

func get_item(id: String) -> ItemData:
	return _item_cache.get(id, null)

func get_spell(id: String) -> SpellData:
	return _spell_cache.get(id, null)

func get_faction(faction_enum: GameEnums.Faction) -> FactionData:
	return _faction_cache.get(faction_enum, null)

func get_quest(id: String) -> QuestData:
	return _quest_cache.get(id, null)

func get_current_location() -> LocationData:
	return get_location(current_location_id)

# ─────────────────────────────────────────────────────────────────────
# FILTRY
# ─────────────────────────────────────────────────────────────────────

func get_locations_by_type(type: GameEnums.LocationType) -> Array:
	return locations.filter(func(l: LocationData) -> bool: return l.location_type == type)

func get_npcs_in_location(location_id: String) -> Array:
	var loc := get_location(location_id)
	if loc == null:
		return []
	return npcs.filter(func(n: NPCData) -> bool: return loc.npc_ids.has(n.npc_id))

func get_merchants_in_location(location_id: String) -> Array:
	return get_npcs_in_location(location_id).filter(
		func(n: NPCData) -> bool: return n.is_merchant
	)

func get_quest_givers_in_location(location_id: String) -> Array:
	return get_npcs_in_location(location_id).filter(
		func(n: NPCData) -> bool: return n.is_quest_giver
	)

func get_available_quests(location_id: String) -> Array:
	var loc := get_location(location_id)
	if loc == null:
		return []
	var result := []
	for q_id in loc.quest_ids:
		var quest := get_quest(q_id)
		if quest and quest.is_not_started() and quest.is_available_after(completed_quest_ids):
			result.append(quest)
	return result

func get_active_quests() -> Array:
	return quests.filter(func(q: QuestData) -> bool: return q.is_active())

func get_joinable_companions_in_location(location_id: String) -> Array:
	return get_npcs_in_location(location_id).filter(
		func(n: NPCData) -> bool: return n.is_party_joinable
	)

# ─────────────────────────────────────────────────────────────────────
# ZARZĄDZANIE STANEM
# ─────────────────────────────────────────────────────────────────────

func travel_to(location_id: String) -> bool:
	var loc := get_location(location_id)
	if loc == null:
		return false
	current_location_id = location_id
	if not discovered_location_ids.has(location_id):
		discovered_location_ids.append(location_id)
		loc.mark_discovered()
	return true

func activate_quest(quest_id: String) -> bool:
	var quest := get_quest(quest_id)
	if quest == null or not quest.is_not_started():
		return false
	quest.activate()
	if not active_quest_ids.has(quest_id):
		active_quest_ids.append(quest_id)
	return true

func complete_quest(quest_id: String) -> bool:
	var quest := get_quest(quest_id)
	if quest == null or not quest.is_active():
		return false
	quest.complete()
	active_quest_ids.erase(quest_id)
	if not completed_quest_ids.has(quest_id):
		completed_quest_ids.append(quest_id)
	return true

func set_flag(key: String, value: Variant) -> void:
	global_flags[key] = value

func get_flag(key: String, default: Variant = null) -> Variant:
	return global_flags.get(key, default)

func has_flag(key: String) -> bool:
	return global_flags.has(key)

# ─────────────────────────────────────────────────────────────────────
# DRUŻYNA
# ─────────────────────────────────────────────────────────────────────

func add_party_member(stats: CharacterStats) -> void:
	if not party_members.has(stats):
		party_members.append(stats)

func remove_party_member(stats: CharacterStats) -> void:
	party_members.erase(stats)

func is_party_alive() -> bool:
	for member in party_members:
		if member.is_alive():
			return true
	return false

func get_average_party_level() -> int:
	if party_members.is_empty():
		return 1
	var total := 0
	for m in party_members:
		total += m.level
	return int(total / float(party_members.size()))

# ─────────────────────────────────────────────────────────────────────
# KALENDARZA
# ─────────────────────────────────────────────────────────────────────

const MONTH_NAMES_DR: Array[String] = [
	"Hammer", "Alturiak", "Ches", "Tarsakh",
	"Mirtul", "Kythorn", "Flamerule", "Eleasis",
	"Eleint", "Marpenoth", "Uktar", "Nightal"
]

func get_date_string() -> String:
	var month_name := MONTH_NAMES_DR[calendar_month - 1] if calendar_month <= 12 else "Nieznany"
	return "%d %s %d DR" % [calendar_day, month_name, calendar_year]

func advance_time(hours: float) -> void:
	time_of_day += hours
	while time_of_day >= 24.0:
		time_of_day -= 24.0
		calendar_day += 1
		if calendar_day > 30:
			calendar_day = 1
			calendar_month += 1
			if calendar_month > 12:
				calendar_month = 1
				calendar_year += 1

func is_daytime() -> bool:
	return time_of_day >= 6.0 and time_of_day < 20.0
