extends CanvasLayer

func _process(delta):
	
	if Signals.is_finished == true:
	
		visible = false
