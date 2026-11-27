extends Node2D

var hp_count = 3

func _ready():
	Signals.TookDamage.connect(TookDamage)
	Signals.Is_Alive = true
	hp_count = 3
	
func TookDamage():
	print("hai")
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
			
			
			
			
