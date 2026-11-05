extends Node2D

@onready var player: Node2D = $Player
@onready var door_1: Marker2D = $SpawnPoint/Marker1
@onready var door_2: Marker2D = $SpawnPoint/Marker2
var change_scene_ok: bool = false

func _ready() -> void:
	match Global.entry_door :
		"door_1" :
			player.global_position = door_1.global_position
		"door_2" :
			player.global_position = door_2.global_position
	await get_tree().create_timer(1).timeout
	change_scene_ok = true
	print("access doors")


func _on_door_1_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and change_scene_ok == true:
		Global.entry_door = "door_1"
		get_tree().change_scene_to_file("res://levels/level_test_3.tscn")

func _on_door_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and change_scene_ok == true:
		Global.entry_door = "door_2"
		get_tree().change_scene_to_file("res://levels/level_test_2.tscn")
