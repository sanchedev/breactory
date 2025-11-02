class_name MoneyCounter extends Control

@onready var label: Label = $Panel/Label

func _ready() -> void:
	PlayerInfo.instance.movey_changed.connect(_refresh)
	_refresh(PlayerInfo.instance.money)

func _refresh(count: int) -> void:
	label.text = str(count)
