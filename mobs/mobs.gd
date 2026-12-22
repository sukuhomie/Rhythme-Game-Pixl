extends CharacterBody2D

var enter_fight = false


func _ready() -> void:
	visible = true
	if Signals.is_returning == true:
		visible = false
		$mob_2.disabled = true

	



func _physics_process(_delta: float) -> void:
	animations()


func animations():
	if enter_fight :
		$AnimationPlayer.play("fight")
	else:
		$AnimationPlayer.play("idle")
