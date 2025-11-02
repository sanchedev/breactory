class_name IngInfo

var ingredient: Ingredients.Ingredient
var count: int

func _init(ingredient: Ingredients.Ingredient, count: int) -> void:
	self.ingredient = ingredient
	self.count = count
