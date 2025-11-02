extends MiniBelt

@export var animation_player: AnimationPlayer
@export var animation_name: String
@export var from: Vector3
@export var to: Vector3

func _ready() -> void:
	animation_player.play(animation_name)
	animation_player.speed_scale = _get_ipm() / (30 * PI)

func _process(delta: float) -> void:
	_move_marker_linearly(
		move_marker,
		delta,
		from,
		to,
		true,
		_try_to_give_the_ingredient,
		accept_request,
	)

func accept_request(cb: MiniBelt) -> void:
	var ingredient = cb.overflow_ingredient
	ingredient.reparent(move_marker)
	ingredient.position = Vector3(0,0,-move_marker.position.z)
	ingredient.rotation = Vector3.ZERO
	super.accept_request(cb)
