extends MiniBelt

@export var animation_player: AnimationPlayer
@export var animation_name: String

func _ready() -> void:
	move_marker.rotation = Vector3.ZERO
	animation_player.play(animation_name)
	animation_player.speed_scale = _get_ipm() / (30 * PI)

func _process(delta: float) -> void:
	_move_marker_circularly(
		move_marker,
		delta,
		DIRECTION_OF_ROTATION.LEFT,
		_try_to_give_the_ingredient,
		accept_request,
	)

func accept_request(cb: MiniBelt) -> void:
	var ingredient = cb.overflow_ingredient
	var new_marker = Marker3D.new()
	ingredient.reparent(new_marker)
	new_marker.rotation = Vector3(0,-move_marker.rotation.y,0)
	ingredient.position = Vector3(0, 0, -0.5)
	ingredient.rotation = Vector3(0,-PI/2,0)
	move_marker.add_child(new_marker)
	super.accept_request(cb)
