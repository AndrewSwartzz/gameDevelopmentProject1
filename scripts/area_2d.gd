extends CharacterBody2D

@export var move_speed = 60
@export var direction = -1   # -1 = left, 1 = right

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Apply gravity 
	if not is_on_floor():
		velocity.y += gravity * delta

	# Move using physics system
	move_and_slide()

	# If we hit a wall, turn around
	if is_on_wall():
		direction *= -1
