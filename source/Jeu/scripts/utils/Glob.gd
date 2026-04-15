@abstract
class_name Glob extends Object


enum keys{left, right, jump, down, rush, grab}
enum custom_bool{FALSE, TRUE, INHERIT}


static func get_node_game_id(node:Node) -> int:
	return node.get_path().hash()

static func draw_shape(collision:CollisionShape2D, default_drawing:bool) -> void:
	var shape := collision.shape
	var color := collision.debug_color
	if default_drawing:
		shape.draw(collision.get_canvas_item(), color)
	elif shape is RectangleShape2D:
		collision.draw_rect(shape.get_rect(), color)
	elif shape is CircleShape2D:
		collision.draw_circle(Vector2.ZERO, shape.radius, color)
	elif shape is CapsuleShape2D:
		var radius:float = shape.radius
		var height:float = shape.height-2*radius
		collision.draw_rect(Rect2(-radius, -height/2, 2*radius, height), color)
		collision.draw_circle(Vector2(0, height/2), radius, color)
		collision.draw_circle(Vector2(0, -height/2), radius, color)
	else:
		shape.draw(collision.get_canvas_item(), color)
