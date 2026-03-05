## FactionData.gd
## Definicja frakcji Faerûn – Harfiarze, Zhentarium, Przymierze Lordów itp.
class_name FactionData
extends Resource

# ── IDENTYFIKACJA ─────────────────────────────────────────────────────
@export var faction_id: GameEnums.Faction = GameEnums.Faction.NONE
@export var faction_name: String = ""
@export var description: String = ""
@export var motto: String = ""
@export var icon: Texture2D = null

# ── ORGANIZACJA ───────────────────────────────────────────────────────
@export_group("Organizacja")
@export var headquarters_location_id: String = ""
@export var leader_npc_id: String = ""
@export var known_member_ids: Array[String] = []  # npc_id znanych członków

# ── REPUTACJA ─────────────────────────────────────────────────────────
@export_group("Reputacja")
## Aktualna reputacja gracza z tą frakcją (-100 do +100)
@export var player_reputation: int = 0

## Progi reputacji dla poziomów relacji
@export var thresholds: Dictionary = {
	"hostile":    -50,
	"unfriendly": -20,
	"suspicious": -5,
	"neutral":    0,
	"friendly":   20,
	"honored":    50,
	"exalted":    80,
}

# ── RANGI ─────────────────────────────────────────────────────────────
@export_group("Rangi Członkostwa")
@export var rank_names: Array[String] = [
	"Sprzymierzeniec",
	"Inicjat",
	"Pełnoprawny Członek",
	"Weteran",
	"Oficer",
	"Agent Specjalny",
	"Lider Sektora",
]
@export var rank_reputation_requirements: Array[int] = [0, 20, 35, 50, 65, 80, 95]

# ── SOJUSZE I WROGOŚCI ────────────────────────────────────────────────
@export_group("Relacje Frakcyjne")
@export var allied_faction_ids: Array[int] = []   # GameEnums.Faction
@export var enemy_faction_ids: Array[int] = []    # GameEnums.Faction

# ── QUESTY I KORZYŚCI ─────────────────────────────────────────────────
@export_group("Misje i Korzyści")
@export var faction_quest_ids: Array[String] = []
@export var rank_benefits: Array[Dictionary] = []
## Format korzyści: { "rank": int, "description": String, "effect": Dictionary }

# ── LORE ──────────────────────────────────────────────────────────────
@export_group("Lore")
@export var lore_text: String = ""
@export var history: String = ""
@export var goals: Array[String] = []

# ─────────────────────────────────────────────────────────────────────
# REPUTACJA
# ─────────────────────────────────────────────────────────────────────

func change_reputation(amount: int) -> void:
	player_reputation = clamp(player_reputation + amount, -100, 100)

func get_reputation_level() -> GameEnums.ReputationLevel:
	if player_reputation <= thresholds.get("hostile", -50):
		return GameEnums.ReputationLevel.HOSTILE
	elif player_reputation <= thresholds.get("unfriendly", -20):
		return GameEnums.ReputationLevel.UNFRIENDLY
	elif player_reputation <= thresholds.get("suspicious", -5):
		return GameEnums.ReputationLevel.SUSPICIOUS
	elif player_reputation < thresholds.get("friendly", 20):
		return GameEnums.ReputationLevel.NEUTRAL
	elif player_reputation < thresholds.get("honored", 50):
		return GameEnums.ReputationLevel.FRIENDLY
	elif player_reputation < thresholds.get("exalted", 80):
		return GameEnums.ReputationLevel.HONORED
	return GameEnums.ReputationLevel.EXALTED

func get_reputation_name() -> String:
	const NAMES := {
		GameEnums.ReputationLevel.HOSTILE:    "Wrogi",
		GameEnums.ReputationLevel.UNFRIENDLY: "Nieprzyjazny",
		GameEnums.ReputationLevel.SUSPICIOUS: "Podejrzliwy",
		GameEnums.ReputationLevel.NEUTRAL:    "Neutralny",
		GameEnums.ReputationLevel.FRIENDLY:   "Przyjazny",
		GameEnums.ReputationLevel.HONORED:    "Honorowy",
		GameEnums.ReputationLevel.EXALTED:    "Wyniesiony",
	}
	return NAMES.get(get_reputation_level(), "Neutralny")

func is_friendly() -> bool:
	var lvl := get_reputation_level()
	return lvl == GameEnums.ReputationLevel.FRIENDLY \
		or lvl == GameEnums.ReputationLevel.HONORED \
		or lvl == GameEnums.ReputationLevel.EXALTED

func is_hostile_to_player() -> bool:
	return get_reputation_level() == GameEnums.ReputationLevel.HOSTILE

# ─────────────────────────────────────────────────────────────────────
# RANGI
# ─────────────────────────────────────────────────────────────────────

func get_player_rank() -> int:
	var rank := 0
	for i in range(rank_reputation_requirements.size()):
		if player_reputation >= rank_reputation_requirements[i]:
			rank = i
	return rank

func get_player_rank_name() -> String:
	var rank := get_player_rank()
	if rank < rank_names.size():
		return rank_names[rank]
	return "Nieznany"

func is_allied_with(other_faction: GameEnums.Faction) -> bool:
	return allied_faction_ids.has(other_faction)

func is_enemy_of(other_faction: GameEnums.Faction) -> bool:
	return enemy_faction_ids.has(other_faction)
