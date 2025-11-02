class_name Slot extends Resource

var max_count: int = Globals.max_item_per_slot

@export var ingredient: Ingredients.Ingredient = Ingredients.Ingredient.NONE : 
	set(value):
		ingredient = value
		emit_changed()
@export var count: int = 0 :
	set(value):
		count = value
		emit_changed()

func is_full() -> bool:
	return count >= max_count

func is_empty() -> bool:
	return count < 1
