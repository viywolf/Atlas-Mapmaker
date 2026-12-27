extends Node3D

@onready var land: Sprite3D = $Land

@onready var image := Image.create_empty(2000, 2000, true, Image.FORMAT_RGBA8)

var land_colour := Color(0.429, 0.378, 0.302, 1.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	image.fill(Color(0.93, 0.555, 0.769, 1.0))
	draw_circle(Vector2(500,500), 1)
	update_land_texture()


func update_land_texture() -> void:
	land.texture = null
	print("update land texture")
	land.texture = ImageTexture.create_from_image(image)


func draw_circle_outline(centre_x: int, centre_y: int, x: int, y: int) -> void:
	image.set_pixelv(Vector2(centre_x+x ,centre_y+y), land_colour)
	image.set_pixelv(Vector2(centre_x-x ,centre_y+y), land_colour)
	image.set_pixelv(Vector2(centre_x+x ,centre_y-y), land_colour)
	image.set_pixelv(Vector2(centre_x-x ,centre_y-y), land_colour)
	image.set_pixelv(Vector2(centre_x+y ,centre_y+x), land_colour)
	image.set_pixelv(Vector2(centre_x-y ,centre_y+x), land_colour)
	image.set_pixelv(Vector2(centre_x+y ,centre_y-x), land_colour)
	image.set_pixelv(Vector2(centre_x-y ,centre_y-x), land_colour)


func draw_circle(centre_position: Vector2, radius: float) -> void:
	radius = floor(radius)
	print("draw " + str(centre_position))
	
	centre_position += Vector2(image.get_size()) / 2
	centre_position = Vector2(floor(centre_position.x), floor(centre_position.y))
	
	for i in range(radius, 0, -1):
		var x: int = 0
		var y: int = int(radius)
		var d: int = 3 - (2 * y)
		draw_circle_outline(centre_position.x, centre_position.y, x, y)
		
		while (y >= x):
			if d > 0:
				y -= 1
				d = d + (4 * (x - y)) + 10
			else:
				d = d + 6 + (4 * x)
				
			x += 1
			
			if centre_position.x + x <= image.get_size().x and centre_position.x - x > 0 and centre_position.y + y <= image.get_size().y and centre_position.y - y > 0:
				draw_circle_outline(centre_position.x, centre_position.y, x, y)
	
	
	update_land_texture()

	
