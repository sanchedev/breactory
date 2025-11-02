class_name IngredientInfo

var name_tr: String
var texture: CompressedTexture2D
var scene: PackedScene

func _init(
	name_tr: String,
	texture: CompressedTexture2D,
	scene: PackedScene
) -> void:
	self.name_tr = name_tr
	self.texture = texture
	self.scene = scene
