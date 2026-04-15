class_name SMMachine extends Node

@export var root:Node
@export var curent_state:String:
	set = set_curent_state
@export_flags("idle", "physics") var auto_exit_on = 2
var states:Dictionary[String, SMState]

func set_curent_state(new_state:String):
	var old_state = curent_state
	var old_dependences = get_dependences(old_state)
	var new_dependences = get_dependences(new_state)
	for state in old_dependences:
		if state not in new_dependences:
			states[state]._exit(new_state)
	curent_state = new_state
	for state in new_dependences:
		if state not in old_dependences:
			states[state]._enter(old_state)

func _ready() -> void:
	for child in get_children():
		if child is SMState:
			states[child.name] = child

func get_dependences(state:String) -> Array[String]:
	if state not in states: return []
	var result:Array[String] = [state]
	for substate in states[state].combine_with:
		result += get_dependences(substate)
	return result

func try_auto_exit():
	for state in states[curent_state].auto_exits:
		if states[state]._want_enter():
			curent_state = state
			break

func _process(delta: float) -> void:
	for state in get_dependences(curent_state):
		states[state]._update(delta)
	if Math.to_bits(auto_exit_on)[0]:
		try_auto_exit()

func _physics_process(delta: float) -> void:
	for state in get_dependences(curent_state):
		states[state]._physics_update(delta)
	if Math.to_bits(auto_exit_on)[1]:
		try_auto_exit()
