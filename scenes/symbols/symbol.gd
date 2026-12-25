class_name Symbol extends Sprite3D


## Changes the texture of the symbol as
## well as recentering the texture
func change_texture(new_texture: Texture2D) -> void:
	self.texture = new_texture
	self.offset.x = -new_texture.get_size().x / 2
	self.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	self.centered = false
	self.alpha_cut = SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
