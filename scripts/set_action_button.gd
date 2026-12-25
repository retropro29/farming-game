extends Button

@export var action: Global.ActionSelected
@export var action_icon: Texture2D

var this_action

func _ready() -> void:
	this_action = action
	$Sprite2D.texture = action_icon



func _on_pressed() -> void:
	#TODO: update with signal for optimization
	Global.current_action = this_action
