class_name SlotUI extends PanelContainer

var slot: Slot

@onready var ing_texture: TextureRect = $MarginContainer/TextureRect
@onready var count_container: PanelContainer = $MarginContainer/TextureRect/PanelContainer
@onready var count_label: Label = $MarginContainer/TextureRect/PanelContainer/MarginContainer/Label

func start(slot_link: Slot):
	slot = slot_link
	slot.changed.connect(_refresh)
	_refresh()

func _refresh():
	ing_texture.texture = Ingredients.ingredients_info[slot.ingredient].texture
	
	count_label.text = str(slot.count)
	count_container.visible = slot.count > 0 and slot.ingredient != Ingredients.Ingredient.NONE
	
	ing_texture.modulate.a = 1.0 if slot.count > 0 else 0.5
	
	if slot.ingredient != Ingredients.Ingredient.NONE:
		tooltip_text = Ingredients.ingredients_info[slot.ingredient].name_tr
		if slot.count > 0:
			tooltip_text += " x" + str(slot.count)
