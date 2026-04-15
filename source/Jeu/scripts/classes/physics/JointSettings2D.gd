class_name JointSettings2D extends Resource
@export var path_a: NodePath
@export var offset_a: Vector2
@export var path_b: NodePath
@export var offset_b: Vector2

## la position, de b par rapport à a
func get_delta_pos(root:Node) -> Vector2:
	var node_a:Node2D = root.get_node(path_a)
	var node_b:Node2D = root.get_node(path_b)
	return node_b.to_global(offset_b) - node_a.to_global(offset_a)

## la direction de a à b
func get_axis(root:Node) -> Vector2: return get_delta_pos(root).normalized()

## la distance entre a et b
func get_dist(root:Node) -> float:
	return get_delta_pos(root).length()

## la distance au carré entre a et b
func get_dist_squared(root:Node) -> float:
	return get_delta_pos(root).length_squared()
