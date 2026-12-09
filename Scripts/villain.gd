extends CharacterBody2D

# CONSTANTS
const CUTSCENE_4_PATH: String = "res://Scenes/cutscene_4.tscn"

# VARIABLES
@onready var animated_sprite = $AnimatedSprite2D
var player_in_interact_zone: bool = false

func _ready() -> void:
	animated_sprite.play("idle")

# Prompt for Interact Visibility
func _on_interaction_zone_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_interact_zone = true
		HUD.show_interact_prompt()
func _on_interaction_zone_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_interact_zone = false
		HUD.hide_interact_prompt()

# Change Scene
func _unhandled_input(event: InputEvent) -> void:
	if player_in_interact_zone and event.is_action_pressed("interact"):
		HUD.hide_interact_prompt()
		ScreenTransition.change_scene(CUTSCENE_4_PATH)
