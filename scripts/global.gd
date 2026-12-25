extends Node

signal farm_action_changed(new_action:String)

signal money_changed(new_amount:int)

signal plant_selected_changed(new_plant: PlantType)

var money

enum PlantType {
	NONE,
	CARROT,
	STRAWBERRY,
	BLUEBERRY,
	PUMPKIN
}

var plant_selected = PlantType.NONE

enum PlantPrice{
	NONE = 0,
	CARROT = 75,
	STRAWBERRY = 200,
	BLUEBERRY = 300,
	PUMPKIN = 750
}

enum PlantSell{
	NONE = 0,
	CARROT = 100,
	STRAWBERRY = 250,
	BLUEBERRY = 400,
	PUMPKIN = 1000
}

enum ActionSelected{
	NONE,
	WATER,
	SELL,
	PLANT
}

var current_action = ActionSelected.NONE

func add_money(amount:int):
	money += amount
	money_changed.emit(money)

func remove_money(amount:int):
	if money < amount:
		return
	
	money -= amount
	money_changed.emit(money)

func set_plant_selected(new_plant: PlantType):
	if new_plant == plant_selected:
		return
	
	plant_selected = new_plant
	plant_selected_changed.emit(plant_selected)

func set_farm_action(new_action):
	if current_action == new_action:
		return
		
	current_action = new_action
	farm_action_changed.emit(current_action)
