extends Control


@onready var canvas_layer: CanvasLayer = $CanvasLayer

func _ready() -> void:
	canvas_layer.hide()
	$CanvasLayer/Panel/VBoxContainer/Gubbar/Button.connect("pressed", add_resource.bind("workers", 50))
	$CanvasLayer/Panel/VBoxContainer/Energy/Button.connect("pressed", add_resource.bind("energy", 50))
	$CanvasLayer/Panel/VBoxContainer/Gubbar3/Button.connect("pressed", add_resource.bind("oxygen", 50))

	
	
func _input(event: InputEvent) -> void:
	if Global.admin and Input.is_action_just_pressed("-"):
		if !canvas_layer.visible:
			print("Sow")
			canvas_layer.show()
		elif canvas_layer.visible:
			canvas_layer.hide()
	
	
func add_resource(mat, amount):
	print("Global." + mat)
	
	if mat == "energy":
		Global.energy += amount
	elif mat == "oxygen":
		Global.oxygen += amount
	#Global.m += amount
