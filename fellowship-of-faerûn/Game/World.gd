extends Node3D

const Cell = preload("res://Game/cell/cell.tscn")

@export var Map: PackedScene  # kept for editor compatibility, not used at runtime

var cells: Array = []

# ═══════════════════════════════════════════════════════════════════════
# MAPA LOCHU – Poziom 1, Undermountain (pod Ziewającą Bramą)
#
# Legenda:
#   '1' = kamienna posadzka (korytarze, komnaty)
#   '2' = specjalna posadzka (kaplica, skarbiec – inna tekstura)
#   '0' = pustka / ściana (brak płytki)
#
# Gracz startuje na kaflu (2, 2), twarzą na północ (-Z).
# Rozmiar: 26 kolumn × 15 wierszy
# ═══════════════════════════════════════════════════════════════════════
const DUNGEON: Array[String] = [
	"00000000000000000000000000",  #  0  granica
	"01111100001111111100000000",  #  1  przedsionek | koszary
	"01111100001111111100000000",  #  2  ← gracz startuje w col 2
	"01111111111111111100000000",  #  3  główny korytarz E-W
	"01111100001111111100000000",  #  4
	"01111100000000000000000000",  #  5  przedsionek – południe
	"00011111111000000000000000",  #  6  środkowy korytarz
	"00011111111000000000000000",  #  7
	"01111100000000000000000000",  #  8  dolna sekcja – wejście
	"01111100001111111000000000",  #  9  dolna sala | przejście
	"01111111111111111000000000",  # 10  dolny korytarz E-W
	"01111100001222222000000000",  # 11  kaplica (specjalna tekstura)
	"01111100001222222000000000",  # 12
	"00000000001222222000000000",  # 13  wnętrze kaplicy
	"00000000000000000000000000",  # 14  granica
]

# Materiały – ściana normalna
const TEX_WALL_ALB  := "res://Light/texture_08.png"
const TEX_WALL_MET  := "res://Light/texture_07.png"
# Materiały – podłoga normalna
const TEX_FLOOR_ALB := "res://Light/texture_03.png"
# Materiały – ściana specjalna (kaplica)
const TEX_SPEC_WALL_ALB := "res://Light/texture_05.png"
const TEX_SPEC_WALL_MET := "res://Light/texture_06.png"
# Materiały – podłoga specjalna (kaplica)
const TEX_SPEC_FLOOR_ALB := "res://Light/texture_01.png"


func _ready() -> void:
	_build_dungeon()


func _build_dungeon() -> void:
	# 1. Zbierz pozycje kafli i ich typy
	var tile_positions: Array[Vector2i] = []
	var tile_types: Dictionary = {}          # Vector2i -> int

	for row in range(DUNGEON.size()):
		for col in range(DUNGEON[row].length()):
			var c: String = DUNGEON[row][col]
			if c == "1" or c == "2":
				var pos := Vector2i(col, row)
				tile_positions.append(pos)
				tile_types[pos] = int(c)

	# 2. Przygotuj materiały (tworzone w pamięci, bez plików .tres)
	var mat_wall_n  := _make_mat(TEX_WALL_ALB,       TEX_WALL_MET,       1.0, 0.30)
	var mat_floor_n := _make_mat(TEX_FLOOR_ALB,      "",                 0.0, 0.85)
	var mat_wall_s  := _make_mat(TEX_SPEC_WALL_ALB,  TEX_SPEC_WALL_MET,  0.6, 0.35)
	var mat_floor_s := _make_mat(TEX_SPEC_FLOOR_ALB, "",                 0.0, 0.70)

	# 3. Utwórz instancje komórek
	var cell_entries: Array = []   # [{node, pos, type}]

	for pos in tile_positions:
		var cell = Cell.instantiate()
		add_child(cell)
		cells.append(cell)
		cell.global_transform.origin = Vector3(
			pos.x * Global.GRID_SIZE,
			0,
			pos.y * Global.GRID_SIZE
		)
		cell_entries.append({node = cell, pos = pos, type = tile_types[pos]})

	# 4. Odrzuć ściany między sąsiednimi kaflami (face culling)
	for cell in cells:
		cell.update_faces(tile_positions)

	# 5. Nałóż tekstury według typu kafla
	for entry in cell_entries:
		if entry.type == 2:
			entry.node.apply_materials(mat_wall_s, mat_floor_s)
		else:
			entry.node.apply_materials(mat_wall_n, mat_floor_n)


## Tworzy StandardMaterial3D w kodzie (bez pliku .tres).
func _make_mat(albedo_path: String, metallic_path: String,
		metallic: float, roughness: float) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	if albedo_path != "" and ResourceLoader.exists(albedo_path):
		mat.albedo_texture = load(albedo_path)
	if metallic_path != "" and ResourceLoader.exists(metallic_path):
		mat.metallic_texture = load(metallic_path)
		mat.metallic = metallic
	mat.roughness = roughness
	return mat
