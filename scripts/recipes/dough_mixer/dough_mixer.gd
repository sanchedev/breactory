class_name DoughMixerRecipes extends Node

static var recipes: Dictionary[Ingredients.Ingredient, DoughMixerRecipe] = {
	Ingredients.Ingredient.BASIC_DOUGH: DoughMixerRecipe.new(
		IngInfo.new(Ingredients.Ingredient.FLOUR, 1),
		IngInfo.new(Ingredients.Ingredient.WATER, 1),
		1,
		IngInfo.new(Ingredients.Ingredient.BASIC_DOUGH, 1)
	)
}
