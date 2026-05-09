extends Control

@export var slide_1: Texture2D
@export var slide_2: Texture2D

var current_slide = 1

func _ready():
	$TextureRect.texture = slide_1
	$Timer.wait_time = 10.0
	$Timer.one_shot = true # E
	$Timer.start()

func _on_timer_timeout():
	if current_slide == 1:
		$TextureRect.texture = slide_2
		current_slide = 2
		$Timer.wait_time = 7.0
		$Timer.start() 
	else:

		get_tree().change_scene_to_file("res://Main.tscn")
