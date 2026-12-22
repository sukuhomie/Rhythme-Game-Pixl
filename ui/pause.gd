
# pause.gd

extends Control

<<<<<<< Updated upstream
var play = false
=======
var play = true
>>>>>>> Stashed changes
var is_paused = false

func _ready() -> void:
	self.visible = false

func _process(_delta: float) -> void:
	if play == true :
		if Input.is_action_just_pressed("ui_cancel") and is_paused == false:
			self.visible = true
			is_paused = true
			get_tree().paused = true
			
		elif Input.is_action_just_pressed("ui_cancel") and is_paused == true :
			self.visible = false
			is_paused = false
			get_tree().paused = false

func _on_resume_pressed() -> void:
	self.visible = false
	is_paused = false
	get_tree().paused = false
	
<<<<<<< Updated upstream
func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")
=======
func _on_quit_pressed() -> void:
		get_tree().paused = false
		get_tree().change_scene_to_file("res://menu.tscn")
		print("deez nuts")
>>>>>>> Stashed changes
