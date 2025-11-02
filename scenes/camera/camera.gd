class_name GameCamera extends Node3D

@export var angle_in_deg: float = 82
@export var min_zoom: int
@export var max_zoom: int
@export var zoom_steps: int
@export var default_zoom: int
@export var camera_speed: float

@export var MOUSE_SENSITIVITY : float = 0.5 

@onready var camera_3d: Camera3D = $Camera3D


var zoom: float
var zoom_count: float

var _mouse_position: Vector2

var _can_camera_move: bool
var _can_camera_rotate: bool
var _rotation_input : float
var _move_input: Vector2

func _ready():
	zoom_count = float(max_zoom-min_zoom)
	zoom = float(default_zoom) / float(zoom_steps)
	
	var y = zoom_count * zoom + min_zoom
	var z = tan(deg_to_rad(90-angle_in_deg)) * y
	camera_3d.position.y=y
	camera_3d.position.z=z
	camera_3d.rotation.x = -deg_to_rad(angle_in_deg)

func _process(delta: float) -> void:
	if not MainLayer.instance.is_avaible(): return
	_move_camera(delta)
	_rotate_camera(delta)
	_zoom_camera()

func _move_camera(delta: float) -> void:
	position += transform.basis * Vector3(_move_input.x, 0, _move_input.y) * MOUSE_SENSITIVITY * (zoom+.5) * delta
	
	_move_input = Vector2.ZERO
	
	_can_camera_move = Input.is_action_pressed("r_click")
	if _can_camera_move and _can_camera_rotate: _can_camera_rotate = false
	
	var z_dir := Input.get_axis("forward", "backward")
	var x_dir := Input.get_axis("left", "right")
	
	var direction = (transform.basis * Vector3(x_dir, 0, z_dir)).normalized()
	
	position += direction*(zoom+.5)*camera_speed*delta

func _zoom_camera() -> void:
	var old_zoom = zoom
	if Input.is_action_just_pressed("zoom_in"):
		zoom = max(0, zoom-1.0/float(zoom_steps))
	elif Input.is_action_just_pressed("zoom_out"):
		zoom = min(1, zoom+1.0/float(zoom_steps))
	
	if old_zoom != zoom:
		var n = zoom_count * zoom + min_zoom
		var y = n
		var z = tan(deg_to_rad(90-angle_in_deg)) * y
		
		create_tween().tween_property(camera_3d, "position", Vector3(0, y, z), .2).set_ease(Tween.EASE_OUT)

func _rotate_camera(delta: float) -> void:
	rotation.y += _rotation_input*delta
	_rotation_input = 0
	
	_can_camera_rotate = Input.is_action_pressed("move_camera")
	if _can_camera_rotate and _can_camera_move: _can_camera_move = false

func _click_a_clickable() -> void:
	if not Input.is_action_just_pressed("l_click"): return
	var space = get_world_3d().direct_space_state
	var start = camera_3d.project_ray_origin(_mouse_position)
	var end = camera_3d.project_position(_mouse_position, 1000)
	var query = PhysicsRayQueryParameters3D.new()
	query.from = start
	query.to = end
	query.collision_mask = (1 << 7 - 1)
	query.collide_with_areas = true
	
	var result = space.intersect_ray(query)
	if not result.is_empty() and result["collider"].has_method("click"):
		result["collider"].click()

func _input(event: InputEvent) -> void:
	if not MainLayer.instance.is_avaible(): return
	
	if event is InputEventMouseMotion:
		_mouse_position = event.position
		if _can_camera_rotate:
			_rotation_input = -event.relative.x * MOUSE_SENSITIVITY
		if _can_camera_move:
			_move_input = Vector2(-event.relative.x, -event.relative.y)
	_click_a_clickable()
