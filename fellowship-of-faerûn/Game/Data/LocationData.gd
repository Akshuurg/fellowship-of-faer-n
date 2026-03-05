## LocationData.gd
## Definicja lokacji/obszaru na mapie świata Faerûn.
## Każda lokacja to jeden "obszar" z własną mapą kafelkową i zawartością.
class_name LocationData
extends Resource

# ── IDENTYFIKACJA ─────────────────────────────────────────────────────
@export var location_id: String = ""
@export var location_name: String = ""
@export var subtitle: String = ""     # Podtytuł/epitety, np. "Miasto Splendorów"
@export var description: String = ""
@export var location_type: GameEnums.LocationType = GameEnums.LocationType.CITY

# ── SCENA I MAPA ──────────────────────────────────────────────────────
@export_group("Scena")
@export var map_scene: PackedScene = null     # Plik .tscn z TileMap dla World.gd
@export var minimap_icon: Texture2D = null
@export var overview_art: Texture2D = null    # Obraz koncepcyjny lokacji

# ── POŁĄCZENIA ────────────────────────────────────────────────────────
@export_group("Połączenia")
@export var connected_location_ids: Array[String] = []
@export var parent_location_id: String = ""  # Lokacja nadrzędna (np. Waterdeep dla YP)

# ── ZAWARTOŚĆ ─────────────────────────────────────────────────────────
@export_group("Zawartość")
@export var npc_ids: Array[String] = []       # NPC obecni w tej lokacji
@export var item_ids: Array[String] = []      # Przedmioty do znalezienia
@export var quest_ids: Array[String] = []     # Questy dostępne tu

# ── SPOTKANIA ─────────────────────────────────────────────────────────
@export_group("Spotkania")
@export var encounter_table: Array[String] = []   # npc_id potencjalnych wrogów
@export var encounter_chance: float = 0.2         # 0.0–1.0 szansa na losowe spotkanie
@export var min_party_level: int = 1
@export var max_party_level: int = 20

# ── WŁAŚCIWOŚCI ───────────────────────────────────────────────────────
@export_group("Właściwości")
@export var is_safe_zone: bool = false            # Brak losowych spotkań
@export var is_discovered: bool = false           # Czy gracz już tu był
@export var requires_key_id: String = ""          # item_id klucza (zamknięte obszary)
@export var dungeon_level: int = 0                # Dla poziomów lochów (1, 2, 3...)
@export var faction_controlling: GameEnums.Faction = GameEnums.Faction.NONE
@export var ambient_light_color: Color = Color.WHITE
@export var is_indoor: bool = false               # Środowisko zamknięte

# ── AUDIO/KLIMAT ──────────────────────────────────────────────────────
@export_group("Audio i Klimat")
@export var ambient_sound: AudioStream = null
@export var music_track: AudioStream = null
@export var lore_text: String = ""               # Tekst który czyta narrator przy wejściu

# ── ZDARZENIA NA KAFELKACH ────────────────────────────────────────────
@export_group("Zdarzenia Kafelkowe")
## Format: { "grid_pos": Vector2i, "type": MapEventType, "data": Dictionary }
## Przykład: { "grid_pos": Vector2i(5,3), "type": MapEventType.CHEST, "data": {"items": ["shortsword_basic"]} }
@export var tile_events: Array[Dictionary] = []

# ─────────────────────────────────────────────────────────────────────
# METODY POMOCNICZE
# ─────────────────────────────────────────────────────────────────────

func get_type_name() -> String:
	const NAMES := {
		GameEnums.LocationType.CITY:        "Miasto",
		GameEnums.LocationType.TOWN:        "Miasteczko",
		GameEnums.LocationType.VILLAGE:     "Wioska",
		GameEnums.LocationType.DUNGEON:     "Loch",
		GameEnums.LocationType.WILDERNESS:  "Pustkowie",
		GameEnums.LocationType.CAVE:        "Grota",
		GameEnums.LocationType.TEMPLE:      "Świątynia",
		GameEnums.LocationType.KEEP:        "Twierdza",
		GameEnums.LocationType.TOWER:       "Wieża",
		GameEnums.LocationType.INN:         "Karczma",
		GameEnums.LocationType.SHOP:        "Sklep",
		GameEnums.LocationType.CRYPT:       "Krypta",
		GameEnums.LocationType.RUINS:       "Ruiny",
		GameEnums.LocationType.SEWERS:      "Kanały",
		GameEnums.LocationType.UNDERGROUND: "Podziemia",
		GameEnums.LocationType.PORTAL_HUB:  "Portal",
	}
	return NAMES.get(location_type, "Nieznane")

func get_full_title() -> String:
	if subtitle.is_empty():
		return location_name
	return "%s – %s" % [location_name, subtitle]

func has_npc(npc_id: String) -> bool:
	return npc_ids.has(npc_id)

func get_tile_event(grid_pos: Vector2i) -> Dictionary:
	for event in tile_events:
		if event.get("grid_pos") == grid_pos:
			return event
	return {}

func add_tile_event(grid_pos: Vector2i, type: GameEnums.MapEventType, data: Dictionary = {}) -> void:
	tile_events.append({"grid_pos": grid_pos, "type": type, "data": data})

func mark_discovered() -> void:
	is_discovered = true
