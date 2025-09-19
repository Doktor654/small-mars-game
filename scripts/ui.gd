extends CanvasLayer

var building_scenes :Array = [preload("res://scener/buildings/house.tscn"), 
preload("res://scener/buildings/SolarPanel.tscn"), 
preload("res://scener/buildings/OxygenPlant.tscn"), 
preload("res://scener/buildings/Turret1.tscn"),
preload("res://scener/buildings/Turret2.tscn"),
preload("res://scener/buildings/HomingTurret.tscn")]
@onready var workers: PanelContainer = $Icons/Workers
@onready var energy: PanelContainer = $Icons/Energy
@onready var o_2: PanelContainer = $Icons/O2

func _ready() -> void:
	#pressed
	$Buildings/House.connect("pressed", on_button_pressed.bind(building_scenes[0]))
	$Buildings/SolarPanel.connect("pressed", on_button_pressed.bind(building_scenes[1]))
	$Buildings/OxygenPlant.connect("pressed", on_button_pressed.bind(building_scenes[2]))
	$Buildings/Turret.connect("pressed", on_button_pressed.bind(building_scenes[3]))
	$Buildings/Turret2.connect("pressed", on_button_pressed.bind(building_scenes[4]))
	$Buildings/Homing.connect("pressed", on_button_pressed.bind(building_scenes[5]))
	#hover
	$Buildings/House.connect("mouse_entered", on_button_hover.bind($Buildings/House, building_scenes[0]))
	$Buildings/SolarPanel.connect("mouse_entered", on_button_hover.bind($Buildings/SolarPanel, building_scenes[1]))
	$Buildings/OxygenPlant.connect("mouse_entered", on_button_hover.bind($Buildings/OxygenPlant, building_scenes[2]))
	$Buildings/Turret.connect("mouse_entered", on_button_hover.bind($Buildings/Turret, building_scenes[3]))
	$Buildings/Turret2.connect("mouse_entered", on_button_hover.bind($Buildings/Turret2, building_scenes[4]))
	$Buildings/Homing.connect("mouse_entered", on_button_hover.bind($Buildings/Homing, building_scenes[5]))
	
	#hover off
	$Buildings/House.connect("mouse_exited", on_button_hover_hide)
	$Buildings/SolarPanel.connect("mouse_exited", on_button_hover_hide)
	$Buildings/OxygenPlant.connect("mouse_exited", on_button_hover_hide)
	$Buildings/Turret.connect("mouse_exited", on_button_hover_hide)
	$Buildings/Turret2.connect("mouse_exited", on_button_hover_hide)
	$Buildings/Homing.connect("mouse_exited", on_button_hover_hide)
	
func _process(delta: float) -> void:
	add_icon_conditions()

func on_button_pressed(building):
	if Global.placing and Global.building_placing != null:
		Global.building_placing.Remove()
	Global.placing = true
	var b = building.instantiate()
	get_tree().current_scene.add_child(b)

func on_button_hover(button, building):
	print("hoverd")
	var b = building.instantiate()
	PopUp.item_popup(Rect2i(Vector2i(button.global_position), Vector2i(button.size)), b.Worker_price,b.Energy_price ,b.Oxygen_price)
	
	
	
func on_button_hover_hide():
	PopUp.item_popup_hide()

func add_icon_conditions():
	if Global.workers <= 1000:
		workers.find_child("Amount").text = (str(Global.workers) + "/" + str(Global.MaxWorkers))
	elif Global.workers > 1000 and Global.workers < 1000000:
		workers.find_child("Amount").text = (str(Global.workers/1000) + "K")
	if Global.energy <= 1000:
		energy.find_child("Amount").text = str(Global.energy)
	elif Global.energy > 1000 and Global.energy < 1000000:
		energy.find_child("Amount").text = (str(Global.energy/1000) + "K")
	if Global.oxygen <= 1000:
		o_2.find_child("Amount").text = str(Global.oxygen)
	elif Global.oxygen > 1000 and Global.oxygen < 1000000:
		o_2.find_child("Amount").text = (str(Global.oxygen/1000) + "K")
