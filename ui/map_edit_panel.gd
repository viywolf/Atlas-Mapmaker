extends Panel

signal menu_opened
signal menu_closed

@onready var symbol_select_category_scene: PackedScene = preload("res://ui/symbol_select_category.tscn")
@onready var v_box_container: VBoxContainer = $ScrollContainer/MarginContainer/VBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_category()
	
	
func add_category() -> void:
	var new_category: Control = symbol_select_category_scene.instantiate()
	new_category.category_name = "Trees"
	var category_texture: Texture2D = load("res://icon.svg")
	v_box_container.add_child(new_category)
	new_category.add_new_button(category_texture)
	new_category.add_new_button(category_texture)


func _on_close_button_pressed() -> void:
	var tween := get_tree().create_tween()
	tween.tween_property(self, "position:x", Global.screen_size.x + self.size.x, 0.2)
	menu_closed.emit()
	

func open_self() -> void:
	var tween := get_tree().create_tween()
	tween.tween_property(self, "position:x", Global.screen_size.x - self.size.x, 0.2)
	menu_opened.emit()
