@tool
class_name ColoredShape2D extends CollisionShape2D

@export var default_drawing:bool

func _draw() -> void:
	#if Engine.is_editor_hint(): return
	Glob.draw_shape(self, default_drawing)
