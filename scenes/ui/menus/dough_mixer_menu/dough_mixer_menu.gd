class_name DoughMixerMenu extends Control

@export var dough_mixer: DoughMixer

@onready var slot_1: SlotUI = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/HBoxContainer/Slot
@onready var slot_2: SlotUI = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/HBoxContainer/Slot2
@onready var result_slot: SlotUI = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/HBoxContainer/Slot3
@onready var time_bar: TextureProgressBar = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/TimeBar
@onready var label: Label = $PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/TimeBar/Label

func _ready() -> void:
	slot_1.start(dough_mixer.in_slot_1)
	slot_2.start(dough_mixer.in_slot_2)
	result_slot.start(dough_mixer.result_slot)
	label.text = str(60/dough_mixer.recipe.processing_time) + " ingredient(s) per minute approx."

func _process(_delta: float):
	time_bar.max_value = dough_mixer.recipe.processing_time
	if dough_mixer.timer.is_stopped():
		time_bar.value = 0
	else:
		time_bar.value = dough_mixer.recipe.processing_time - dough_mixer.timer.time_left
