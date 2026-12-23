extends Camera3D

signal clicked_in_3d_space(position_3d: Vector3)

var zoom_speed: float = 10
var pan_speed: float = 0.2
var orbit_speed: float = 0.2

var forward_direction: Vector3
var up_direction: Vector3 # Not used
var right_direction: Vector3 # Not used

var prev_mouse_pos: Vector2 = Vector2.ZERO
var new_mouse_pos: Vector2
var mouse_3d_position: Vector3

var hold_time = 0
var hold_time_threshold = 0.2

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
	
	# Zooming
	if Input.is_action_just_pressed("scroll_up"):
		if self.global_position.y - forward_direction.y * zoom_speed * delta > 0:
			self.global_position -= forward_direction * zoom_speed * delta
	if Input.is_action_just_pressed("scroll_down"):
		self.global_position += forward_direction * zoom_speed * delta
	
	
	# Detect click
	if Input.is_action_just_released("left_click"):
		if hold_time < hold_time_threshold:
			self.clicked_in_3d_space.emit(mouse_3d_position)
	
	# Panning
	if Input.is_action_pressed("left_click"):
		hold_time += delta
		
		self.global_position -= mouse_pos_diff.y * Vector3.FORWARD * pan_speed * delta
		self.global_position += mouse_pos_diff.x * Vector3.RIGHT * pan_speed * delta
		
		if get_viewport().get_mouse_position().x > Global.screen_size.x:
			get_viewport().warp_mouse(Vector2(10, get_viewport().get_mouse_position().y))
		if get_viewport().get_mouse_position().x < 0:
			get_viewport().warp_mouse(Vector2(Global.screen_size.x, get_viewport().get_mouse_position().y - 10))
		if get_viewport().get_mouse_position().y > Global.screen_size.y:
			get_viewport().warp_mouse(Vector2(get_viewport().get_mouse_position().x, 10))
		if get_viewport().get_mouse_position().y < 0:
			get_viewport().warp_mouse(Vector2(get_viewport().get_mouse_position().x - 10, Global.screen_size.y))
	else:
		hold_time = 0
	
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
