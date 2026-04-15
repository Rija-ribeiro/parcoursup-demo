@tool
class_name Level extends Node2D
@export_subgroup("camera limits")
@export var left := -1000:
	set(value):
		left = value
		queue_redraw()
@export var top := -1000:
	set(value):
		top = value
		queue_redraw()
@export var right := 1000:
	set(value):
		right = value
		queue_redraw()
@export var bottom := 1000:
	set(value):
		bottom = value
		queue_redraw()

func _ready() -> void:
	if Engine.is_editor_hint(): return
	World.camera.limit_left = left*64+32
	World.camera.limit_top = top*64+32
	World.camera.limit_right = right*64-32
	World.camera.limit_bottom = bottom*64-32

func _draw() -> void:
	if not Engine.is_editor_hint(): return
	draw_rect(
		Rect2i(left*64, top*64, (right-left)*64, (bottom-top)*64),
		Color.RED,
		false,
		32,
		)
