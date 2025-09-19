extends Area2D

var direction
var speed = 75.0
const MAXSPEED = 75.0
const DAMAGE : int = 200
var locked_in : bool = false
var target
var Richard : bool = true

func _process(delta: float) -> void:
	if !locked_in:
		pass
	if locked_in:
		if target != null:
			direction = global_position.direction_to(target.global_position)
			var t = get_tree().create_tween()
			t.tween_property(self, "rotation", get_angle_to(target.global_position), 0.2)
		#	look_at(target.global_position)
	if target == null:
		explode()

	position += direction * speed * delta
	#look_at(direction)
	


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Outside"):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemy"):
		body.hit(DAMAGE)
		print("Removed")
		queue_free()


func _on_lock_in_timer_timeout() -> void:
	locked_in = true

func explode():
	queue_free()
