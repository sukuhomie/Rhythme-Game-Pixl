extends Node2D

@onready var player: Node2D = $Player
@onready var door_1: Marker2D = $SpawnPoint/Marker1
@onready var door_2: Marker2D = $SpawnPoint/Marker2
var change_scene_ok: bool = false
var DONT_TP_I_SWEAR = false

func _ready() -> void:
	if Signals.is_returning == true:
		DONT_TP_I_SWEAR = true
	match Global.entry_door :
		"door_1" :
			player.global_position = door_1.global_position
		"door_2" :
			player.global_position = door_2.global_position
	await get_tree().create_timer(0.5).timeout
	change_scene_ok = true

<<<<<<< Updated upstream
=======
<<<<<<< Updated upstream
func _process(_delta: float) -> void:
	dist_mob_test = player.global_position.distance_to(mob_test.global_position)
	
	if dist_mob_test <= 20 :
		pass # <--- Démarer fight du mob "test"
		print("fight !")
=======


func _process(_delta: float) -> void:
	dist_mob_test = player.global_position.distance_to(mob_test.global_position)
	if DONT_TP_I_SWEAR == true:
		pass
	else:
		if dist_mob_test <= 20 :
			Signals.FightStarting.emit($Player.global_position, $mobs.name)
			print("fight !")
			print(DONT_TP_I_SWEAR)
>>>>>>> Stashed changes

>>>>>>> Stashed changes
func _on_door_1_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and change_scene_ok == true:
		Global.entry_door = "door_1"
		get_tree().change_scene_to_file("res://levels/level_test_3.tscn")

func _on_door_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and change_scene_ok == true:
		Global.entry_door = "door_2"
		get_tree().change_scene_to_file("res://levels/level_test_2.tscn")
