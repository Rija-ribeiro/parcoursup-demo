extends Object
class_name Authorizer

var authorizations:Dictionary[StringName, Variant]

class timer:
	var initial_time:float
	var time_left:float
	func _init(time:float) -> void: initial_time = time
	func refresh(delta:float) -> void:
		if is_unlocked():
			time_left -= delta
	func lock() -> void: time_left = 0
	func unlock() -> void: time_left = initial_time
	func is_unlocked() -> bool: return time_left>0

class condition:
	var locked:bool
	func refresh(_delta): pass
	func lock() -> void: locked = true
	func unlock() -> void: locked = false
	func is_unlocked() -> bool: return not locked

class instable:
	var locked:bool
	var will_be_locked:bool
	func refresh(_delta):
		if will_be_locked: locked = true
		else: will_be_locked = true
	func lock() -> void: locked = true
	func unlock() -> void:
		locked = false
		will_be_locked = false
	func is_unlocked() -> bool: return not locked

func add_timer(name:StringName, time:float) -> void:
	authorizations[name] = timer.new(time)

func add_condition(name:StringName) -> void:
	authorizations[name] = condition.new()

func add_instable(name:StringName) -> void:
	authorizations[name] = instable.new()

func refresh(delta:float):
	for name:StringName in authorizations:
		authorizations[name].refresh(delta)

func lock(name:StringName) -> void:
	authorizations[name].lock()

func unlock(name:StringName) -> void:
	authorizations[name].unlock()

func is_unlocked(name:StringName) -> bool:
	return authorizations[name].is_unlocked()
