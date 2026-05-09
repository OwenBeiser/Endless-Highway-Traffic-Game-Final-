extends Area2D

var speed = 400.0

# This is called by Main.gd when the car spawns
func update_speed(world_speed):
	# The enemy moves at the world speed MINUS 400.
	# This keeps them on screen but makes you "gain" on them rapidly.
	speed = world_speed - 400.0

func _process(delta):
	# Move relative to the player's world speed
	position.y += speed * delta
	
	if position.y > 1000:
		queue_free()
