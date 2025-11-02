class_name MiniBelt extends StaticBody3D

@export var ray_cast: RayCast3D
@export var move_marker: Marker3D

## VARIABLES
var ingredients_per_min: float


var is_safe_zone_full: bool = false
var is_stopped: bool = false

var overflow_ingredient

signal request_accepted(cb: MiniBelt, next: MiniBelt)
signal request_denied(cb: MiniBelt, next: MiniBelt)

var waiting_belts: Array[MiniBelt] = []

## OUT
func request_to_receive(cb: MiniBelt) -> void:
	waiting_belts.push_back(cb)

## IN
func accept_request(cb: MiniBelt) -> void:
	waiting_belts.erase(cb)
	request_accepted.emit(cb, self)
func deny_request(cb: MiniBelt) -> void:
	waiting_belts.erase(cb)
	request_denied.emit(cb, self)
func recieve_resource(ingredient: IngredientObj) -> void:
	push_warning("This CB is not recieving ingredients ", ingredient)
	pass

## SPEED
func _get_ipm() -> float:
	return Globals.ingredients_per_min
func _get_speed_by_ipm() -> float:
	return float(_get_ipm()) / 60.0

## MOVE MARKERS
func _move_marker_linearly(
		marker: Marker3D,
		delta: float,
		from: Vector3,
		to: Vector3,
		disable_middle_stop: bool = false,
		on_finished_the_line: Callable = (func(ingredient: IngredientObj):print(ingredient)),
		on_can_enter: Callable = (func(cb: CB): print(cb)),
	) -> void:
		marker.position += (to-from).normalized() * _get_speed_by_ipm() * delta
		var ingredients = marker.get_children()
		
		var marker_abs_postion = abs(marker.position-from)
		var distance = abs(to-from)
		var axis: int = 1 if distance == to-from else -1
		
		is_stopped = false
		is_safe_zone_full = false
		
		for ingredient in ingredients:
			if not (ingredient is IngredientObj): continue
			var ingredient_abs_pos = func (): return abs(ingredient.position + marker.position - from)
			
			# CHECK IF SOME INGREDIENT FINISHED THE LINE
			if ingredient_abs_pos.call() >= distance:
				on_finished_the_line.call(ingredient)
				ingredient.position = to - marker.position
				is_stopped = true
			elif is_stopped and ingredient_abs_pos.call() >= distance/2:
				ingredient.position = from+distance/2*axis - marker.position
			
			if not is_safe_zone_full and ingredient_abs_pos.call() <= distance/2:
				is_safe_zone_full = true
			if marker_abs_postion >= distance:
				ingredient.position += distance*axis
		
		if disable_middle_stop:
			is_safe_zone_full = is_safe_zone_full or is_stopped
		
		if marker_abs_postion >= distance:
			marker.position = from
		# CHECK ALL WAITINGS BELTS FOR IF SOME ONE NOT HAS INGREDIENT
		for belt in waiting_belts:
			if belt.overflow_ingredient == null: deny_request(belt)
			elif not (belt.overflow_ingredient is IngredientObj): deny_request(belt)
			elif not is_instance_valid(belt.overflow_ingredient): deny_request(belt)
		# CHECK IF SOME INGREDIENT CAN ENTER
		if waiting_belts.size() > 0 and not is_safe_zone_full:
			on_can_enter.call(waiting_belts.get(0))

enum DIRECTION_OF_ROTATION {
	RIGHT,
	LEFT,
}
func _move_marker_circularly(
		marker: Marker3D,
		delta: float,
		direction: DIRECTION_OF_ROTATION,
		on_finished_the_line: Callable = (func(ingredient: IngredientObj):print(ingredient)),
		on_can_enter: Callable = (func(cb: CB): print(cb)),
	) -> void:
		## VARIABLES
		var dir = (direction*2-1)
		
		var a_90 = PI/2
		var a_45 = PI/4
		
		marker.rotation.y += delta * dir * _get_speed_by_ipm() / 0.5
		
		var ing_markers = marker.get_children()

		is_safe_zone_full = false
		is_stopped = false
		
		for ing_marker in ing_markers:
			if not (ing_marker is Marker3D): continue
			
			if ing_marker.get_child_count() < 1:
				ing_marker.queue_free()
				continue
			
			if abs(ing_marker.rotation.y + marker.rotation.y) >= a_90:
				on_finished_the_line.call(ing_marker.get_child(0))
				ing_marker.rotation.y = dir*a_90 - marker.rotation.y
				is_stopped = true
			elif is_stopped and abs(ing_marker.rotation.y + marker.rotation.y) >= a_45:
				ing_marker.rotation.y = dir*a_45 - marker.rotation.y
			if not is_safe_zone_full and abs(ing_marker.rotation.y + marker.rotation.y) <= PI/3.6:
				is_safe_zone_full = true
			if abs(marker.rotation.y) >= a_90:
				ing_marker.rotation.y += dir*a_90
		
		if abs(marker.rotation.y) >= a_90:
			marker.rotation.y = 0
		
		# Checking requests
		if waiting_belts.size() > 0 and not is_safe_zone_full:
			on_can_enter.call(waiting_belts.get(0))

func _try_to_give_the_ingredient(ingredient: IngredientObj):
	var collider = ray_cast.get_collider()
	if collider != null and collider is MiniBelt and not collider.waiting_belts.has(self):
		overflow_ingredient = ingredient
		(collider as MiniBelt).request_to_receive(self)
		_connect_req_events(collider)

## EVENTS
func _on_request_accepted(cb: MiniBelt, next: MiniBelt) -> void:
	if cb == self:
		overflow_ingredient = null
		_disconnect_req_events(next)
func _on_request_denied(cb: MiniBelt, next: MiniBelt) -> void:
	if cb == self:
		overflow_ingredient = null
		_disconnect_req_events(next)

## UTILS
func _connect_req_events(cb: MiniBelt):
	cb.request_accepted.connect(_on_request_accepted)
	cb.request_denied.connect(_on_request_denied)
func _disconnect_req_events(cb: MiniBelt):
	cb.request_accepted.disconnect(_on_request_accepted)
	cb.request_denied.disconnect(_on_request_denied)
