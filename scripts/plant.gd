extends Area2D

var plant_growing
var is_watered
var plot_empty = true

var plant
var grow_time
var plant_frames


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
	match Global.current_action:
		Global.ActionSelected.NONE:
			print("no action selected")
		Global.ActionSelected.WATER:
			_water()
		Global.ActionSelected.PLANT:
			_plant()
		Global.ActionSelected.SELL:
			_sell()

func _water():
	is_watered = true

func _plant():
	if plot_empty:
		match plant:
			Global.PlantType.CARROT:
				_plant_setup("carrot", 1, Global.PlantPrice.CARROT)
			Global.PlantType.STRAWBERRY:
				_plant_setup("strawberry", 1, Global.PlantPrice.STRAWBERRY)
			Global.PlantType.BLUEBERRY:
				_plant_setup("blueberry", 1, Global.PlantPrice.BLUEBERRY)
			Global.PlantType.PUMPKIN:
				_plant_setup("pumpkin", 1, Global.PlantPrice.PUMPKIN)

func _sell():
	if plot_empty:
		return
	
	var money_debuff = 1
	
	if not plant_growing:
		
		match plant:
			Global.PlantType.CARROT:
				Global.add_money(int(Global.PlantSell.CARROT * money_debuff))
			Global.PlantType.STRAWBERRY:
				Global.add_money(int(Global.PlantSell.STRAWBERRY * money_debuff))
			Global.PlantType.BLUEBERRY: 
				Global.add_money(int(Global.PlantSell.BLUEBERRY * money_debuff))
			Global.PlantType.PUMPKIN: 
				Global.add_money(int(Global.PlantSell.PUMPKIN * money_debuff))
			_:
				print("Invalid plant")
		$Plant.hide()
		$PlantTimer.stop()
		plot_empty = true
	else:
		print("You harvested to early for anything")

func _plant_setup(animation_name: String, time: float, cost: int):
	if Global.money >= cost:
		plant_growing = true
		plot_empty = false
		grow_time = time
		$Plant.show()
		$PlantTimer.start(grow_time)
		$Plant.animation = animation_name
		$Plant.frame = 0
		Global.remove_money(cost)
	else:
		print("You do not have enough money")

func _on_plant_timer_timeout() -> void:
	print("timeout")
	if $Plant.frame <= 1:
		if is_watered:
			$Plant.frame += 1
			is_watered = false
		$PlantTimer.start(grow_time)
	if $Plant.frame == 2:
		plant_growing = false
