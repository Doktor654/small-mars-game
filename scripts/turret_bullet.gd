extends Area2D

var direction
const SPEED = 505.0
const DAMAGE : int = 25
func _process(delta: float) -> void:
	position += direction * SPEED * delta
	#look_at(direction)
	


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Outside"):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemy"):
		body.hit(DAMAGE)
		queue_free()
