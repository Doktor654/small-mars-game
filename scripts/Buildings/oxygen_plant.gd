extends BuildingResource

var collisions : Array = []

func _ready() -> void:
	type = types[2]
	materialen = Global.oxygen
	HealthBar.max_value = MAX_HP
	HealthBar.value = HP
	HealthBar.hide()

func _on_produce_timer_timeout() -> void:
	if placed:
		produce_materials()
		Global.oxygen += 10
		print("Energy: ", Global.energy)


func _on_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("Building") and body != self:
		print("Cant place mate")
		collisions.append(body)
		can_place = false


func _on_detection_body_exited(body: Node2D) -> void:
	collisions.erase(body)
	if collisions.is_empty():
		can_place = true


func _on_detection_area_entered(area: Area2D) -> void:
	print("Area entered")
	if area.is_in_group("BuildZone"):
		print("On Planet")
		on_planet = true


func _on_detection_area_exited(area: Area2D) -> void:
	if area.is_in_group("BuildZone"):
		on_planet = false
