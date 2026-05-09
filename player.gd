extends CharacterBody2D

var lanes = [129.0, 265.0, 393.0]
var current_lane = 1

func _ready():
	position.x = lanes[current_lane]

func _process(_delta):
	if Input.is_action_just_pressed("ui_left") or Input.is_action_just_pressed("move_a"):
		if current_lane > 0:
			current_lane -= 1
			play_skrt() 
			
	if Input.is_action_just_pressed("ui_right") or Input.is_action_just_pressed("move_d"):
		if current_lane < 2:
			current_lane += 1
			play_skrt() 
	
	# Snappy handling for high-speed weaving
	position.x = lerp(position.x, lanes[current_lane], 0.5)
	move_and_slide()


func play_skrt():
	# If the node exists, play it
	if has_node("ScreechPlayer"):
		
		if $ScreechPlayer.playing:
			$ScreechPlayer.stop()
		
		$ScreechPlayer.pitch_scale = randf_range(0.9, 1.1)
		$ScreechPlayer.play()

func _on_hitbox_area_entered(_area):
	get_tree().reload_current_scene()
