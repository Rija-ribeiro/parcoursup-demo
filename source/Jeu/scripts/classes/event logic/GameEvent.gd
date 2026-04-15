class_name GameEvent extends EventLogic

enum channels{persistant, temporary, live_only}
@export_subgroup("Trigger Reason")
@export var persistant:Glob.custom_bool
@export var temporary := Glob.custom_bool.INHERIT
@export var default_temporary_time:int
var live_only := Glob.custom_bool.INHERIT

var temporary_time_out:int
var live_only_cooldown:bool

func trigger(value:bool, channel:channels):
	if not is_multiplayer_authority(): return
	var cbool_value:Glob.custom_bool = Glob.custom_bool.values()[int(value)]
	match  channel:
		channels.persistant:
			persistant = cbool_value
		channels.temporary:
			temporary = cbool_value
			temporary_time_out = round(World.save.time+default_temporary_time)
		channels.live_only:
			live_only = cbool_value
			live_only_cooldown = true
	update_trigger()

func _physics_process(_delta: float) -> void:
	if not is_multiplayer_authority(): return
	if live_only_cooldown:
		live_only_cooldown = false
	else:
		live_only = Glob.custom_bool.INHERIT
		update_trigger()
	if temporary!=Glob.custom_bool.INHERIT:
		if World.save.time>temporary_time_out:
			temporary = Glob.custom_bool.INHERIT
			update_trigger()

func _enter_tree() -> void:
	if not is_multiplayer_authority(): return
	load_state()
	World.save_game.connect(save_state)

func update_trigger() -> void:
	if live_only != Glob.custom_bool.INHERIT:
		is_triggered = live_only == Glob.custom_bool.TRUE
	elif temporary != Glob.custom_bool.INHERIT:
		is_triggered = temporary == Glob.custom_bool.TRUE
	else:
		is_triggered = persistant == Glob.custom_bool.TRUE

"""
0 FF 000
1 TF 001
2 FT 010
3 TT 011
4 FI 100
5 TI 101
"""

func load_state() -> void:
	var key := Glob.get_node_game_id(self)
	if key not in World.save.game_events: return
	var value = World.save.game_events[key]
	persistant = Glob.custom_bool.values()[value[0]]
	temporary = Glob.custom_bool.values()[value[1]]
	temporary_time_out = value[2]
	update_trigger()

func save_state() -> void:
	var key := Glob.get_node_game_id(self)
	var value:Array
	value.append(persistant)
	value.append(temporary)
	value.append(temporary_time_out)
	World.save.game_events[key] = value
