extends Node

const GRID_SIZE = 1

## Singleton trzymający aktywny model świata Faerûn.
## Dostęp: Global.world.get_location("waterdeep") itp.
var world: WorldData = null

func _ready() -> void:
	world = FaerunWorld.create()
