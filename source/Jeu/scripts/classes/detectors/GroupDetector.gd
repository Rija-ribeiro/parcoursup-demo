class_name GroupDetector extends RayCast2D

@export var group:StringName
@export var max_tile := 10:
	set(value):
		max_tile = value
		max_squared_dist = float(value*64)**2.0
var max_squared_dist:float
var detected:Array[Node2D]
var sort_function:Callable

func _ready() -> void:
	sort_function = default_sort_function
	max_tile = max_tile

func first() -> Node2D:
	if detected.is_empty(): return null
	return detected[0]

func _physics_process(_delta: float) -> void:
	update()

func update() -> void:
	detected.clear()
	for node:Node2D in get_tree().get_nodes_in_group(group):
		if exclude_parent and node==get_parent(): continue
		set_target_position(to_local(node.global_position))
		if target_position.length_squared()>max_squared_dist: continue
		force_raycast_update()
		if is_colliding(): continue
		detected.insert(detected.bsearch_custom(node, sort_function), node)

#region
func dist_sq_to(node:Node2D) -> float:
	return global_position.distance_squared_to(node.global_position)

func default_sort_function(a:Node2D, b:Node2D) -> bool:
	if dist_sq_to(a)<dist_sq_to(b):
		return is_instance_valid(a)
	else:
		return is_instance_valid(b)

func snitch_sort_function(a:Node2D, b:Node2D) -> bool:
	if a.get_dist()<b.get_dist(): return true
	elif a.get_dist()>b.get_dist(): return false
	else: return default_sort_function(a, b)
#endregion
