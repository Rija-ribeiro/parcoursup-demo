class_name MenuLinkButton extends Button

@export var menu:Menu
@export var group:MenuGroup

func _enter_tree() -> void:
	pressed.connect(
		func () -> void:
			if is_instance_valid(menu): menu.display()
			else: group.go_back()
	)
