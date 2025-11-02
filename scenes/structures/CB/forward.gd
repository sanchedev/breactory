extends MiniBelt

@export var animation_player: AnimationPlayer
@export var animation_name: String

func _ready() -> void:
	move_marker.position = Vector3(0, 0.25, -0.5)
	animation_player.play(animation_name)
	animation_player.speed_scale = _get_ipm() / (30 * PI)

func _process(delta: float) -> void:
	_move_marker_linearly(
		move_marker,
		delta,
		Vector3(0, 0.25, -0.5),
		Vector3(0, 0.25, 0.5),
		false,
		_try_to_give_the_ingredient,
		accept_request,
	)

func accept_request(cb: MiniBelt) -> void:
	var ingredient = cb.overflow_ingredient
	ingredient.reparent(move_marker)
	ingredient.position = Vector3(0,0,-0.5 - move_marker.position.z)
	ingredient.rotation = Vector3.ZERO
	super.accept_request(cb)
