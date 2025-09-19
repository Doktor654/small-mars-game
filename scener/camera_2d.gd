extends Camera2D


const MAXZOOM = Vector2(4, 4)
const MINZOOM = Vector2(0.4, 0.4)
var zoom_chang :float = 0.1

func _process(delta: float) -> void:
	move_camera()
	
func _input(event: InputEvent) -> void:
	zoom_camera(event)

	
	
func zoom_camera(event):
	
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				if zoom < MAXZOOM:
					zoom += Vector2(zoom_chang, zoom_chang)
					#var target_zoom = (zoom + Vector2(zoom_chang, zoom_chang))
					#t.tween_property(self, "zoom", target_zoom, 0.01)
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				if zoom > MINZOOM:
					zoom -= Vector2(zoom_chang, zoom_chang)
			
func move_camera():
	if Input.is_action_pressed("w") and !position.y < limit_top:
		position.y -= 1
	if Input.is_action_pressed("s") and !position.y > limit_bottom:
		position.y += 1
	if Input.is_action_pressed("a") and !position.x < limit_left:
		position.x -= 1
	if Input.is_action_pressed("d") and !position.x > limit_right:
		position.x += 1
		
