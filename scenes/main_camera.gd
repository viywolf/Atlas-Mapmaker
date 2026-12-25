extends Camera3D

signal clicked_in_3d_space(position_3d: Vector3)

var zoom_speed: float = 10
var pan_speed: float = 0.2
var orbit_speed: float = 0.2
## A modifier for how much the zoom distance affects panning speed
var zoom_modifier: float = 0.5
var zoom_modifier_exponent: float = 1.2

var forward_direction: Vector3
var up_direction: Vector3 # Not used
var right_direction: Vector3 # Not used

var prev_mouse_pos: Vector2 = Vector2.ZERO
var new_mouse_pos: Vector2
var mouse_3d_position: Vector3

# For detecting if something is a tap or hold
var hold_time: float = 0
var hold_time_threshold: float = 0.2

# Painting variables
var place_cooldown: float = 0


func _ready() -> void:
	forward_direction = get_global_transform_interpolated().basis.z
	up_direction = get_global_transform_interpolated().basis.y
	right_direction = get_global_transform_interpolated().basis.x


func _process(delta: float) -> void:
	# Update mouse variables
	new_mouse_pos = get_viewport().get_mouse_position()
	var mouse_pos_diff: Vector2 = prev_mouse_pos - new_mouse_pos
	
	mouse_3d_position = get_3d_mouse_position()
	$MouseMarker.global_position = mouse_3d_position
	
	# Placing symbols
	place_cooldown -= delta
	
	if Input.is_action_pressed("left_click"):
		if place_cooldown <= 0:
			self.clicked_in_3d_space.emit(mouse_3d_position)
			place_cooldown = randf_range(0, 0.5)
	
	# Zooming
	if Input.is_action_just_pressed("scroll_up"):
		if self.global_position.y - forward_direction.y * zoom_speed * delta > 0:
			self.global_position.y -= forward_direction.y * zoom_speed * pow(self.global_position.y * zoom_modifier, zoom_modifier_exponent) * delta
	if Input.is_action_just_pressed("scroll_down"):
		self.global_position.y += forward_direction.y * zoom_speed * pow(self.global_position.y * zoom_modifier, zoom_modifier_exponent) * delta
		
	# Potentially the limit here could be extended higher
	self.global_position.y = clampf(self.global_position.y, 0, 100)
	
	# Panning
	if Input.is_action_pressed("middle_click"):
		self.global_position -= mouse_pos_diff.y * Vector3.FORWARD * pan_speed * pow(self.global_position.y * zoom_modifier, zoom_modifier_exponent) * delta 
		self.global_position += mouse_pos_diff.x * Vector3.RIGHT * pan_speed * pow(self.global_position.y * zoom_modifier, zoom_modifier_exponent) * delta
		
		if get_viewport().get_mouse_position().x > Global.screen_size.x:
			get_viewport().warp_mouse(Vector2(10, get_viewport().get_mouse_position().y))
		if get_viewport().get_mouse_position().x < 0:
			get_viewport().warp_mouse(Vector2(Global.screen_size.x, get_viewport().get_mouse_position().y - 10))
		if get_viewport().get_mouse_position().y > Global.screen_size.y:
			get_viewport().warp_mouse(Vector2(get_viewport().get_mouse_position().x, 10))
		if get_viewport().get_mouse_position().y < 0:
			get_viewport().warp_mouse(Vector2(get_viewport().get_mouse_position().x - 10, Global.screen_size.y))
	
	# Orbiting
	if Input.is_action_pressed("right_click"):
		self.rotate_x(mouse_pos_diff.y * orbit_speed * delta)
		self.global_rotation_degrees.x = clampf(self.global_rotation_degrees.x, -90, 0)
	
	prev_mouse_pos = get_viewport().get_mouse_position()
	
	
## Gets the corresponding mouse position in 3d space,
## if there is no intersection of the mouse, returns the end of the ray
func get_3d_mouse_position() -> Vector3:
	var origin: Vector3 = self.project_ray_origin(new_mouse_pos)
	var direction: Vector3 = self.project_ray_normal(new_mouse_pos)
	var end: Vector3 = origin + (direction * self.far)
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	
	var result: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	
	return result.get("position", end)
