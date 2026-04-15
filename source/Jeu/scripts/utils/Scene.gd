@abstract
class_name Scene extends Object

const path_shortcut:Dictionary[String, String] = {
	"player":"res://scenes/LevelObjects/Player.tscn",
	"bullet":"res://scenes/LevelObjects/minipatch/Bullet.tscn",
	"level0":"res://scenes/Levels/level0.tscn",
	"level1":"res://scenes/Levels/level1.tscn",
	"level2":"res://scenes/Levels/level2.tscn",
}

static func _static_init() -> void:
	for shortcut in path_shortcut:
		if not FileAccess.file_exists(path_shortcut[shortcut]):
			push_warning("le chemin de "+shortcut+" doit être mis à jour.")

static func construct(key:String) -> Node:
	var path:String = path_shortcut[key]
	var scene:PackedScene = load(path)
	return scene.instantiate()

static func construct_player(position:Vector2, pid:int) -> Node:
	var player:Node2D = construct("player")
	player.position = position
	player.name = "player"+str(pid)
	return player
