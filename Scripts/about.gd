extends Control

# CONSTANTS
const CHANGE_SCENE_DURATION = 0.2
const MAIN_MENU_PATH: String = "res://Scenes/main_menu.tscn"

# Exit Button Logic
func _on_exit_button_button_up() -> void:
	AudioManager.click.play()
	ScreenTransition.change_scene(MAIN_MENU_PATH, CHANGE_SCENE_DURATION)

func _ready() -> void:
	HUD.hide() # hide the HUD on menu screen
