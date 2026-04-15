extends Resource
class_name Save

@export_storage var time:float
@export_subgroup("player")
@export_storage var last_level:String
@export_storage var last_checkpoint:Vector2 = Vector2(-32, -608)
@export_storage var player_max_live:float
@export_storage var player_live:float
@export_subgroup("events")
@export_storage var game_events:Dictionary[int, Array]
@export_storage var time_event:Dictionary[int, Array]
@export_storage var despawner_event:Dictionary[int, float]


func _init() -> void:
	last_level = "level0"
	player_max_live = 5
	player_live = player_max_live
