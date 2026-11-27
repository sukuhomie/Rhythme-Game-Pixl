extends CanvasLayer

func _ready() -> void:
	Signals.Started.connect(visibald)

func _process(delta):
		if Signals.is_finished == true:
			visible = true
		else:
			visible = false
		

func visibald():
	visible == false
	print("gg fricking ez")
