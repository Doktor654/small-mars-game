extends BuildingResource

var collisions : Array = []
var connection_points = []
var connections : Array = []

func _ready() -> void:
	type = types[0]
	on_placed.connect(_on_placed)
	HealthBar.max_value = MAX_HP
	HealthBar.value = HP
	HealthBar.hide()


func _input(event: InputEvent) -> void:
	pass
	#test for Line adding
	#if event is InputEventMouseButton:
		#if event.is_pressed():
			#if event.button_index == MOUSE_BUTTON_LEFT:
				#var l = Line2D.new()
				#l.add_point(Vector2.ZERO, 0)
				#l.add_point(get_global_mouse_position(), 1)
				#add_child(l)

func _on_placed():
	look_for_connections()
			
			
func look_for_connections():
	if !connections.is_empty():
		#connected = true
		for p in connection_points:
			p.find_child("Line2D").show()
		for c in connections:
			if c.get_owner().core or c.get_owner().connected_to_core:
				connected = true
				connected_to_core = true
				anim_player.play("PopUp")
				break
		for c in connections:
			if connected and c.get_owner().connected_to_core == false and c.get_owner().core == false:
				c.get_owner().connected = true
				c.get_owner().connected_to_core = true
				c.get_owner().update_max_workers()
				c.get_owner().look_for_connections()
		
func update_max_workers():
	Global.MaxWorkers += 5
	anim_player.play("PopUp")

func _on_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("Building") and body != self:
		print("Cant place mate")
		collisions.append(body)
		can_place = false


func _on_detection_body_exited(body: Node2D) -> void:
	collisions.erase(body)
	if collisions.is_empty():
		can_place = true


func _on_top_area_entered(area: Area2D) -> void:
	connections.append(area)
	connection_points.append($ConnectPoints/Top)

func _on_bot_area_entered(area: Area2D) -> void:
	connections.append(area)
	connection_points.append($ConnectPoints/Bot)

func _on_left_area_entered(area: Area2D) -> void:
	connections.append(area)
	connection_points.append($ConnectPoints/Left)

func _on_right_area_entered(area: Area2D) -> void:
	connections.append(area)
	connection_points.append($ConnectPoints/Right)

func _on_top_area_exited(area: Area2D) -> void:
	connections.erase(area)
	connection_points.erase($ConnectPoints/Top)


func _on_bot_area_exited(area: Area2D) -> void:
	connections.erase(area)
	connection_points.erase($ConnectPoints/Bot)


func _on_left_area_exited(area: Area2D) -> void:
	connections.erase(area)
	connection_points.erase($ConnectPoints/Left)


func _on_right_area_exited(area: Area2D) -> void:
	connections.erase(area)
	connection_points.erase($ConnectPoints/Right)


func _on_detection_area_entered(area: Area2D) -> void:
	print("Area entered")
	if area.is_in_group("BuildZone"):
		print("On Planet")
		on_planet = true


func _on_detection_area_exited(area: Area2D) -> void:
	if area.is_in_group("BuildZone"):
		on_planet = false
