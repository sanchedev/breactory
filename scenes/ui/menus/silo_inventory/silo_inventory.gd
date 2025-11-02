extends Control

@onready var silo_inv: GridContainer = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/SiloInv
@onready var player_inv: GridContainer = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/PlayerInv
@onready var ingredient_texture: TextureRect = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/IngredientTexture



@export var silo: Silo

func _ready() -> void:
	for slot_idx in range(player_inv.get_child_count()):
		var slot = player_inv.get_child(slot_idx)
		slot.start(PlayerInfo.instance.inventory.slots[slot_idx])
	for slot_idx in range(silo_inv.get_child_count()):
		var slot = silo_inv.get_child(slot_idx)
		slot.start(silo.inventory.slots[slot_idx])
	ingredient_texture.texture = Ingredients.ingredients_info[silo.ingredient].texture

var counter: float = 0
var count: int = 0
var ing_speed: float = 1
var max_ing_speed: float = 25

func _process(delta: float) -> void:
	if inv_pressed or silo_pressed:
		counter += delta*min(float(ing_speed*(count+1)*2), max_ing_speed)
		if counter >= 1:
			counter = 0
			count += 1
			if inv_pressed:
				_give_to_inv()
			else:
				_give_to_silo()

func _give_to_inv():
	if silo.inventory.take_one_out(silo.ingredient):
		PlayerInfo.instance.inventory.add_one(silo.ingredient)
func _give_to_silo():
	if PlayerInfo.instance.inventory.take_one_out(silo.ingredient):
		silo.inventory.add_one(silo.ingredient)

var inv_pressed: bool
func _on_to_inv_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			inv_pressed = true
			_give_to_inv()
		elif event.is_released():
			inv_pressed = false
			counter = 0
			count = 0
var silo_pressed: bool
func _on_to_silo_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			silo_pressed = true
			_give_to_silo()
		elif event.is_released():
			silo_pressed = false
			counter = 0
			count = 0
