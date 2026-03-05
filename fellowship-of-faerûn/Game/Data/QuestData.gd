## QuestData.gd
## Definicja zadania – główna fabuła, questy poboczne, misje frakcyjne.
class_name QuestData
extends Resource

# ── IDENTYFIKACJA ─────────────────────────────────────────────────────
@export var quest_id: String = ""
@export var title: String = ""
@export var description: String = ""
@export var quest_type: GameEnums.QuestType = GameEnums.QuestType.SIDE
@export var state: GameEnums.QuestState = GameEnums.QuestState.NOT_STARTED

# ── POWIĄZANIA ────────────────────────────────────────────────────────
@export_group("Powiązania")
@export var quest_giver_id: String = ""             # npc_id dawcy questa
@export var prerequisite_quest_ids: Array[String] = []  # Questy wymagane wcześniej
@export var location_id: String = ""                # Gdzie zadanie się dzieje
@export var faction: GameEnums.Faction = GameEnums.Faction.NONE  # Frakcja zlecająca

# ── CELE ──────────────────────────────────────────────────────────────
## Format każdego celu (Dictionary):
## {
##   "id":             String   – unikalny identyfikator celu
##   "description":   String   – opis dla gracza
##   "type":          String   – "kill" | "collect" | "reach" | "talk" | "use" | "survive"
##   "target_id":     String   – npc_id lub item_id lub location_id
##   "required_count": int     – ile razy trzeba wykonać
##   "current_count":  int     – ile już zrobiono
##   "completed":     bool
##   "optional":      bool     – opcjonalny cel bonus
## }
@export var objectives: Array[Dictionary] = []

# ── NAGRODY ───────────────────────────────────────────────────────────
@export_group("Nagrody")
@export var reward_xp: int = 0
@export var reward_gold: int = 0
@export var reward_item_ids: Array[String] = []
@export var reward_reputation: Dictionary = {}  # { faction_id (int) : int zmiana }
@export var reward_text: String = ""            # Opis nagrody dla gracza

# ── DZIENNIK ──────────────────────────────────────────────────────────
@export_group("Dziennik")
@export var journal_entries: Array[String] = []  # Wpisy pojawiające się w dzienniku
@export var current_journal_entry: int = 0

# ─────────────────────────────────────────────────────────────────────
# ZARZĄDZANIE STANEM
# ─────────────────────────────────────────────────────────────────────

func activate() -> void:
	state = GameEnums.QuestState.ACTIVE
	if not journal_entries.is_empty():
		current_journal_entry = 0

func complete() -> void:
	state = GameEnums.QuestState.COMPLETED

func fail() -> void:
	state = GameEnums.QuestState.FAILED

func is_not_started() -> bool:
	return state == GameEnums.QuestState.NOT_STARTED

func is_active() -> bool:
	return state == GameEnums.QuestState.ACTIVE

func is_completed() -> bool:
	return state == GameEnums.QuestState.COMPLETED

func is_failed() -> bool:
	return state == GameEnums.QuestState.FAILED

# ─────────────────────────────────────────────────────────────────────
# ZARZĄDZANIE CELAMI
# ─────────────────────────────────────────────────────────────────────

## Zwraca pierwszy niezrealizowany obowiązkowy cel
func get_current_objective() -> Dictionary:
	for obj in objectives:
		if not obj.get("completed", false) and not obj.get("optional", false):
			return obj
	return {}

## Aktualizuje postęp celu i zwraca true jeśli cel został ukończony
func update_objective(objective_id: String, count: int = 1) -> bool:
	for obj in objectives:
		if obj.get("id") == objective_id:
			var required: int = obj.get("required_count", 1)
			var current: int = obj.get("current_count", 0)
			current = mini(current + count, required)
			obj["current_count"] = current
			if current >= required:
				obj["completed"] = true
				return true
	return false

## Sprawdza czy wszystkie obowiązkowe cele są ukończone
func check_all_completed() -> bool:
	for obj in objectives:
		if not obj.get("optional", false) and not obj.get("completed", false):
			return false
	return not objectives.is_empty()

## Zwraca czytelny opis postępu wszystkich celów
func get_objectives_summary() -> String:
	var lines: Array[String] = []
	for obj in objectives:
		var done: bool = obj.get("completed", false)
		var optional: bool = obj.get("optional", false)
		var desc: String = obj.get("description", "")
		var cur: int = obj.get("current_count", 0)
		var req: int = obj.get("required_count", 1)
		var prefix := "[X]" if done else "[ ]"
		var suffix := " (opcjonalne)" if optional else ""
		if req > 1:
			lines.append("%s %s (%d/%d)%s" % [prefix, desc, cur, req, suffix])
		else:
			lines.append("%s %s%s" % [prefix, desc, suffix])
	return "\n".join(lines)

# ─────────────────────────────────────────────────────────────────────
# WARUNKI DOSTĘPNOŚCI
# ─────────────────────────────────────────────────────────────────────

func is_available_after(completed_quest_ids: Array) -> bool:
	for prereq_id in prerequisite_quest_ids:
		if not completed_quest_ids.has(prereq_id):
			return false
	return true

func get_type_name() -> String:
	const NAMES := {
		GameEnums.QuestType.MAIN:        "Główne",
		GameEnums.QuestType.SIDE:        "Poboczne",
		GameEnums.QuestType.BOUNTY:      "Łowy",
		GameEnums.QuestType.EXPLORATION: "Eksploracja",
		GameEnums.QuestType.FACTION:     "Frakcja",
	}
	return NAMES.get(quest_type, "Nieznane")

func add_journal_entry(entry: String) -> void:
	journal_entries.append(entry)
	current_journal_entry = journal_entries.size() - 1
