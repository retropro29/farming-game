extends Area2D

var plant_growing
var is_watered
var plot_empty

var plant


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	is_watered = false
	$Plant.hide()

#temporary way to detect click dragging
#will optimize later
func _physics_process(_delta: float) -> void:
	if not plant_growing:
		plant = Global.plant_selected
		
	_click_detection()
	
	if is_watered:
		$DirtState.frame = 1
	else:
		$DirtState.frame = 0

#temporary function to keep _physics_process clean while I think of better alternative
func _click_detection():
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if $CollisionShape2D.shape.get_rect().has_point($CollisionShape2D.to_local(get_global_mouse_position())):
			_clicked()


func _clicked():
	pass

func _plant():
	if plot_empty:
		match plant:
			Global.PlantType.CARROT:
				_plant_setup("carrot", $CarrotTimer, Global.CARROT_PRICE)

func _plant_setup(animation_name: String, timer: Timer, cost: int):
	plant_growing = true
	plot_empty = false
	$Plant.show()
	timer.start()
	$Plant.animation = animation_name
	$Plant.frame = 0


func _on_carrot_timeout() -> void:
	pass # Replace with function body.
