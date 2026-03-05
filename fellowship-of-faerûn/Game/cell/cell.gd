extends Node3D

@onready var topFace: = $Top
@onready var northFace: = $North
@onready var eastFace: = $East
@onready var southFace: = $South
@onready var westFace: = $West
@onready var bottomFace: = $Bottom

func update_faces(cell_list) -> void:
	var gx := roundi(global_transform.origin.x / Global.GRID_SIZE)
	var gz := roundi(global_transform.origin.z / Global.GRID_SIZE)
	var my_grid_position := Vector2i(gx, gz)

	# delete face when there is another cell adjacent
	if cell_list.has(my_grid_position + Vector2i.RIGHT):
		eastFace.queue_free()
	if cell_list.has(my_grid_position + Vector2i.LEFT):
		westFace.queue_free()
	if cell_list.has(my_grid_position + Vector2i.DOWN):
		southFace.queue_free()
	if cell_list.has(my_grid_position + Vector2i.UP):
		northFace.queue_free()

## Apply materials to surviving faces. Call after update_faces().
func apply_materials(wall_mat: Material, floor_mat: Material) -> void:
	for face in [northFace, eastFace, southFace, westFace, topFace]:
		if is_instance_valid(face) and not face.is_queued_for_deletion():
			face.material_override = wall_mat
	if is_instance_valid(bottomFace) and not bottomFace.is_queued_for_deletion():
		bottomFace.material_override = floor_mat
