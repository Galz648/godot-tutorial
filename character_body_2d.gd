extends CharacterBody2D

const SPEED := 300.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

signal move_input(direction)

func _ready():
	#move_input.connect(_on_move_input)
	pass
func handle_walking(direction: Vector2):
	var last_direction = Vector2(0,0)
	if direction == Vector2(-1, 0): 
	#if direction != Vector2.ZERO:
		animated_sprite.flip_h = false
		animated_sprite.play("WalkLeft")
		#animated_sprite.flip_h = direction.x < 0
		
	elif (direction == Vector2(1,0)):
		animated_sprite.flip_h = true
		animated_sprite.play("WalkLeft")
		
	elif (direction == Vector2(0,-1)):
		animated_sprite.play("WalkUp")
	else:
		#if (direction == Vector2(0,1)):
			
		animated_sprite.play()
		
	last_direction = direction
func _input(event):
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	print(dir)
	if dir != Vector2.ZERO:
		emit_signal("move_input", dir)

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	velocity = direction * SPEED
	$Camera2D.global_position = global_position
	handle_walking(direction)

	move_and_slide()

	print("global position:", global_position)
	#
#func _on_move_input(direction: Vector2):
	#velocity = direction * SPEED
	#move_and_slide()
