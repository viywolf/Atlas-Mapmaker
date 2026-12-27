extends Node3D

@onready var land: Sprite3D = $Land

var image := Image.create_empty(2000, 2000, true, Image.FORMAT_RGBA8)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	image.fill(Color.BLACK)
	draw_circle(Vector2(500,500), 50)
	update_land_texture()


func update_land_texture() -> void:
	land.texture = null
	print("update land texture")
	land.texture = ImageTexture.create_from_image(image)


func draw_circle(centre_position: Vector2, radius: float) -> void:
	radius = floor(radius) * 10
	print("draw " + str(centre_position))
	for i in range (centre_position.x - radius, centre_position.x + radius):
		var height = int(sqrt(radius*radius - i*i))
		for j in range(centre_position.y - height, centre_position.y + height):
			if i >= 0 and j >= 0 and i <= image.get_size().x and j <= image.get_size().y:
				image.set_pixelv(Vector2(i ,j),Color(0.429, 0.378, 0.302, 1.0))
				
	update_land_texture()

	
