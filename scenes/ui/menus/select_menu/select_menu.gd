class_name SelectMenu extends Control

@onready var ingredients_container: GridContainer = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/Ingredients

@export var ingredients: Array[Ingredients.Ingredient]

signal ingredient_selected(ingredient: Ingredients.Ingredient)

func setup(message: String, some_ingredients: Array):
	$PanelContainer/MarginContainer/VBoxContainer/VBoxContainer2/Message.text = message
	ingredients.append_array(some_ingredients)

func _ready() -> void:
	for ingredient in ingredients:
		if ingredient == Ingredients.Ingredient.NONE: continue
		var node = TextureButton.new()
		node.texture_normal = Ingredients.ingredients_info[ingredient].texture
		node.tooltip_text = Ingredients.ingredients_info[ingredient].name_tr
		node.pressed.connect(
			func ():
				ingredient_selected.emit(ingredient)
		)
		ingredients_container.add_child(node)
