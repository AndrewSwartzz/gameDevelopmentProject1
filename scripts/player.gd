extends CharacterBody2D

@export var speed = 150
@export var jump_velocity = -300
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Horizontal input
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	# Jumping
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
