extends Node2D

# CONSTANTS
const HOLD_DURATION: float = 1.0
const CHANGE_SCENE_PATH: String = "res://Scenes/main_menu.tscn"

# to change
const START_ANIMATION_TITLE = "arrested"


# VARIABLES
# to compare with hold duration
var hold_time: float = 0.0
# cutscene is finished flag
var is_finished: bool = false
# variables for nodes
@onready var animation_player: AnimationPlayer = $AnimationPlayer
# to drag and drop the .dialogue file thru ui
@export var dialogue_resource: DialogueResource

func _process(delta: float) -> void:
	
	# Skip button highlight logic
	if Input.is_action_pressed("skip"):
		hold_time += delta
		HUD.backspace.modulate = Global.HOVER_COLOR
		if hold_time > HOLD_DURATION:
			_finish_cutscene()
	else:
		hold_time = 0.0
		HUD.backspace.modulate = Global.NORMAL_COLOR

func play_animation(animation_name: String) -> void:
	animation_player.play(animation_name)

func _ready() -> void:
	
	# HUD visibility
	HUD.show()
	HUD.hide_all()
	HUD.show_element("skip")
	HUD.show_element("backspace")
	
	# connect to dialogue end function. 
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	# Start the dialogue manager - takes resource (dialogues), 
	# title (where to start animation), and extra_game_states 
	# (what states it can modify -> which in this case is self 
	# so it can play animations in the scene)
	DialogueManager.show_dialogue_balloon(dialogue_resource, START_ANIMATION_TITLE, [self])

func _finish_cutscene() -> void:
	if is_finished:
		return # prevent double skipping
	is_finished = true
	
	set_process(false) # stop checking for skip 
	# button pressed once the cutscene ends. 
	ScreenTransition.change_scene(CHANGE_SCENE_PATH)

# takes resource an an arguement - unused for this cutscene 
# but the dialogue manager passes it
func _on_dialogue_ended(_resource: DialogueResource) -> void:
	_finish_cutscene()
