extends CharacterBody2D

# CONSTANTS

const SPEED_RATIO: float = 0.45
const WALKING_TIMER_RANGE_FROM: float = 1.0
const WALKING_TIMER_RANGE_TO: float = 3.0
const IDLE_TIMER_RANGE_FROM: float = 0.5
const IDLE_TIMER_RANGE_TO: float = 1.5

# VARIABLES

# Exported Variables (so i can change em thru ui)
@export var npc_id: int = 1 # 1 to 5 (different for each instance)
@export var dialogue_resource: DialogueResource # to add dialogue
@export var dialogue_prefix: String = "npc_1" # npc_[1,2,3,4,5]

# Variables for nodes
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var npc_label: Label = $Label

var talk_count: int = 0 # number of times you have talked to this npc
var is_talking: bool = false
var player_in_interact_zone: bool = false
var move_dir: float = 0.0
var state_timer: float = 0.0
var start_pos: Vector2 = Vector2.ZERO


func _physics_process(delta: float) -> void:
	
	# npc doesnt move if talking, or player nearby
	if is_talking or player_in_interact_zone:
		velocity = Vector2.ZERO
		animated_sprite.play("idle%d" % npc_id)
		return
	
	# random npc movements
	state_timer -= delta
	if state_timer < 0.0:
		var is_walking: bool = (move_dir != 0.0)
		if is_walking:
			move_dir = 0.0
			state_timer = randf_range(IDLE_TIMER_RANGE_FROM, IDLE_TIMER_RANGE_TO)
		elif global_position.x > start_pos.x:
			move_dir = -1.0
			state_timer = randf_range(WALKING_TIMER_RANGE_FROM, WALKING_TIMER_RANGE_TO)
		else:
			move_dir = 1.0
			state_timer = randf_range(WALKING_TIMER_RANGE_FROM, WALKING_TIMER_RANGE_TO)
		
		
	# movement logic
	velocity = Vector2(move_dir * (Global.SPEED * SPEED_RATIO), 0.0)
	move_and_slide()
	
	if move_dir != 0.0:
		animated_sprite.play("walk%d" % npc_id)
		animated_sprite.flip_h = move_dir < 0.0 # flip if going left
	else:
		animated_sprite.play("idle%d" % npc_id)

# Dialogue logic
func _get_next_dialogue_title() -> String:
	talk_count += 1
	
	# npc_2 - must talk to everyone else first
	if dialogue_prefix == "npc_2":
		if get_tree().current_scene.talked_to_everyone():
			HUD.set_mission("INVESTIGATE THE TRASH BIN")
			return "npc_2_three"
		elif talk_count == 1:
			return "npc_2_one"
		else:
			return "npc_2_two"
	
	# dialogues based on the npc
	if talk_count == 1:
		return "%s_one" % dialogue_prefix
	elif talk_count == 2:
		return "%s_two" % dialogue_prefix
	else:
		return "%s_three" % dialogue_prefix
	

func _ready() -> void:
	# init
	animated_sprite.play("idle%d" % npc_id)
	npc_label.text = "NPC %d" % npc_id
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	start_pos = global_position

# Prompt for "Interact" Visibility
func _on_interact_zone_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_interact_zone = true
		HUD.show_interact_prompt()
func _on_interact_zone_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_interact_zone = false
		HUD.hide_interact_prompt()

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	is_talking = false
	if player_in_interact_zone:
		HUD.show_interact_prompt()

# Input logic (if player interacts) and dialogue manager stuff
func _unhandled_input(event: InputEvent) -> void:
	if player_in_interact_zone and not is_talking and event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()
		is_talking = true
		HUD.hide_interact_prompt()
		var world_1: Node2D = get_tree().current_scene # npc are only spawned in world 1
		world_1.set("talked_to_npc_%d" % npc_id, true) # talking flags (required for game logic)
		
		var title: String = _get_next_dialogue_title()
		# passing self and world 1 so dialogue manager can access varaibles from them. 
		DialogueManager.show_dialogue_balloon(dialogue_resource, title, [self, world_1])
		pass
