extends Resource
class_name Dialog

@warning_ignore("unused_signal")
signal finished

@export var texts:Array[String]

func add_multiline(text:String, spit_char:="\n"):
	texts.append_array(text.split(spit_char))

func get_line(i:int):
	return texts[i]

func line_len(i:int) -> int:
	return texts[i].length()

func lenght() -> int:
	return texts.size()
