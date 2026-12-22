extends Button

func _ready() -> void:
	Signals.is_playtesting = false

func _on_pressed() -> void:
<<<<<<< Updated upstream
	Signals.level = name

	print(Signals.level)
	get_tree().change_scene_to_file("res://Rhythm Side/levels/game_level.tscn")
=======
	if Signals.fun_value_66 == false:
		Signals.level = name
		print(Signals.level)
		get_tree().change_scene_to_file("res://Rhythm Side/levels/game_level.tscn")
		Signals.is_playtesting = true
>>>>>>> Stashed changes
	
