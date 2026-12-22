extends Camera3D

var zoom_speed: float = 10
var pan_speed: float = 0.2

var forward_direction: Vector3
var up_direction: Vector3
var right_direction: Vector3

var prev_mouse_pos: Vector2 = Vector2.ZERO
var new_mouse_pos: Vector2

func _ready() -> void:
	forward_direction = get_global_transform_interpolated().basis.z
	up_direction = get_global_transform_interpolated().basis.y
	right_direction = get_global_transform_interpolated().basis.x


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("scroll_up"):
		if self.global_position.y - forward_direction.y * zoom_speed * delta > 0:
			self.global_position -= forward_direction * zoom_speed * delta
	if Input.is_action_just_pressed("scroll_down"):
		self.global_position += forward_direction * zoom_speed * delta
		
	new_mouse_pos = get_viewport().get_mouse_position()
		
	if Input.is_action_pressed("left_click"):
		var mouse_pos_diff: Vector2 = prev_mouse_pos - new_mouse_pos
		self.global_position -= mouse_pos_diff.y * up_direction * pan_speed * delta
		self.global_position += mouse_pos_diff.x * right_direction * pan_speed * delta
		
	prev_mouse_pos = new_mouse_pos
