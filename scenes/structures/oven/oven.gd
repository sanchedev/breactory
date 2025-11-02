class_name Oven extends Area3D

const SELECT_MENU = preload("uid://bt034s7noxmmk")
const OVEN_MENU = preload("uid://oma5uirj1pnb")

@export var mini_belt_out: MiniBelt
@export var timer: Timer

var recipe: OvenRecipe

var queue_of_ingredients: Array[IngredientObj]
var result_slot: Slot = Slot.new()

func _ready() -> void:
	timer.timeout.connect(_on_timeout)

func set_recipe(new_result: Ingredients.Ingredient) -> void:
	if OvenRecipes.recipes.has(new_result):
		recipe = OvenRecipes.recipes[new_result]
		result_slot.ingredient = recipe.result
		result_slot.count = 0
		timer.wait_time = recipe.processing_time

func _process(_delta: float) -> void:
	_process_in()
	_process_out()

func _process_in() -> void:
	for ingredient in queue_of_ingredients:
		if not is_instance_valid(ingredient): queue_of_ingredients.erase(ingredient)
	
	if recipe == null: return timer.stop()
	if queue_of_ingredients.is_empty(): return timer.stop()
	
	if timer.is_stopped():
		timer.start(0)

func _process_out():
	if recipe == null: return
	if result_slot.is_empty(): return
	if queue_of_ingredients.is_empty(): return
	if mini_belt_out.is_safe_zone_full: return
	var collider = mini_belt_out.ray_cast.get_collider()
	if not (collider is MiniBelt): return
	
	var ingredientObj = Ingredients.ingredients_info[recipe.result].scene.instantiate()
	mini_belt_out.move_marker.add_child(ingredientObj)
	ingredientObj.position = Vector3(0,0,0 - mini_belt_out.move_marker.position.z)
	ingredientObj.rotation = Vector3.ZERO
	result_slot.count -= 1

func _on_timeout():
	if result_slot.is_full(): return
	if queue_of_ingredients.is_empty(): return
	result_slot.count += 1
	queue_of_ingredients.get(0).queue_free()
	queue_of_ingredients.erase(queue_of_ingredients.get(0))

func add_to_queue(ingredient: IngredientObj):
	if recipe == null: return
	if queue_of_ingredients.has(ingredient): return
	if ingredient.ingredient != recipe.input: return
	queue_of_ingredients.push_back(ingredient)

func click():
	if MainLayer.instance.is_avaible():
		if recipe == null:
			var control = SELECT_MENU.instantiate()
			control.setup("An ingredient to cook", OvenRecipes.recipes.keys())
			control.ingredient_selected.connect(
				func(selected_recipe):
					set_recipe(selected_recipe)
					var oven_menu = OVEN_MENU.instantiate()
					oven_menu.oven = self
					MainLayer.instance.replace(oven_menu)
			)
			MainLayer.instance.enter(control)
		else:
			var oven_menu = OVEN_MENU.instantiate()
			oven_menu.oven = self
			MainLayer.instance.enter(oven_menu)
			pass
