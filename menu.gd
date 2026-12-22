extends Node2D





func _on_start_pressed() -> void :
	get_tree().change_scene_to_file("res://levels/level_test_4.tscn")



func _on_music_pressed() -> void :
	get_tree().change_scene_to_file("res://Rhythm Side/button_test.tscn")

func _on_exit_pressed() -> void :
	get_tree().quit()
