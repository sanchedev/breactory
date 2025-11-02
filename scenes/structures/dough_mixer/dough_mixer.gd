class_name DoughMixer extends Area3D

const SELECT_MENU = preload("uid://bt034s7noxmmk")
const DOUGH_MIXER_MENU = preload("uid://b80te33x8gu53")

@export var mini_belt_out: MiniBelt
@export var timer: Timer
@export var anim_player: AnimationPlayer
@export var anim_name: String

var recipe: DoughMixerRecipe

var in_slot_1: Slot = Slot.new()
var in_slot_2: Slot = Slot.new()
var result_slot: Slot = Slot.new()

func _ready() -> void:
	timer.timeout.connect(_on_timeout)

func set_recipe(new_result: Ingredients.Ingredient) -> void:
	if DoughMixerRecipes.recipes.has(new_result):
		recipe = DoughMixerRecipes.recipes[new_result]
		in_slot_1.ingredient = recipe.input_1.ingredient
		in_slot_2.ingredient = recipe.input_2.ingredient
		result_slot.ingredient = recipe.result.ingredient
		in_slot_1.count = 0
		in_slot_2.count = 0
		result_slot.count = 0
		timer.wait_time = recipe.processing_time


func _process(_delta: float) -> void:
	_process_an_result()
	
	if result_slot.is_empty(): return
	if mini_belt_out.is_safe_zone_full: return
	var collider = mini_belt_out.ray_cast.get_collider()
	if not (collider is MiniBelt): return
	
	var ingredientObj = Ingredients.ingredients_info[result_slot.ingredient].scene.instantiate()
	mini_belt_out.move_marker.add_child(ingredientObj)
	ingredientObj.position = Vector3(0,0,0 - mini_belt_out.move_marker.position.z)
	ingredientObj.rotation = Vector3.ZERO
	result_slot.count -= 1


func enter_ingredient(ingredient: Ingredients.Ingredient) -> bool:
	var slots := [in_slot_1, in_slot_2]
	var slot_idx := slots.find_custom(func(s): return s.ingredient == ingredient)
	if slot_idx < 0: return false
	var slot := slots.get(slot_idx) as Slot
	if slot.is_full(): return false
	slot.count += 1
	return true

func _process_an_result() -> void:
	if recipe == null: return timer.stop()
	if result_slot.is_full(): return timer.stop()
	if in_slot_1.count < recipe.input_1.count: return timer.stop()
	if in_slot_2.count < recipe.input_2.count: return timer.stop()
	
	if timer.is_stopped():
		timer.start(0)
		anim_player.play(anim_name)
func _on_timeout():
	if result_slot.is_full(): return
	result_slot.count += recipe.result.count
	in_slot_1.count -= recipe.input_1.count
	in_slot_2.count -= recipe.input_2.count
	anim_player.play("RESET")

func click():
	if MainLayer.instance.is_avaible():
		if recipe == null:
			var control = SELECT_MENU.instantiate()
			control.setup("An ingredient to mix", DoughMixerRecipes.recipes.keys())
			control.ingredient_selected.connect(
				func(selected_recipe):
					set_recipe(selected_recipe)
					var dough_mixer_menu = DOUGH_MIXER_MENU.instantiate()
					dough_mixer_menu.dough_mixer = self
					MainLayer.instance.replace(dough_mixer_menu)
			)
			MainLayer.instance.enter(control)
		else:
			var dough_mixer_menu = DOUGH_MIXER_MENU.instantiate()
			dough_mixer_menu.dough_mixer = self
			MainLayer.instance.enter(dough_mixer_menu)
			pass
