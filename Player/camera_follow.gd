extends Camera2D

@onready var ground: TileMapLayer = $"../TileMapLayer"
@onready var player: CharacterBody2D = $"../Player"
@onready var FadeSquare: Sprite2D = $"../Camera/CameraTransition/FadeSquare"
@onready var BlackSquareLeft1: Sprite2D = $"../Camera/CameraTransition/BlackSquare1"
@onready var BlackSquareLeft2: Sprite2D = $"../Camera/CameraTransition/BlackSquare3"
@onready var BlackSquareRight: Sprite2D = $"../Camera/CameraTransition/BlackSquare2"
@onready var CameraMarkerLeft: Marker2D = $"../Camera/CameraMarkers/MarkerLeft"
@onready var CameraMarkerRight: Marker2D = $"../Camera/CameraMarkers/MarkerRight"

var horizontal_dead_zone: int = 30
var vertical_dead_zone: int = 30
var follow_speed: float = 15000.0

func _ready() -> void:
	setup_camera_limits()
	await get_tree().create_timer(0.1).timeout
	
	follow_speed = 150.0
	FadeSquare.modulate.a = 1.0
	
	await get_tree().create_timer(1.0).timeout
	FadeSquare.visible = true
	fade_in()
	
	BlackSquareLeft1.visible = false
	BlackSquareRight.visible = false
	BlackSquareLeft2.visible = false
	

func _physics_process(delta: float) -> void:
	update_camera_position(delta)
	if Input.is_action_just_pressed("test"):
		fade_in()

func setup_camera_limits():
	await get_tree().create_timer(0.01).timeout
	global_position = player.global_position
	FadeSquare.global_position = player.position
	
	CameraMarkerLeft.global_position.x = player.global_position.x + 540.0
	CameraMarkerRight.global_position.x = player.global_position.x - 540.0
	CameraMarkerLeft.global_position.y = player.global_position.y
	CameraMarkerRight.global_position.y = player.global_position.y
	
	BlackSquareLeft1.global_position.x = CameraMarkerLeft.global_position.x
	BlackSquareLeft2.global_position.x = CameraMarkerLeft.global_position.x
	BlackSquareRight.global_position.x = CameraMarkerRight.global_position.x
	
	BlackSquareLeft1.global_position.y = CameraMarkerLeft.global_position.y + 120.0
	BlackSquareLeft2.global_position.y = CameraMarkerLeft.global_position.y - 120.0
	BlackSquareRight.global_position.y = CameraMarkerRight.global_position.y
	
	var used_rect = ground.get_used_rect()
	var cell_size = ground.tile_set.tile_size
	var map_width = used_rect.size.x * cell_size.x
	var map_height = used_rect.size.y * cell_size.y
	
	limit_left = used_rect.position.x * cell_size.x
	limit_right = limit_left + map_width
	limit_top = used_rect.position.y * cell_size.y
	limit_bottom = limit_top + map_height
	
	print("TileMap Limit", limit_left,",", limit_right,",", limit_top,",", limit_bottom)

func battle_transition():
	CameraMarkerRight.global_position.x = global_position.x + 540
	CameraMarkerRight.global_position.y = global_position.y
	CameraMarkerLeft.global_position.x = global_position.x - 540
	CameraMarkerLeft.global_position.y = global_position.y



func update_camera_position(delta):
	if not player:
		return
	
	var player_pos = player.global_position
	var camera_pos = global_position
	var fade_pos = FadeSquare.global_position
	var squareL1 = BlackSquareLeft1.global_position
	var squareR = BlackSquareRight.global_position
	var squareL2 = BlackSquareLeft2.global_position
	
	var target_pos = camera_pos
	var target_fade = fade_pos
	var target_sqrL1 = squareL1
	var target_sqrR = squareR
	var target_sqrL2 = squareL2
	
	if abs(player_pos.x - camera_pos.x) > horizontal_dead_zone :
		target_pos.x = player_pos.x
		target_fade.x = player_pos.x
		target_sqrL1.x = player_pos.x
		target_sqrR.x = player_pos.x
		target_sqrL2.x = player_pos.x
		
	if player_pos.y < camera_pos.y - vertical_dead_zone :
		target_pos.y = player_pos.y
	elif player_pos.y > camera_pos.y + vertical_dead_zone :
		target_pos.y = player_pos.y
	
	position.x = move_toward(position.x, target_pos.x, follow_speed * delta)
	FadeSquare.global_position.x = move_toward(position.x, target_fade.x, follow_speed * delta)
	#BlackSquareLeft1.global_position.x = move_toward(BlackSquareLeft1.global_position.x, target_fade.x, follow_speed * delta)
	#BlackSquareRight.global_position.x = move_toward(BlackSquareRight.global_position.x, target_sqrR.x, follow_speed * delta)
	#BlackSquareLeft2.global_position.x = move_toward(BlackSquareLeft2.global_position.x, target_sqrL2.x, follow_speed * delta)
	
	if player_pos.y > camera_pos.y :
		position.y = move_toward(position.y, target_pos.y, player.velocity.y * delta)
		FadeSquare.global_position.y = move_toward(FadeSquare.global_position.y, target_fade.y, player.velocity.y * delta)
		BlackSquareLeft1.global_position.y = move_toward(BlackSquareLeft1.global_position.y, target_sqrL1.y, player.velocity.y * delta)
		BlackSquareRight.global_position.y = move_toward(BlackSquareRight.global_position.y, target_sqrR.y, player.velocity.y * delta)
		BlackSquareLeft2.global_position.y = move_toward(BlackSquareLeft2.global_position.y, target_sqrL2.y, player.velocity.y * delta)
	else: 
		position.y = move_toward(position.y, target_pos.y, follow_speed * delta)
		FadeSquare.global_position.y = move_toward(FadeSquare.global_position.y, target_pos.y, follow_speed * delta)
		BlackSquareLeft1.global_position.y = move_toward(BlackSquareLeft1.global_position.y, target_sqrL1.y, follow_speed * delta)
		BlackSquareRight.global_position.y = move_toward(BlackSquareRight.global_position.y, target_sqrR.y, follow_speed * delta)
		BlackSquareLeft2.global_position.y = move_toward(BlackSquareLeft2.global_position.y, target_sqrL2.y, follow_speed * delta)


func fade_in() -> void :
	var tween = create_tween()
	
	tween.tween_property(
		FadeSquare,
		"modulate:a",
		1.0,
		2.0
	)

func fade_out() -> void :
	var tween = create_tween()
	
	tween.tween_property(
		FadeSquare,
		"modulate:a",
		0.0,
		2.0
	)
