class_name Rope2D extends Node

@export var force_by_px:float
@export var nodes: JointSettings2D
@export var may_shrink:bool
@export var may_extend:bool
var reset_length:float
var node_a:
	set(v): nodes.path_a = get_path_to(v)
	get(): return get_node_or_null(nodes.path_a)
var node_b:
	set(v): nodes.path_b = get_path_to(v)
	get(): return get_node_or_null(nodes.path_b)

func _enter_tree() -> void:
	reset_the_length()

func reset_the_length() -> void: reset_length = nodes.get_dist(self)


func _physics_process(_delta: float) -> void:
	if not is_instance_valid(node_a): return
	if not is_instance_valid(node_b): return
	
	var delta_lenth:float = nodes.get_dist(self)-reset_length
	if may_shrink: delta_lenth = maxf(0.0, delta_lenth)
	if may_extend: delta_lenth = minf(delta_lenth, 0.0)
	var force:float = delta_lenth*force_by_px
	var axis:Vector2 = nodes.get_axis(self)
	if node_a is RigidBody2D:
		node_a.apply_force(force*axis, nodes.offset_a)
	if node_b is RigidBody2D:
		node_b.apply_force(-force*axis, nodes.offset_b)
