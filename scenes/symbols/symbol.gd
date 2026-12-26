class_name Symbol extends Sprite3D


func _ready() -> void:
	# Adds a collision shape which prevents adding symbols when the mouse 
	# is over it (see symbol_placer.gd)
	# Meant to prevent symbol overlap
	self.add_child(StaticBody3D.new())
	var new_coll := CollisionShape3D.new()
	var new_sphere := SphereShape3D.new()
	new_sphere.radius = 1
	new_coll.shape = new_sphere
	self.get_child(0).add_child(new_coll)

## Changes the texture of the symbol as
## well as recentering the texture
func change_texture(new_texture: Texture2D) -> void:
	self.texture = new_texture
	self.offset.x = -new_texture.get_size().x / 2
	self.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	self.centered = false
	self.alpha_cut = SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
