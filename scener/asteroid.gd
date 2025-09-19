extends CharacterBody2D
var possible_targets : Array
var target
var target_pos
var target_attack_pos
var speed :int =  1750
var hp : int = 500
var max_hp : int = 500

var bodies_inside : Array

var explosion_particle = preload("res://scener/explosion.tscn").instantiate()

func _ready() -> void:
	$AnimationPlayer.play("FadeIn")
	for b in get_tree().get_nodes_in_group("Building"):
		possible_targets.append(b)
		print("b")
			
	var randi_build = randi_range(0, possible_targets.size() - 1)
	if !possible_targets.is_empty():
		target = possible_targets[randi_build]
		target_attack_pos = Vector2(target.global_position.x, target.global_position.y - 49)
		target_pos = global_position.direction_to(Vector2(target.global_position.x, target.global_position.y - 49))
		print("target: ", target)
		
func _physics_process(delta: float) -> void:
	if target and global_position.distance_to(target_attack_pos) >= 10.0:
		velocity = target_pos * speed * delta
		$Sprite2D.rotation += 0.01

	move_and_slide()

func look_for_new_target():
	for b in get_tree().get_nodes_in_group("Building"):
		possible_targets.append(b)
		#print("b")
			
	var randi_build = randi_range(0, possible_targets.size() - 1)
	if !possible_targets.is_empty():
		target = possible_targets[randi_build]
		if is_instance_valid(target):
			target_attack_pos = Vector2(target.global_position.x, target.global_position.y - 49)
			target_pos = global_position.direction_to(Vector2(target.global_position.x, target.global_position.y - 49))
			#Eprint("target: ", target)
			
#Looking for new target
func _process(delta: float) -> void:
	if target == null:
		look_for_new_target()
		
func hit(damage):
	hp -= damage
	if hp <= 0:
		queue_free()

func on_impact():
	explosion_particle.global_position = global_position
	#explosion_particle.anim_player.play("Explode")
	get_tree().current_scene.add_child(explosion_particle)
	queue_free()


func _on_impact_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Building"):
		on_impact()
