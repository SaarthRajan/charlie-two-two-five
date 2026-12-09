extends Control

# CONSTANTS

const CHANGE_SCENE_DURATION: float = 0.2
const CUTSCENE_1_PATH: String = "res://Scenes/cutscene_1.tscn"
const ABOUT_SCENE_PATH: String = "res://Scenes/about.tscn"
const CONTROLS_SCENE_PATH: String = "res://Scenes/controls.tscn"
const SETTINGS_SCENE_PATH: String = "res://Scenes/settings.tscn"

# VARIABLES

# Variables for Nodes
@onready var play_button: TextureButton = $VBoxContainer/PlayButton
@onready var about_button: TextureButton = $VBoxContainer/AboutButton
@onready var controls_button: TextureButton = $VBoxContainer/ControlsButton
@onready var exit_button: TextureButton = $VBoxContainer/ExitButton
@onready var settings_button: TextureButton = $VBoxContainer/SettingsButton

# MODULTE ON HOVER
func _on_play_button_mouse_entered() -> void:
	play_button.modulate = Global.HOVER_COLOR
func _on_play_button_mouse_exited() -> void:
	play_button.modulate = Global.NORMAL_COLOR
func _on_about_button_mouse_entered() -> void:
	about_button.modulate = Global.HOVER_COLOR
func _on_about_button_mouse_exited() -> void:
	about_button.modulate = Global.NORMAL_COLOR
func _on_controls_button_mouse_entered() -> void:
	controls_button.modulate = Global.HOVER_COLOR
func _on_controls_button_mouse_exited() -> void:
	controls_button.modulate = Global.NORMAL_COLOR
func _on_settings_button_mouse_entered() -> void:
	settings_button.modulate = Global.HOVER_COLOR
func _on_settings_button_mouse_exited() -> void:
	settings_button.modulate = Global.NORMAL_COLOR
func _on_exit_button_mouse_entered() -> void:
	exit_button.modulate = Global.HOVER_COLOR
func _on_exit_button_mouse_exited() -> void:
	exit_button.modulate = Global.NORMAL_COLOR


# CHANGE SCENES
func _on_play_button_button_up() -> void:
	AudioManager.click.play()
	ScreenTransition.change_scene(CUTSCENE_1_PATH, CHANGE_SCENE_DURATION)
func _on_about_button_button_up() -> void:
	AudioManager.click.play()
	ScreenTransition.change_scene(ABOUT_SCENE_PATH, CHANGE_SCENE_DURATION)
func _on_controls_button_button_up() -> void:
	AudioManager.click.play()
	ScreenTransition.change_scene(CONTROLS_SCENE_PATH, CHANGE_SCENE_DURATION)
func _on_settings_button_up() -> void:
	AudioManager.click.play()
	ScreenTransition.change_scene(SETTINGS_SCENE_PATH, CHANGE_SCENE_DURATION)
func _on_exit_button_button_up() -> void:
	AudioManager.click.play()
	get_tree().quit()

func _ready() -> void:
	HUD.hide() # Hide HUD on menu screen
