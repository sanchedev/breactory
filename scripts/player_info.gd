class_name PlayerInfo extends Node

static var instance: PlayerInfo

var money: int = 10 :
	set(value):
		money = value
		movey_changed.emit(value)
var inventory: Inventory = Inventory.new()

## SIGNALS
signal movey_changed(count: int)


func _ready() -> void:
	instance = self
	# STORAGE
	for i in range(8):
		var slot = Slot.new()
		inventory.slots.push_back(slot)
