class_name SMState extends Node

@export var machine:SMMachine
@export var root:Node:
	get():
		if is_instance_valid(root):
			return root
		else:
			return machine.root
@export var auto_exits:Array[String]
@export var combine_with:Array[String]

@warning_ignore_start("unused_parameter")
func _want_enter() -> bool: return false
func _enter(from:String) -> void:pass
func _exit(to:String) -> void:pass
func _update(delta:float) -> void: pass
func _physics_update(delta:float) -> void: pass
func _character_update() -> void: pass
@warning_ignore_restore("unused_parameter")
