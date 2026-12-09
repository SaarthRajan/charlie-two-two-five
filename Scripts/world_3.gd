extends Node2D

# HUD Visibility
func _ready() -> void:
	HUD.show()
	HUD.hide_all()
	HUD.show_element("move")
	HUD.show_element("wasd")
	HUD.show_element("mission_text")
	HUD.set_mission("CATCH THE SUSPECT")
