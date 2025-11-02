class_name OvenMenu extends Control

@export var oven: Oven

@onready var slot_1: SlotUI = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/HBoxContainer/Slot
@onready var result_slot: SlotUI = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/HBoxContainer/Slot3
@onready var time_bar: TextureProgressBar = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/TimeBar
@onready var label: Label = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/TimeBar/Label

func _ready() -> void:
	var input := Slot.new()
	input.ingredient = oven.recipe.input
	input.count = 0
	slot_1.start(input)
	result_slot.start(oven.result_slot)
	
	label.text = str(60/oven.recipe.processing_time) + " ingredient(s) per minute approx."

func _process(_delta: float):
	time_bar.max_value = oven.recipe.processing_time
	if oven.timer.is_stopped():
		time_bar.value = 0
	else:
		time_bar.value = oven.recipe.processing_time - oven.timer.time_left
