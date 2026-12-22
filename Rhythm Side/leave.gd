extends Button


func _on_pressed() -> void :
	get_tree().change_scene_to_file("res://menu.tscn")
	print("game left")

func _process(delta: float) -> void :
	if Signals.fun_value_66 == true:
		disabled = true
