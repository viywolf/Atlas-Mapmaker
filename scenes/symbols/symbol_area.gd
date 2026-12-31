class_name SymbolArea extends Area3D

var symbol_no: String
var symbol_file_path: String = "res://assets/symbols/trees/oak1.svg"

var default_size_unit: float = 400

@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

func _ready() -> void:
	var symbol_image: Texture = load(symbol_file_path)
	collision_shape_3d.shape.radius = symbol_image.get_width() / default_size_unit
