extends Node2D

func _ready() -> void:
	Signals.FightStarting.connect(FightScene)

signal IncrementScore(incr: int)

signal IncrementCombo()
signal ResetCombo()

signal CreateFallingKey(button_name: String)
signal KeyListenerPress(button_name: String, array_num: int)

signal TookDamage()
signal GhostTapping()
signal Started()

<<<<<<< Updated upstream
var can_take_damage = true

=======
<<<<<<< Updated upstream
=======
signal FightStarting()
signal Returning()

var can_take_damage = true

>>>>>>> Stashed changes
>>>>>>> Stashed changes
var level: String = ""
var points: String = ""
var maxcombo: String = ""

var is_playtesting = false
var is_finished: bool = false
var Is_Alive = true

var StartingScene = ""
var enemy_attacking: String = ""
var player_position = 0
var is_returning = false

func MusicScene():
	get_tree().change_scene_to_file("res://Rhythm Side/levels/game_level.tscn")

func FightScene(pos, enemy):
	StartingScene = get_tree().current_scene.name
	enemy_attacking = enemy
	player_position = pos
	print(StartingScene)
	print(pos)
	var level_number = RandomNumberGenerator.new().randi_range(1,2)
	if level_number == 1:
		level = "RHYTHM_HELL"
	else:
		level = "beat"
	is_playtesting = false
	print(level)
	MusicScene()
	
	
























var fun_value_66 = false
