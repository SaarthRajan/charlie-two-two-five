extends Node2D

# CONSTANTS

const TRAIN_END_POS: float = 320.0
const TRAIN_ANIM_DURATION: float = 2.0
const CUTSCENE_2_PATH: String = "res://Scenes/cutscene_2.tscn"

# VARIABLES

var talked_to_npc_1: bool = false
var talked_to_npc_2: bool = false
var talked_to_npc_3: bool = false
var talked_to_npc_4: bool = false
var talked_to_npc_5: bool = false
var can_find_key: bool = false
var has_key: bool = false
var train_arrived: bool = false # disable the floor collision if true

@onready var train: Area2D = $Train
# moves from (-320.0, 240.0) to (320.0 x 240.0)

@onready var floor_collision: CollisionShape2D = $Walls/FloorCollision

# Check for NPC2 (need to talk to everyone else)
func talked_to_everyone() -> bool:
	return talked_to_npc_1 and talked_to_npc_3 and talked_to_npc_4 and talked_to_npc_5

# Train Arrival->sound, collision and animation
func arrive_train() -> void:
	if not has_key:
		return
	if train_arrived:
		return
	train_arrived = true # prevent double calling
	
	# Enters the scene smoothly
	AudioManager.play_sfx(AudioManager.TRAIN_SFX)
	var tween: Tween = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_property(train, "position:x", TRAIN_END_POS, TRAIN_ANIM_DURATION)
	await tween.finished
	floor_collision.disabled = true # can enter the train
	

func go_to_cutscene_2() -> void:
	ScreenTransition.change_scene(CUTSCENE_2_PATH)

# HUD Visibility
func _ready() -> void:
	HUD.show()
	HUD.hide_all()
	HUD.show_element("move")
	HUD.show_element("wasd")
	HUD.show_element("mission_text")
	HUD.set_mission("GET STATEMENTS FROM WITNESSES")
