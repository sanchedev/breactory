extends MiniBelt

@export var dough_mixer: DoughMixer

func _process(delta: float) -> void:
	_move_marker_linearly(
		move_marker,
		delta,
		Vector3(0,0.25,-0.5),
		Vector3(0,0.25,0),
		true,
		_try_to_give_to_mini_belt_forward,
		accept_request,
	)

func _try_to_give_to_mini_belt_forward(ingredient: IngredientObj):
	if dough_mixer.enter_ingredient(ingredient.ingredient):
		ingredient.queue_free()


func accept_request(cb: MiniBelt) -> void:
	var ingredient = cb.overflow_ingredient
	ingredient.reparent(move_marker)
	ingredient.position = Vector3(0,0,-0.5 - move_marker.position.z)
	ingredient.rotation = Vector3.ZERO
	super.accept_request(cb)
