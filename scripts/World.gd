extends Node2D

var enemies = preload("res://scener/enemy.tscn")
var asteroids = preload("res://scener/asteroid.tscn")

func _ready() -> void:
	Global.GridMapen = $BuildinGrid


func _on_ufo_spawner_timeout() -> void:
	var randi_pos_top = Vector2(randi_range(-2000, 2000), -2000)
	var randi_pos_bot = Vector2(randi_range(-2000, 2000), 2000)
	var randi_pos_right = Vector2(2000, randi_range(-2000, 2000))
	var randi_pos_left = Vector2(2000, randi_range(-2000, -2000))
	if Global.first_building_placed:
		var poses = [randi_pos_top, randi_pos_bot, randi_pos_left, randi_pos_right]
		var r = randi_range(0, 3)
		var pos = poses[r]
		var e = enemies.instantiate()
		e.global_position = pos
		add_child(e)
		$UFOSpawner.wait_time = randi_range(4, 12)
		print("Wait time: ", $UFOSpawner.wait_time)


func _on_asteroid_spawner_timeout() -> void:
	var randi_pos_top = Vector2(randi_range(-2000, 2000), -2000)
	if Global.first_building_placed:
		var pos = randi_pos_top
		var e = asteroids.instantiate()
		e.global_position = pos
		add_child(e)
		$AsteroidSpawner.wait_time = randi_range(50, 75)
		print("Wait time: ", $AsteroidSpawner.wait_time)


func _on_ufo_spawner_2_timeout() -> void:
	print("Dags för spawner 2")
	var randi_pos_top = Vector2(randi_range(-2000, 2000), -2000)
	var randi_pos_bot = Vector2(randi_range(-2000, 2000), 2000)
	var randi_pos_right = Vector2(2000, randi_range(-2000, 2000))
	var randi_pos_left = Vector2(2000, randi_range(-2000, -2000))
	if Global.first_building_placed:
		var poses = [randi_pos_top, randi_pos_bot, randi_pos_left, randi_pos_right]
		var r = randi_range(0, 3)
		var pos = poses[r]
		var e = enemies.instantiate()
		e.global_position = pos
		add_child(e)
		$UFOSpawner2.wait_time = randi_range(1, 6)
		$UFOSpawner2.start()
		print("Wait time: ", $UFOSpawner2.wait_time)
