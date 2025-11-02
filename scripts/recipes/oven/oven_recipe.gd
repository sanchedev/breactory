class_name OvenRecipe

var input: Ingredients.Ingredient
var processing_time: float
var result: Ingredients.Ingredient

func _init(input: Ingredients.Ingredient, processing_time: float, result: Ingredients.Ingredient) -> void:
	self.input = input
	self.processing_time = processing_time
	self.result = result
