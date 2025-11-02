extends MiniBelt

@export var animation_player: AnimationPlayer
@export var animation_name: String

func _ready() -> void:
	animation_player.play(animation_name)
	animation_player.speed_scale = _get_ipm() / (30 * PI)

func _process(delta: float) -> void:
	_move_marker_linearly(
		move_marker,
		delta,
		Vector3(0,0.25,0),
		Vector3(0,0.25,0.5),
		true,
		_try_to_give_the_ingredient,
		_on_can_enter,
	)

func _on_can_enter(_cb: MiniBelt) -> void:
	pass
