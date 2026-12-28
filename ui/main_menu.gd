extends Control

func open_menu() -> void:
	self.show()
	# Prevent drawing until this menu is closed
	Global.mouse_in_ui += 1
	


func _on_close_main_menu_button_pressed() -> void:
	self.hide()
	Global.mouse_in_ui -= 1
