extends Control

@export var category_name: String
@export var category_id: int

@onready var symbol_button_scene: PackedScene = preload("res://ui/symbol_button.tscn")
@onready var catergory_label: Label = $VBoxContainer/HBoxContainer/CatergoryLabel
@onready var h_box_container: HBoxContainer = $VBoxContainer/ScrollContainer/HBoxContainer


func _ready() -> void:
	catergory_label.text = category_name


func add_new_button(new_image: Texture2D) -> void:
	var new_button: CenterContainer = symbol_button_scene.instantiate()
	h_box_container.add_child(new_button)
	new_button.update_icon(new_image)
	
	# new_button.pressed.connect()

func _on_edit_button_pressed() -> void:
	# Open edit menu
	pass # Replace with function body.
