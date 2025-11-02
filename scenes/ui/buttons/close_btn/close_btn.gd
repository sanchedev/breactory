class_name CloseBtn extends TextureButton


signal closed()

func _close():
	MainLayer.instance.exit()
	closed.emit()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("esc"):
		_close()

func _on_pressed() -> void:
	_close()
