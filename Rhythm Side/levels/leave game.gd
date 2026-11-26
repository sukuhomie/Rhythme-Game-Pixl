extends Button


func _on_pressed() -> void:
	#get_tree().quit()
	get_tree().change_scene_to_file("res://menu.tscn")

func _on_menu_pressed() -> void:
	pass # Replace with function body.
