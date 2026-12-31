class_name Symbol extends Sprite3D

var symbol_area_scene: PackedScene = preload("res://scenes/symbols/symbol_area.tscn")

func _ready() -> void:
	# Adds a collision shape which prevents adding symbols when the mouse 
	# is over it (see symbol_placer.gd)
	# Meant to prevent symbol overlap
	"""
	var new_area := Area3D.new()
	var new_coll := CollisionShape3D.new()
	var new_sphere := SphereShape3D.new()
	new_sphere.radius = 1
	new_coll.shape = new_sphere
	new_area.add_child(new_coll)
	self.add_child(new_area)
	"""
	
	var new_symbol_area := symbol_area_scene.instantiate()
	new_symbol_area.symbol_no = str(self)
	self.add_child(new_symbol_area)

## Changes the texture of the symbol as
## well as recentering the texture
func change_texture(new_texture: Texture2D) -> void:
	self.texture = new_texture
	self.offset.x = -new_texture.get_size().x / 2
	self.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	self.centered = false
	self.alpha_cut = SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
	
	
func flip_texture_horizontal() -> void:
	self.flip_h = !self.flip_h
