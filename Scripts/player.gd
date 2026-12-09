extends CharacterBody2D

# VARIABLES
@onready var animated_sprite = $AnimatedSprite2D
var can_move: bool = true

# MOVEMENT LOGIC
func _physics_process(_delta: float) -> void:
	if not can_move:
		velocity = Vector2.ZERO
		animated_sprite.play("idle")
		return
	
	var direction: Vector2 = Vector2.ZERO
	
	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	
	direction = direction.normalized()
	
	if direction != Vector2.ZERO:
		animated_sprite.play("walk")
		AudioManager.play_footstep()
		if direction.x != 0:
			animated_sprite.flip_h = direction.x < 0
	else:
		animated_sprite.play("idle")
	
	velocity = direction * Global.SPEED
	
	move_and_slide()
	

# Cant move in middle of dialogues
func _ready() -> void:
	DialogueManager.dialogue_started.connect(func(_res: DialogueResource): can_move = false)
	DialogueManager.dialogue_ended.connect(func(_res: DialogueResource): can_move = true)
