class_name Despawner extends Node

@export var target:Node
@export_custom(PROPERTY_HINT_NONE, "suffix:mn") var respawn_time:int

func despawn() -> void:
	if not multiplayer.is_server(): return
	var key = Glob.get_node_game_id(self)
	World.save.despawner_event[key] = World.save.time + respawn_time*60.0
	target.queue_free()


func _ready() -> void:
	if not multiplayer.is_server(): return
	var key := Glob.get_node_game_id(self)
	if key not in World.save.despawner_event: return
	if World.save.time < World.save.despawner_event[key]:
		target.queue_free()
	else:
		World.save.despawner_event.erase(key)
