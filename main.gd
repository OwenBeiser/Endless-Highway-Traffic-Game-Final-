extends Node2D

@export var enemy_scene: PackedScene

var lanes = [129.0, 265.0, 393.0]

var score = 0.0
static var high_score = 0

var game_speed = 800.0

@onready var night_overlay = $CanvasLayer/ColorRect

var game_time = 0.0
var night_started = false


func _ready():
	load_game()

	if has_node("CanvasLayer/HighScoreLabel"):
		$CanvasLayer/HighScoreLabel.text = "Best: " + str(high_score)

	if has_node("Timer"):
		$Timer.start()

	if night_overlay:
		night_overlay.color.a = 0.0


func _process(delta):
	game_time += delta

	if game_time >= 8.0 and !night_started:
		night_started = true

	game_speed += 60.0 * delta
	$ParallaxBackground.scroll_offset.y += game_speed * delta

	score += delta

	if has_node("CanvasLayer/ScoreLabel"):
		$CanvasLayer/ScoreLabel.text = "Score: " + str(int(score))

	if int(score) > high_score:
		high_score = int(score)
		save_game()

		if has_node("CanvasLayer/HighScoreLabel"):
			$CanvasLayer/HighScoreLabel.text = "Best: " + str(high_score)

	if night_started:
		var c = night_overlay.color
		c.a += delta * 0.05
		c.a = clamp(c.a, 0.0, 0.5)
		night_overlay.color = c


func _on_timer_timeout():
	if enemy_scene:
		var enemy = enemy_scene.instantiate()
		add_child(enemy)

		enemy.position.x = lanes[randi() % lanes.size()]
		enemy.position.y = -200

		if enemy.has_method("update_speed"):
			enemy.update_speed(game_speed)

	var timer_node = get_node_or_null("Timer")
	if timer_node:
		if timer_node.wait_time > 0.12:
			timer_node.wait_time *= 0.92


func save_game():
	var file = FileAccess.open("user://save.dat", FileAccess.WRITE)
	file.store_var(high_score)
	file.close()


func load_game():
	if FileAccess.file_exists("user://save.dat"):
		var file = FileAccess.open("user://save.dat", FileAccess.READ)
		high_score = file.get_var()
		file.close()
