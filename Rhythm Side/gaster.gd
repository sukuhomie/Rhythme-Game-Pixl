extends Button



func _ready() -> void :
	pass



func _process(delta: float) -> void :
	pass


func _on_pressed() -> void :
	Signals.fun_value_66 = true
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(4.73).timeout
	get_tree().quit()
