extends Node2D

@onready var camera = $"Camera2D"
@onready var title = $"Label"
@onready var start_but = $"Start_Button"
@onready var music_but = $"Music_Button"
@onready var quit_but = $"Quit_Game"
@onready var credit_but = $"Credit_Button"

func _ready() -> void:
	title.global_position.x = camera.global_position.x
	start_but.global_position.x = camera.global_position.x
	music_but.global_position.x = camera.global_position.x
	quit_but.global_position.x = camera.global_position.x
	credit_but.global_position.x = camera.global_position.x


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_test.tscn")

func _on_music_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Rhythm Side/button_test.tscn")

func _on_quit_game_pressed() -> void:
	print("Game Closed :/")
	get_tree().quit()
