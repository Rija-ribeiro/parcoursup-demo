class_name MenuGroup extends Resource

var menus:Array[Menu]

#region modification du chemin
var path:Array[int]:
	set=set_menu_path

func hide_menu() -> void: if not path.is_empty(): menus[path.back()].hide()
func show_menu() -> void:
	if not path.is_empty():
		var menu := menus[path.back()]
		menu.show()
		for child in menu.get_children():
			if child is Control:
				child.grab_focus()
				break

func set_menu_path(value:Array[int]):
	hide_menu()
	path = value
	show_menu()

func go_to(new:int) -> void:
	hide_menu()
	if new in path: path.resize(path.find(new))
	else: path.append(new)
	show_menu()

func go_back() -> void:
	hide_menu()
	path.remove_at(-1)
	show_menu()
#endregion

func add(menu:Menu) -> int:
	menus.append(menu)
	return menus.size()-1
