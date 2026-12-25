extends TextureButton

@export var plant: Global.PlantType
@export var plant_icon: Texture2D

var this_plant

func _ready() -> void:
	this_plant = plant
	$Sprite2D.texture = plant_icon



func _on_pressed() -> void:
	#TODO: update with signal for optimization
	Global.current_action = Global.ActionSelected.PLANT
	Global.plant_selected = this_plant
	print("clicked")
