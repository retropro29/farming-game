extends TextureButton

@export var plant: Global.PlantType
@export var plant_icon: Texture2D


func _ready() -> void:
	$Sprite2D.texture = plant_icon



func _on_pressed() -> void:
	#TODO: update with signal for optimization
	Global.set_farm_action(Global.ActionSelected.PLANT)
	Global.set_plant_selected(plant)
	print("clicked")
