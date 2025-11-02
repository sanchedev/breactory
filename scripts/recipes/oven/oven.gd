class_name OvenRecipes

static var recipes: Dictionary[Ingredients.Ingredient, OvenRecipe] = {
	Ingredients.Ingredient.BASIC_BREAD: OvenRecipe.new(
		Ingredients.Ingredient.BASIC_DOUGH,
		2,
		Ingredients.Ingredient.BASIC_BREAD,
	)
}
