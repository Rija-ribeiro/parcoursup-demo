class_name TimeEvent extends Node

signal time_out(event:String)

@export var events:Dictionary[String, float]
@export var origine:float
var untriggered:Array[String]

func _physics_process(_delta: float) -> void:
	if not is_multiplayer_authority(): return
	var world_time:float = World.save.time-origine
	for event in untriggered:
		if events[event]<world_time:
			time_out.emit(event)
			untriggered.erase(event)

func _enter_tree() -> void:
	if not is_multiplayer_authority(): return
	load_state()
	World.save_game.connect(save_state)

func reset_origine() -> void:
	origine = World.save.time

func load_state() -> void:
	var key := Glob.get_node_game_id(self)
	if key not in World.save.time_event: return
	var value:Array = World.save.time_event[key]
	origine = value[0]
	untriggered = value[1]

func save_state() -> void:
	var key = Glob.get_node_game_id(self)
	var value:Array
	value.append(origine)
	value.append(untriggered)
	World.save.time_event[key] = value
