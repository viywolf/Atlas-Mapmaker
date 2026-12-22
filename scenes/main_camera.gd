extends Camera3D

@export var zoom_speed: float = 10
var forward_direction: Vector3

func _ready() -> void:
	forward_direction = get_global_transform_interpolated().basis.z


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("scroll_up"):
		if self.global_position.y - forward_direction.y * zoom_speed * delta > 0:
			self.global_position -= forward_direction * zoom_speed * delta
	if Input.is_action_just_pressed("scroll_down"):
		self.global_position += forward_direction * zoom_speed * delta
		
