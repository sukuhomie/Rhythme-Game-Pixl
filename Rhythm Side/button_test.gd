extends Node2D



func _on_tung_tung_pressed() -> void:
	Signals.level = name
	print(Signals.level)
	get_tree().change_scene_to_file("res://Rhythm Side/levels/game_level.tscn")

#hello
	print("i caramba")
