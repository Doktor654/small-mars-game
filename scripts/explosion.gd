extends GPUParticles2D

var damage = 75
@onready var anim_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	anim_player.play("Explode")
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Building"):
		body.hit(75)




func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
