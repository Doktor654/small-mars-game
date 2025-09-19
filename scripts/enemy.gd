extends CharacterBody2D

var possible_targets : Array
var target
var target_pos
var target_attack_pos
var speed :int =  2500
var hp : int = 100
var max_hp : int = 100

var bodies_inside : Array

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
	

	#print("Inte null")
	if target and global_position.distance_to(target_attack_pos) >= 10.0:
		velocity = target_pos * speed * delta
		#print("distance : ", global_position.distance_to(target.global_position))
	if global_position.distance_to(target_attack_pos) <= 10.0:
		velocity = Vector2.ZERO
#		print("distance : ", global_position.distance_to(target.global_position))
		

	move_and_slide()

func _process(delta: float) -> void:
	if target == null:
		look_for_new_target()

func hit(damage):
	hp -= damage
	if hp <= 0:
		queue_free()


func _on_hurt_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Building"):
		bodies_inside.append(body)


func _on_hurt_area_body_exited(body: Node2D) -> void:
	if body in bodies_inside:
		bodies_inside.erase(body)


func _on_damage_timer_timeout() -> void:
	if bodies_inside.is_empty():
		$HurtAreaParticles.emitting = false
		return
		
	
	for b in bodies_inside:
		$HurtAreaParticles.emitting = true
		if b.has_method("hit"):
			b.hit(1)
		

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
