extends Node

@export var force_by_px:float
@export var ropes:Array[JointSettings2D]
@export var may_shrink:bool
@export var may_extend:bool
var reset_length:float

func _enter_tree() -> void:
	reset_length = get_total_lenth()

func get_total_lenth() -> float:
	var result:float = 0.0
	for rope in ropes:
		result += rope.get_dist(self)
	return result

func _physics_process(_delta: float) -> void:
	var delta_lenth:float = get_total_lenth()-reset_length
	if may_shrink: delta_lenth = maxf(0.0, delta_lenth)
	if may_extend: delta_lenth = minf(delta_lenth, 0.0)
	var force:float = delta_lenth*force_by_px
	for rope in ropes:
		var axis:Vector2 = rope.get_axis(self)
		if get_node(rope.path_a) is RigidBody2D:
			get_node(rope.path_a).apply_force(force*axis, rope.offset_a)
		if get_node(rope.path_b) is RigidBody2D:
			get_node(rope.path_b).apply_force(-force*axis, rope.offset_b)
