extends Control

# CONSTANTS
const CHANGE_SCENE_DURATION = 0.2
const MAIN_MENU_PATH: String = "res://Scenes/main_menu.tscn"
const OFF_COLOR: Color = Color("#c83822")

# VARIABLES

# Variables for Nodes
@onready var sfx_button = $SFX
@onready var music_button = $Music

# Global Audio Flag control button
# red if diabled, white if enabled
func _process(_delta: float) -> void:
	sfx_button.modulate = Color.WHITE if AudioManager.sfx_on else OFF_COLOR
	music_button.modulate = Color.WHITE if AudioManager.music_on else OFF_COLOR

# Exit button logic
func _on_exit_button_button_up() -> void:
	AudioManager.click.play()
	ScreenTransition.change_scene(MAIN_MENU_PATH, CHANGE_SCENE_DURATION)

func _ready() -> void:
	HUD.hide() # hide HUD in menu screens

# Audio control logic
func _on_sfx_button_up() -> void:
	AudioManager.click.play()
	AudioManager.sfx_on = not (AudioManager.sfx_on)
func _on_music_button_up() -> void:
	AudioManager.click.play()
	AudioManager.music_on = not (AudioManager.music_on)
	AudioManager.bgm.stream_paused = not AudioManager.music_on
