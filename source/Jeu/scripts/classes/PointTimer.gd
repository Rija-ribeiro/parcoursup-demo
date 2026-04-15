class_name PointTimer extends Node2D

const point_max_size:float = 2.0
@export_group("time")
@export var point_count:int
@export var time_per_point:float
@export var time:float:
	set(value):
		time = value
		queue_redraw()
@export_group("style")
@export var radius_per_point := 2.0
@export_color_no_alpha var color_1:Color = Color.DIM_GRAY
@export_color_no_alpha var color_2:Color = Color.WHITE

var pos:Array[Vector2]

func _ready() -> void:
	for i in point_count:
		pos.append(
			radius_per_point
			*point_count
			*Vector2.from_angle(i*2.0*PI/point_count)
		)

func _process(_delta: float) -> void:
	if not get_tree().get_frame() % 3:
		time = fmod(World.save.time, point_count*time_per_point)

func _draw() -> void:
	color_2.a = clampf(point_count-time/time_per_point, 0.0, 1.0)
	for i in point_count:
		var point_scale:float = clampf(time/time_per_point-i, 0.0, 1.0)
		draw_circle(pos[i], point_max_size/2.0, color_1, true, -1, true)
		draw_circle(pos[i], point_max_size*point_scale, color_2, true, -1, true)                                                       
