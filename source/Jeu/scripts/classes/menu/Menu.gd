class_name Menu extends VBoxContainer

@export var groupe:MenuGroup
var menu_id:int

func _enter_tree() -> void:
	hide()
	menu_id = groupe.add(self)

func display():
	groupe.go_to(menu_id)
