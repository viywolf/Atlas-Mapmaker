class_name Symbol extends Sprite3D

var symbol_area_scene: PackedScene = preload("res://scenes/symbols/symbol_area.tscn")
var symbol_type: String
var symbol_category: String
var variant_index: int = 0
var no_of_variants: int
var symbol_scale: float

func _ready() -> void:
	# Adds a collision shape which prevents adding symbols when the mouse 
	# is over it (see symbol_placer.gd)
	# Meant to prevent symbol overlap
	
	var new_symbol_area := symbol_area_scene.instantiate()
	new_symbol_area.symbol_no = str(self)
	self.add_child(new_symbol_area)
	
	self.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	self.centered = false
	self.alpha_cut = SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
	
	no_of_variants = Symbols.symbols[symbol_category.to_snake_case()][symbol_type.to_snake_case()].size()

## Changes the texture of the symbol based
## on the symbol type, category, and variant index varoabels
func change_texture() -> void:
	self.texture = load(Symbols.symbols[symbol_category.to_snake_case()][symbol_type.to_snake_case()][variant_index])
	self.offset.x = -self.texture.get_size().x / 2
	
	
func flip_texture_horizontal() -> void:
	self.flip_h = !self.flip_h


func cycle_texture(direction: int) -> void:
	variant_index += direction
	if variant_index < 0:
		variant_index = no_of_variants - 1
	if variant_index >= no_of_variants:
		variant_index = 0
	change_texture()
	

## Increases/decreases size, 1.0 for normal, 2.0 for double, 0.5 for half
func change_scale(new_scale: float) -> void:
	self.scale = Vector3.ONE * new_scale
	symbol_scale = new_scale
