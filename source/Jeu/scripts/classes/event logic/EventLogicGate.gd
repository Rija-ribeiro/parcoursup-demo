class_name EventLogicGate extends EventLogic

@export var and_mod:bool
@export var inputs:Dictionary[EventLogic, bool]:
	set(value): pass

func _ready() -> void:
	if not is_multiplayer_authority(): return
	for input in inputs:
		input.triggered_changed.connect(update_trigger)

func update_trigger(_value:bool=false):
	pass
	for input in inputs:
		if and_mod:
			if input.is_triggered != inputs[input]:
				is_triggered = false
		elif input.is_triggered == inputs[input]:
			is_triggered = true
	is_triggered = and_mod
