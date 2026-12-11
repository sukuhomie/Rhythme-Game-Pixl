extends Button



func _on_pressed() -> void:
	Signals.level = name

	print(Signals.level)
	get_tree().change_scene_to_file("res://Rhythm Side/levels/game_level.tscn")
	
