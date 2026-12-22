extends Node2D



func _ready() -> void :
	await get_tree().create_timer(0.01).timeout
	if Signals.is_returning == true:
		Signals.Returning.emit()



func _process(delta: float) -> void :
	pass
