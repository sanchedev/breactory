class_name Silo extends Node3D

const SELECT_MENU = preload("uid://bt034s7noxmmk")
const SILO_INVENTORY = preload("uid://dhqll5am4qcg")

@export var mini_belt_out: MiniBelt

@export var ingredient: Ingredients.Ingredient
@export var ingredient_setted: bool = false

var inventory: Inventory = Inventory.new()

func _ready() -> void:
	for i in range(12):
		var slot = Slot.new()
		inventory.slots.push_back(slot)

func _process(_delta: float) -> void:
	if not ingredient_setted or ingredient == Ingredients.Ingredient.NONE: return
	if inventory.is_empty(): return
	if mini_belt_out.is_safe_zone_full: return
	
	var collider = mini_belt_out.ray_cast.get_collider()
	if not (collider is MiniBelt): return
	
	if not inventory.take_one_out(ingredient): return
	
	var ingredientObj = Ingredients.ingredients_info[self.ingredient].scene.instantiate()
	mini_belt_out.move_marker.add_child(ingredientObj)
	ingredientObj.position = Vector3(0,0,0 - mini_belt_out.move_marker.position.z)
	ingredientObj.rotation = Vector3.ZERO

func enter_item(ingredientObj: IngredientObj) -> bool:
	if ingredientObj.ingredient != self.ingredient: return false
	if inventory.is_full(): return false
	
	inventory.add_one(ingredient)
	return true

func set_ingredient(new_ingredient: Ingredients.Ingredient):
	if new_ingredient == Ingredients.Ingredient.NONE: return
	ingredient = new_ingredient
	ingredient_setted = true

## MOUSE EVENTS
func click():
	if MainLayer.instance.is_avaible():
		if not ingredient_setted or ingredient == Ingredients.Ingredient.NONE:
			var control = SELECT_MENU.instantiate()
			control.setup("An ingredient to store", Ingredients.Ingredient.values())
			control.ingredient_selected.connect(
				func(selected_ingredient):
					set_ingredient(selected_ingredient)
					var silo_inv = SILO_INVENTORY.instantiate()
					silo_inv.silo = self
					MainLayer.instance.replace(silo_inv)
			)
			MainLayer.instance.enter(control)
		else:
			var control = SILO_INVENTORY.instantiate()
			control.silo = self
			MainLayer.instance.enter(control)
