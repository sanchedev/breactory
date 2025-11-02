class_name Ingredients

enum Ingredient {
	NONE,
	FLOUR,
	WATER,
	BASIC_DOUGH,
	BASIC_BREAD,
}

static var ingredients_info: Dictionary[Ingredient, IngredientInfo] = {
	Ingredient.NONE: IngredientInfo.new(
		"",
		preload("uid://bc7kckysko2qc"),
		preload("uid://0vpnqkp5vipq")
	),
	Ingredient.FLOUR: IngredientInfo.new(
		"Flour",
		preload("uid://do6gbj1py4c0n"),
		preload("uid://0vpnqkp5vipq")
	),
	Ingredient.WATER: IngredientInfo.new(
		"Water",
		preload("uid://cqqcqr3qgp6uw"),
		preload("uid://gf2nfjcrvboo")
	),
	Ingredient.BASIC_DOUGH: IngredientInfo.new(
		"Basic Dough",
		preload("uid://bvm7jkrsyj3l"),
		preload("uid://cuq7xkxqvnuup")
	),
	Ingredient.BASIC_BREAD: IngredientInfo.new(
		"Basic Bread",
		preload("uid://c4fw3dwrebbhm"),
		preload("uid://cm7li4iniihn6")
	),
}
