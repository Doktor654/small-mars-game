extends StaticBody2D
class_name BuildingResource

#prices
@export var Worker_price : int
@export var Oxygen_price : int
@export var Energy_price : int

@export var HP : int
@export var MAX_HP : int

var types = ["House", "SolarPanel", "Oxygen", "Turret"]
@export var type : String
@export var placed : bool = false
var can_place : bool = true
var on_planet : bool = false
@export var place_particles : GPUParticles2D
const GRID_SIZE = Vector2(32, 32)
@export var detection : Area2D
@export var anim_player : AnimationPlayer
@export var materialen : int
@export var sprite : Sprite2D
@export var HealthBar : ProgressBar
#House
signal on_placed
var connected : bool = false
var connected_to_core : bool = false
var core : bool = false

#Turret
var target = null
@export var turret_node : Node2D
@export var shoot_timer : Timer

func _ready() -> void:
	Global.building_placing = self
	print("BuildingResource")
	detection.connect("area_entered", on_area_entered)
	detection.connect("area_exited", on_area_exited)
	detection.connect("body_entered", on_collided_with_bod)
	detection.connect("body_exited", body_extited)
	HealthBar.max_value = MAX_HP
	HealthBar.value = HP
	HealthBar.hide()


func _process(delta: float) -> void:
	placeBuilding(delta)

func placeBuilding(delta):
	#not placed logic
	if !placed and Global.placing:
		global_position = get_global_mouse_position()
		#var target = get_global_mouse_position()
		var target = global_position.snapped(GRID_SIZE)
		var t = get_tree().create_tween()
		t.tween_property(self, "global_position", target, 0.2)
		if can_place and on_planet:
			sprite.modulate = Color.hex(0x00e3f270)
		elif !can_place or !on_planet:
			sprite.modulate = Color.hex(0xff000070)
		
		#placement
	if Input.is_action_just_pressed("click") and can_place and on_planet and !placed and (Global.workers + Worker_price) <= Global.MaxWorkers and Global.oxygen >= Oxygen_price and Global.energy >= Energy_price:
		placed = true
		
		Global.placing = false
		sprite.modulate = Color(1, 1, 1, 1)
		place_particles.emitting = true
		Global.workers += Worker_price
		Global.energy -= Energy_price
		Global.oxygen -= Oxygen_price
		if Global.first_building_placed == false:
			Global.first_building_placed = true
		
		#houses
		if type == types[0]:
			on_placed.emit()
			if connected and Global.houses.size() > 0 and (connected_to_core or core):
				Global.MaxWorkers += 5
			if Global.houses.size() <= 0:
				Global.MaxWorkers += 5
				core = true
				sprite.set_modulate(Color.hex(0x4183dc)) 
				if anim_player:
					if anim_player.has_animation("PopUp"):
						anim_player.play("PopUp")
			Global.houses.append(self)

	if Input.is_action_just_pressed("esc") and Global.placing and !placed:
		Remove()
		
	if type == types[3]:
		turret_logic(500, delta)
		
func produce_materials():
	materialen += 1
	if anim_player and anim_player.has_animation("PopUp"):
		anim_player.play("PopUp")
	

func on_collided_with_bod(body):
	if body.is_in_group("Building"):
		print("Cant place mate")
		can_place = false
func body_extited(body):
	can_place = true
	
func Remove():
	Global.placing = false
	Global.building_placing = null
	queue_free()


#turret Logic
func turret_logic(rotationSpeed, delta):
	if placed:
		if target == null:
			var t = get_tree().create_tween()
			t.tween_property(turret_node, "rotation", (turret_node.rotation+0.025), .1)
			#turret_node.rotation += 1
		if target != null:
			var direction = (target.global_position - global_position)
			var angle_to = turret_node.transform.x.angle_to(direction)
			turret_node.rotate(sign(angle_to) * min(delta, rotationSpeed, abs(angle_to)))
			#t.tween_property(turret_node, "rotation", (turret_node.global_transform.x.angle_to(target.global_position)), .1)
			#turret_node.look_at(target.global_position)
			
			#print("rotation: ", turret_node.rotation)
			if shoot_timer.is_stopped():
				shoot_timer.start()

func hit(amount : int):
	HP -= amount
	update_healthbar()
	if HP <= 0:
		if type == types[0]:
			Global.MaxWorkers -= 5
			if core:
				get_tree().quit()
		else:
			if Worker_price > 0:
				Global.workers -= Worker_price
		
		
		queue_free()

func update_healthbar():
	if HP < MAX_HP:
		HealthBar.show()
	else:
		HealthBar.hide()
	var t = get_tree().create_tween()
	t.tween_property(HealthBar, "value", HP, .1)

func on_area_entered(area):
	print("Area entered")
	if area.is_in_group("BuildZone"):
		print("On Planet")
		on_planet = true
func on_area_exited(area):
	if area.is_in_group("BuildZone"):
		on_planet = false
