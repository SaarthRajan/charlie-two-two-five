extends Area2D

# VARIABLES

@export var dialogue_resource: DialogueResource
var dialogue_title: String = "trash_bin"
var player_in_interact_zone: bool = false
var is_talking: bool = false

func _ready() -> void:
	pass

# Interact Prompt Visibility
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_interact_zone = true
		HUD.show_interact_prompt()
func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_interact_zone = false
		HUD.hide_interact_prompt()

# Input logic (if player interacts) and dialogue manager stuff
func _unhandled_input(event: InputEvent) -> void:
	if player_in_interact_zone and not is_talking and event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()
		is_talking = true
		HUD.hide_interact_prompt()
		DialogueManager.show_dialogue_balloon(dialogue_resource, dialogue_title, [get_tree().current_scene])
		await DialogueManager.dialogue_ended
		is_talking = false
		if player_in_interact_zone:
			HUD.show_interact_prompt()
		
		# once you kind the key, mission changes
		if get_tree().current_scene.has_key:
			HUD.set_mission("Investigate the Train. ")
