extends MiniBelt

@export var from: Vector3
@export var to: Vector3
@export var out: MiniBelt

func _process(delta: float) -> void:
	_move_marker_linearly(
		move_marker,
		delta,
		from,
		to,
		true,
		_try_to_give_to_mini_belt_forward,
		accept_request,
	)

func _try_to_give_to_mini_belt_forward(ingredient: IngredientObj):
	if not out.waiting_belts.has(self):
		overflow_ingredient = ingredient
		out.request_to_receive(self)
		_connect_req_events(out)


func accept_request(cb: MiniBelt) -> void:
	var ingredient = cb.overflow_ingredient
	ingredient.reparent(move_marker)
	ingredient.position = Vector3(0,0,-0.5 - move_marker.position.z)
	ingredient.rotation = Vector3.ZERO
	super.accept_request(cb)
