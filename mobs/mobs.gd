extends CharacterBody2D

var enter_fight = false

func _physics_process(_delta: float) -> void:
	animations()


func animations():
	if enter_fight :
		$AnimationPlayer.play("fight")
	else:
		$AnimationPlayer.play("idle")
