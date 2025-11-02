class_name Inventory extends Resource

@export var slots: Array[Slot] = []

func is_full() -> bool:
	return slots.all(func(slot: Slot): return slot.is_full())

func is_empty() -> bool:
	return slots.all(func(slot: Slot): return slot.is_empty())

func add_one(ingredient: Ingredients.Ingredient):
	for slot in slots:
		if slot.ingredient == Ingredients.Ingredient.NONE:
			slot.count = 1
			slot.ingredient = ingredient
			break
		
		if slot.is_full() or slot.ingredient != ingredient: continue
		slot.count += 1
		break
func take_one_out(ingredient: Ingredients.Ingredient) -> bool:
	for i in range(slots.size()-1, -1, -1):
		var slot = slots[i]
		if slot.is_empty() or slot.ingredient != ingredient: continue
		slot.count -= 1
		if slot.count < 1:
			slot.ingredient = Ingredients.Ingredient.NONE
			slot.count = 0
		return true
	return false
