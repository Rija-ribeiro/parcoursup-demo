class_name NodeLink2D extends Node2D

@export var nodes:Array[Node2D]
@export var offsets:Array[Vector2]
@export var color:Color
@export var width:float

func get_positions() -> Array[Vector2]:
	var result:Array[Vector2]
	for i in nodes.size():
		result.append(to_local(nodes[i].to_global(offsets[i])))
	return result

func _enter_tree() -> void:
	offsets.resize(nodes.size())
	top_level = true

func _draw() -> void:
	draw_polyline(get_positions(), color, width)

func _process(_delta: float) -> void:
	queue_redraw()
