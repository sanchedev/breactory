@tool

class_name CB extends Node3D

enum Direction {
	UP,
	RIGHT,
	DOWN,
	LEFT,
}

#@export_enum("Forward", "Left", "Right") var side = "Forward"
@export var from_direction: Direction = Direction.DOWN : set = _set_from
@export var to_direction: Direction = Direction.DOWN : set = _set_to
@export var Forward: PackedScene
@export var Left: PackedScene
@export var Right: PackedScene

@export var bruh: Node3D

func _ready() -> void:
	update_direction()

func _set_from(value: Direction):
	from_direction = value
	update_direction()
func _set_to(value: Direction):
	to_direction = value
	update_direction()

func update_direction():
	if are_opposite():
		to_direction = from_direction
	
	var y: float
	if to_direction == Direction.DOWN: y = 0
	elif to_direction == Direction.RIGHT: y = PI/2
	elif to_direction == Direction.LEFT: y = -PI/2
	elif to_direction == Direction.UP: y = PI
	rotation = Vector3(0, y, 0)
	
	_clear()
	
	if to_direction == from_direction:
		_create_CBD("Forward")
	elif (from_direction - to_direction + 1) % 4 != 0:
		_create_CBD("Left")
	else:
		_create_CBD("Right")

func are_opposite() -> bool:
	return _cross_check(Direction.UP, Direction.DOWN) or _cross_check(Direction.LEFT, Direction.RIGHT)

func _cross_check(direction1: Direction, direction2: Direction) -> bool:
	return (
		from_direction == direction1 and to_direction == direction2
	) or (
		from_direction == direction2 and to_direction == direction1
	)

func _create_CBD(string: String):
	var node: Node3D
	if string == "Forward":
		node = Forward.instantiate()
	elif string == "Left":
		node = Left.instantiate()
	elif string == "Right":
		node = Right.instantiate()
	node.name = string
	bruh.add_child(node)
func _clear():
	for x in bruh.get_children():
		x.queue_free()
func _check_CBD(string: String) -> bool:
	if bruh.get_child_count() < 1: return false
	return bruh.get_child(0) != null and bruh.get_child(0).name == string
