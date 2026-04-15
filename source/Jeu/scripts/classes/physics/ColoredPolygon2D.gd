@tool
class_name ColoredPolygon2D extends CollisionPolygon2D

@export var color:Color:
	set(value):
		color = value
		queue_redraw()


func _draw() -> void:
	draw_polygon(polygon, [color])
