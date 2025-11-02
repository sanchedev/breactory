class_name DoughMixerRecipe

var input_1: IngInfo
var input_2: IngInfo
var processing_time: float
var result: IngInfo

func _init(input_1: IngInfo, input_2: IngInfo, processing_time: float, result: IngInfo) -> void:
	self.input_1 = input_1
	self.input_2 = input_2
	self.processing_time = processing_time
	self.result = result
