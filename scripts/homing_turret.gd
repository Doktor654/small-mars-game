extends BuildingResource

@export var bullet : PackedScene
var enemies_in_range :Array = []
var closest_enemy
var most_hp_enemy
var collisions : Array = []

var selected : bool = false
var inside : bool = false



func _ready() -> void:
	type = types[3]
	HealthBar.max_value = MAX_HP
	HealthBar.value = HP
	HealthBar.hide()
	$Detection.input_pickable = true
	#$Detection/CollisionShape2D.input_pickable = true

func _physics_process(delta: float) -> void:
	#print("Enemies : ", enemies_in_range, "Target: ", target)
	if $Range2.visible:
		var mt = $Range2.material
		var phase = mt.get_shader_parameter("phase")
		$Range2.rotation += 0.005
		
	if enemies_in_range.is_empty():
		return
	else:
		for e in enemies_in_range:
			#print("e: ", e)
			if most_hp_enemy != null:
				if e.hp < most_hp_enemy.hp:
					most_hp_enemy = e
			else:
				most_hp_enemy = e
			
		target = most_hp_enemy
		
func shoot():
	var b = bullet.instantiate()
	b.global_position = global_position
	#b.direction = b.global_position.direction_to(target.global_position)
	b.target = target
	b.direction =  b.global_position.direction_to($ShotMarker.global_position)
	#b.look_at(b.direction)
	get_tree().current_scene.add_child(b)
	#$Turret/TurretSprite/Muzzle.frame = randi_range(0, 2)

func show_range():
	$Range2.show()
func hide_range():
	$Range2.hide()

func _on_range_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemy"):
		enemies_in_range.append(body)


func _on_shoot_timer_timeout() -> void:
	
	
	if target != null:
		$AnimationPlayer.play("Shoot")

	


func _on_detection_mouse_exited() -> void:
	inside = false


func _on_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("Building") and body != self:
		print("Cant place mate")
		collisions.append(body)
		can_place = false


func _on_detection_body_exited(body: Node2D) -> void:
	collisions.erase(body)
	if collisions.is_empty():
		can_place = true


func _on_range_body_exited(body: Node2D) -> void:
	if body in enemies_in_range:
		enemies_in_range.erase(body)
		if target == body:
			target = null
	if enemies_in_range.size() <= 0:
		$AnimationPlayer.play("RESET")


func _on_detection_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		inside = true
		print("Clickad på mig")
		show_range()
		selected = true


func _on_detection_area_entered(area: Area2D) -> void:
	print("Area entered")
	if area.is_in_group("BuildZone"):
		print("On Planet")
		on_planet = true


func _on_detection_area_exited(area: Area2D) -> void:
	if area.is_in_group("BuildZone"):
		on_planet = false
