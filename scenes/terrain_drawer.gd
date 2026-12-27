extends Node3D

@onready var land: Sprite3D = $Land

@onready var image := Image.create_empty(2000, 2000, true, Image.FORMAT_RGBA8)

var land_colour := Color(0.429, 0.378, 0.302, 1.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	image.fill(Color(0.93, 0.555, 0.769, 1.0))
	draw_circle(Vector2(0,0), 1)
	update_land_texture()


func update_land_texture() -> void:
	land.texture = null
	land.texture = ImageTexture.create_from_image(image)


func draw_circle(centre_position: Vector2, radius: float) -> void:
	radius = floor(radius)
	centre_position.y *= -1
	print("draw " + str(centre_position))
	# Convert 3d units to pixels length
	centre_position *= 5
	# Offset to centre
	centre_position += Vector2(image.get_size().x, image.get_size().y) / 2
	# Convert to int
	centre_position = Vector2(floor(centre_position.x), floor(centre_position.y))
	
	for i in range(radius):
		for j in range(radius):
			#print("%s %s, %s %s" % [i, centre_position.x, j, centre_position.y])
			var x = i + centre_position.x
			var y = centre_position.y - j
			if x >= 0 and x < image.get_size().x and y >= 0 and y < image.get_size().y:
				image.set_pixel(x, y, land_colour)
	
	update_land_texture()

	
