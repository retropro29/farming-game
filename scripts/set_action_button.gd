extends TextureButton

@export var action: Global.ActionSelected
@export var action_icon: Texture2D

var this_action

var style = StyleBoxFlat.new()

func _ready() -> void:
	$Sprite2D.texture = action_icon
	style.bg_color = Color(0, 0, 0, 0)
	$Panel.add_theme_stylebox_override("panel", style)


func _on_pressed() -> void:
	print("clicked action")
	#TODO: update with signal for optimization
	if Global.current_action != action:
		Global.setF
	else:
		Global.current_action = Global.ActionSelected.NONE
	
	if Global.current_action == action:
		print("test")
		style.set_border_width_all(3)
		style.border_color = Color.RED
	else:
		style.set_border_width_all(0)
