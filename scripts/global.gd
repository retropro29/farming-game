extends Node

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
