class_name PhysicalCharacter2D extends RigidBody2D


@export_range(-1.0, 1.0) var angle_presision = 0.8
var state:PhysicsDirectBodyState2D


func _integrate_forces(s: PhysicsDirectBodyState2D) -> void:
	state = s
	can_sleep = false

func is_wall(direction:Vector2) -> bool:
	if not is_instance_valid(state): return false
	if not direction.is_normalized(): direction = direction.normalized()
	for i in state.get_contact_count():
		if state.get_contact_local_normal(i).dot(-direction)>angle_presision:
			return true
	return false
func is_Gwall(direction:Vector2) -> bool:
	return is_wall(adjusted_to_gravity(direction))

func adjusted_to_gravity(vect:Vector2) -> Vector2:
	var angle := get_gravity().angle_to(Vector2.DOWN)
	return vect.rotated(-angle)

func apply_Gforce(force:Vector2) -> void:
	apply_central_force(adjusted_to_gravity(force))

func apply_Gimpulse(imulse:Vector2) -> void:
	apply_central_impulse(adjusted_to_gravity(imulse))

func set_axis_Gvelocity(velocity:Vector2) -> void:
	set_axis_velocity(adjusted_to_gravity(velocity))

func get_axis_velocity(axis:Vector2) -> float:
	return linear_velocity.dot(axis.normalized())
func get_axis_Gvelocity(axis:Vector2) -> float:
	return get_axis_velocity(adjusted_to_gravity(axis))

func set_velocity(velocity:Vector2) -> void:
	apply_central_impulse(mass*(velocity-linear_velocity))
func set_Gvelocity(velocity:Vector2) -> void:
	set_velocity(adjusted_to_gravity(velocity))

func add_velocity(velocity:Vector2) -> void:
	apply_central_impulse(mass*(velocity))
func add_Gvelocity(velocity:Vector2) -> void:
	add_velocity(adjusted_to_gravity(velocity))

func apply_capped_force(force:Vector2, max_velocity:float) -> bool:
	if get_axis_velocity(force)<max_velocity:
		apply_central_force(force)
		return true
	else: return false
func apply_capped_Gforce(force:Vector2, max_velocity:float) -> bool:
	return apply_capped_force(adjusted_to_gravity(force), max_velocity)

func add_capped_impulse(impulse:Vector2,  max_v:float) -> bool:
	var axis_speed := get_axis_velocity(impulse)
	if axis_speed>max_v: return false
	var impulse_speed := (impulse/mass).length()
	var speed_left = max_v-axis_speed
	if impulse_speed>speed_left:
		apply_central_impulse(speed_left*mass*impulse.normalized())
		return false
	else:
		apply_central_impulse(impulse)
		return true
func add_capped_Gimpulse(impulse:Vector2,  max_v:float) -> bool:
	return add_capped_impulse(adjusted_to_gravity(impulse), max_v)
