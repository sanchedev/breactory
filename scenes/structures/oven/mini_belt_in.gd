class_name asdda extends MiniBelt

@export var oven: Oven

func _process(delta: float) -> void:
	_move_marker_linearly(
		move_marker,
		delta,
		Vector3(0,0.25,-0.5),
		Vector3(0,0.25,0),
		true,
		_try_to_cook,
		accept_request,
	)

func _try_to_cook(ingredient: IngredientObj):
	print(ingredient)
	oven.add_to_queue(ingredient)

func accept_request(cb: MiniBelt) -> void:
	var ingredient = cb.overflow_ingredient
	ingredient.reparent(move_marker)
	ingredient.position = Vector3(0,0,-0.5 - move_marker.position.z)
	ingredient.rotation = Vector3.ZERO
	super.accept_request(cb)
