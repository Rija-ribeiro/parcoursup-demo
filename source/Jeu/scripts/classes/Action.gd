class_name Action extends Resource

@export_storage var inputs:Array[InputEvent]


func is_event_pressed(event:InputEvent) -> bool:
	if event is InputEventKey:
		return Input.is_physical_key_pressed(event.physical_keycode)
	elif event is InputEventMouseButton:
		return Input.is_mouse_button_pressed(event.button_index)
	elif event is InputEventJoypadButton:
		for device in Input.get_connected_joypads():
			return Input.is_joy_button_pressed(device, event.button_index)
	elif event is InputEventJoypadMotion:
		if Input.get_connected_joypads().is_empty(): return false
		var value := Input.get_joy_axis(Input.get_connected_joypads()[0], event.axis)
		if (value>0.0) != (event.axis_value>0): return false
		elif abs(value)>0.25:
			return true
	return false

func is_pressed() -> bool:
	for event in inputs:
		if is_event_pressed(event):
			return true
	return false
