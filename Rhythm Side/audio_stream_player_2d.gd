extends AudioStreamPlayer2D



func _ready() -> void :
	pass



func _process(delta: float) -> void :
	if Signals.fun_value_66 == true:
		stop()


func _on_finished() -> void :
	play()
