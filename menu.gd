extends Node2D

@onready var title = $"CanvasLayer/Label"
@onready var start_but = $"CanvasLayer/Start_Button"
@onready var music_but = $"CanvasLayer/Music_Button"
@onready var quit_but = $"CanvasLayer/Quit_Game"
@onready var credit_but = $"CanvasLayer/Credit_Button"

func _ready() -> void:
	pass


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_test.tscn")

func _on_music_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Rhythm Side/button_test.tscn")

func _on_quit_game_pressed() -> void:
	print("Game Closed :/")
	get_tree().quit()
