@abstract
class_name EventLogic extends Node

signal triggered_changed(value:bool)
var is_triggered:bool:
	set = set_triggered,
	get = get_triggered

@rpc("authority", "call_remote")
func set_triggered(value:bool) -> void:
	if value != is_triggered:
		is_triggered = value
		if is_inside_tree():
			triggered_changed.emit(value)
	else: is_triggered = value
	if not is_multiplayer_authority(): return
	set_triggered.rpc(value)

func get_triggered() -> bool:
	if not is_inside_tree():
		push_error("GameEvent ne peut être utilisé avant sont isertion dans l'arboressance")
	return is_triggered
