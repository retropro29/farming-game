extends Node2D

#Just used for starting values, such as starting money
func _ready() -> void:
	Global.money_changed.connect(_on_money_changed)
	Global.money = 200

@onready var money: Label = $UI/Money/Money


func _on_money_changed(_new_amount):
	money.text = str(Global.money)
