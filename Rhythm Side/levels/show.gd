extends Control



func _process(delta):
	if Signals.is_finished == true:

		$CanvasLayer.visible = true
		$CanvasLayer / TotalScore.text = "Your total score is: " + Signals.points + "pts."
		$CanvasLayer / MaxCombo.text = "Your max score is: " + Signals.maxcombo + "."
