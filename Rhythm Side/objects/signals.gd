extends Node2D

signal IncrementScore(incr: int)

signal IncrementCombo()
signal ResetCombo()

signal CreateFallingKey(button_name: String)
signal KeyListenerPress(button_name: String, array_num: int)

signal TookDamage()
signal Started()
<<<<<<< Updated upstream
=======
signal GhostTapping()


var can_take_damage = true
>>>>>>> Stashed changes

var level: String = ""

var points: String = ""

var maxcombo: String = ""

var is_finished: bool = false

var Is_Alive = true
