extends Node2D
# This node is responsible for spawning objects into the game world.

@export var object_scene : PackedScene
# A reference to the scene we want to spawn (set in the Inspector).

@export var spawn_interval = 2.0
# How often (in seconds) a new object should be created.

var timer = 0.0
# Keeps track of how much time has passed since the last spawn.

func _process(delta):
	timer += delta
	# Add the time since the last frame to our timer (continuous update).

	if timer >= spawn_interval:
		# When enough time has passed, create a new object.
		spawn_object()
		timer = 0
		# Reset the timer so the cycle repeats.

func spawn_object():
	var obj = object_scene.instantiate()
	# Create a new instance of the selected scene.

	obj.position = Vector2(randf_range(50,750), 0)
	# Place it at a random X position at the top of the screen.

	add_child(obj)
	# Add it to the scene tree so it appears and starts running.
