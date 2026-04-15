extends Resource
class_name Settings

@export var recent_saves_paths:Array[String]
@export var volume := 100.0
@export var player_name:String
@export var player_color:Color
@export var inputs_keycode:Array[int]
@export var actions:Array[Action]
@export var multiplayer_port := 10030
@export var oversampling := 2.0
@export var fps := 60


func _init() -> void:
	inputs_keycode.resize(Glob.keys.size())
	for key in Glob.keys:
		actions.append(Action.new())
