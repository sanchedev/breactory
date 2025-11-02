class_name MainLayer extends CanvasLayer

static var instance: MainLayer

@onready var main_control: Control = $MainControl

var avaible: bool = true

func _ready() -> void:
	instance = self

func _process(_delta: float):
	avaible = main_control.get_child_count() == 0

func is_avaible():
	return avaible
func enter(control: Control):
	if not avaible: return
	main_control.add_child(control)
	main_control.visible = true
func exit():
	if avaible: return
	main_control.get_child(0).queue_free()
	main_control.visible = false
func replace(control: Control):
	if avaible: return
	main_control.get_child(0).queue_free()
	main_control.add_child(control)
