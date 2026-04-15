@tool
extends Area2D
class_name HHBox
## permet une gestions des hit et hurt box automatisée

signal on_hit(hhbox:HHBox)
signal on_hurt(hhbox:HHBox)
signal on_death

enum hit_mods{passive, triggered, soft}
@export var hit_mod:hit_mods
@export var hit_enabled := true:
	set(value):
		if value==hit_enabled: return
		hit_enabled = value
		if value:
			for hhbox in _get_hitables_HHBox():
				pasive_hit(hhbox)

@export var hurt_enabled := true:
	set(value):
		if value==hurt_enabled: return
		hurt_enabled = value
		if value:
			for hhbox in get_overlapping_areas():
				if hhbox is not HHBox: continue
				if hhbox.hit_mod==hit_mods.passive:
					hhbox.pasive_hit(self)

@export var auto_death_root:Node2D
@export_subgroup("stats")
@export var live:float
@export var damage:float

# TODO réparer ce neud et les problèmes de récurcivité
@rpc("authority", "call_remote")
func emit_set(property:StringName, value) -> void:
	if not is_multiplayer_authority(): return
	emit_set.rpc(property, value)


@export_subgroup("hit_on")
@export_flags("traps", "enemies", "players") var hit_on:int

@export_subgroup("hurted_by")
@export_flags("traps", "enemies", "players") var hurted_by:int

func _init() -> void:
	collision_layer = -2147483648
	collision_mask = -2147483648

func is_hurted_by(n:int) -> bool: return bool(hurted_by & 2**n)
func _hit_on(n:int) -> bool: return bool(hit_on & 2**n)

func _can_hit(hhbox:HHBox) -> bool: return bool(hhbox.hurted_by & hit_on)

func _get_hitables_HHBox() -> Array[HHBox]:
	var tmp:Array[HHBox]
	for hhbox in get_overlapping_areas():
		if hhbox is HHBox and _can_hit(hhbox):
			tmp.append(hhbox)
	return tmp

func _ready() -> void:
	if Engine.is_editor_hint(): return
	area_entered.connect(
		func(hhbox:HHBox):
			if hhbox is not HHBox: return
			if not hit_enabled: return
			if hit_mod!=hit_mods.passive: return
			pasive_hit(hhbox)
	)
	on_death.connect(
		func () -> void:
			if is_instance_valid(auto_death_root):
				auto_death_root.queue_free()
	)

func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint(): return
	#hurt_enabled_cooldown -= delta
	if not hit_enabled: return
	if hit_mod != hit_mods.soft: return
	soft_hit(delta)

## hit the target as a passive HHBox
func pasive_hit(target:HHBox) -> void:
	if _can_hit(target):
		on_hit.emit(target)
		target.hurt_from(self, 1.0)

## hit overlapping targets
func trigger_hit() -> void:
	for hhbox in _get_hitables_HHBox():
		on_hit.emit(hhbox)
		hhbox.hurt_from(self, 1.0)

## hit overlapping targets as a soft HHBox
func soft_hit(delta:float) -> void:
	for hhbox in _get_hitables_HHBox():
		on_hit.emit(hhbox)
		hhbox.hurt_from(self, delta)

## be hurted by the given HHBox
func hurt_from(hhbox:HHBox, delta:float) -> void:
	# condition pour être frappé
	if not hurt_enabled: return
	if live>0.0:
		live -= hhbox.damage*delta
		if live <= 0.0:
			live = 0.0
		# détection des frappes non douces
		if delta == 1.0:
			on_hurt.emit(hhbox)
		if live == 0.0:
			on_death.emit()

func hurt_from_null(value:float, delta:float) -> void:
	if not hurt_enabled: return
	if live>0.0:
		live -= value*delta
		if live <= 0.0:
			live = 0.0
		if live == 0.0:
			on_death.emit()
