extends Node2D

var hp_count = 3

func _ready():
	Signals.TookDamage.connect(TookDamage)
	Signals.GhostTapping.connect(GhostTapping)
	Signals.Is_Alive = true
	hp_count = 3
	
	
	
func GhostTapping():
	if Signals.can_take_damage == true:
		Signals.can_take_damage = false
		await get_tree().create_timer(1).timeout
		Signals.can_take_damage = true
	
func TookDamage():
	print("hai")
	if Signals.can_take_damage == true:
		if hp_count != 0:
			hp_count = hp_count - 1
			print(hp_count)
			if hp_count == 2:
				$HeartThree.frame = 1
			if hp_count == 1:
				$HeartTwo.frame = 1
			if hp_count == 0:
				$HeartOne.frame = 1
				Signals.Is_Alive = false
				Signals.is_finished = true
			
			
			
			
