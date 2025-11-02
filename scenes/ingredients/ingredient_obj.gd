class_name IngredientObj extends CharacterBody3D

@export var ingredient: Ingredients.Ingredient

func click() -> void:
	PlayerInfo.instance.inventory.add_one(ingredient)
	queue_free()
