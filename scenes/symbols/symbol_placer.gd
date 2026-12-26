extends Node3D

@onready var placed_symbols: Node3D = $PlacedSymbols
@onready var mouse_marker: Node3D = $MouseMarker
@onready var area_3d: Area3D = $MouseMarker/Area3D

var brush_size: float = 1
var scatter_num: int = 1

## Currently selected symbol type, array which contains all the variants of that type
## Remember to duplicate the array so the original is not modified
var currently_selected_symbol_type: Array

func _ready() -> void:
	currently_selected_symbol_type = Symbols.symbols["trees"]["oak_trees"].duplicate()
	load_paths_in_array()
		
		
func _physics_process(_delta: float) -> void:
	mouse_marker.global_position = get_3d_position_from_2d_position(get_viewport().get_mouse_position())
	
	if Input.is_action_pressed("left_click"):
		place_symbols(get_viewport().get_mouse_position(), scatter_num, brush_size)
		
		
func load_paths_in_array() -> void:
	for i in range(currently_selected_symbol_type.size()):
		currently_selected_symbol_type[i] = load(currently_selected_symbol_type[i])


## Gets the corresponding mouse position in 3d space,
## if there is no intersection of the mouse, returns the end of the ray
func get_3d_position_from_2d_position(position_2d: Vector2) -> Vector3:
	var origin: Vector3 = get_viewport().get_camera_3d().project_ray_origin(position_2d)
	var direction: Vector3 = get_viewport().get_camera_3d().project_ray_normal(position_2d)
	var end: Vector3 = origin + (direction * get_viewport().get_camera_3d().far)
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	
	var result: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	
	return result.get("position", end)

# TODO for some reason sometimes it is placed at the original spot??
## Creates a temporary area3D node at pos_to_check, and checks
## if it is overlapping something other than the floor,
## if so, then return false
func can_place_symbol(pos_to_check: Vector3) -> bool:
	var can_place: bool
	var temp_area := Area3D.new()
	var area_coll := CollisionShape3D.new()
	area_coll.shape = SphereShape3D.new()
	area_coll.shape.radius = 1
	temp_area.add_child(area_coll)
	
	self.add_child(temp_area)
	
	temp_area.global_position = pos_to_check
	
	await get_tree().physics_frame
	
	if (temp_area.get_overlapping_areas().size() > 1):
		can_place = false
	else:
		can_place = true
		
	temp_area.queue_free()
	return can_place


## Places a symbol from currently_selected_symbol_type at the specified pos_to_place,
## returning early if that spot is taken by another symbol
func place_symbol(pos_to_place: Vector3) -> void:
	if await can_place_symbol(pos_to_place) == false:
		return
	var new_symbol: Symbol = create_symbol(randi_range(0, currently_selected_symbol_type.size() - 1))
	placed_symbols.add_child(new_symbol)
	new_symbol.global_position = pos_to_place


## Calls place_symbol on random positions centered around a centre position
## centre position should be the mouse position
func place_symbols(centre_position: Vector2, num_to_place: int, brush_radius: float) -> void:
	# If the brush radius is 0, place one symbol at the mouse position
	if brush_radius == 0:
		place_symbol(get_3d_position_from_2d_position(get_viewport().get_mouse_position()))
	var places_to_place: Array[Vector3]
	for i in range(num_to_place):
		# Make the circle preview proportional to the brushsize so this works
		var aimed_pos_2d := Vector2(centre_position.x + randf_range(-brush_radius, brush_radius), centre_position.y + randf_range(-brush_radius, brush_radius))
		var new_pos: Vector3 = get_3d_position_from_2d_position(aimed_pos_2d)
		places_to_place.push_back(new_pos)
		
	for i in range(places_to_place.size()):
		place_symbol(places_to_place[i])


func create_symbol(symbol_variant_index: int) -> Symbol:
	var new_symbol := Symbol.new()
	new_symbol.change_texture(currently_selected_symbol_type[symbol_variant_index])
	return new_symbol


func change_active_symbol_set(symbol_category: String, symbol_name: String) -> void:
	currently_selected_symbol_type = Symbols.symbols[symbol_category.to_snake_case()][symbol_name.to_snake_case()].duplicate()
	load_paths_in_array()


func change_brush_size(new_value: float) -> void:
	$MouseMarker/BrushCircle.scale = Vector3.ONE * new_value
	brush_size = new_value


func change_scatter_no(new_value: float) -> void:
	scatter_num = floor(new_value)
