extends Node2D

# CONSTANTS
const TILE_POSITIONS: Array[Vector2] = [
	Vector2(80, 80),
	Vector2(192, 80),
	Vector2(304, 80),
	Vector2(80, 192),
	Vector2(192, 192),
	Vector2(304, 192),
	Vector2(80, 304),
	Vector2(192, 304),
	Vector2(304, 304),
]

const SHUFFLE: int = 35 # number of times shuffled randomly
const ANIMATION_DURATION = 0.1
const CUTSCENE_3_PATH = "res://Scenes/cutscene_3.tscn"

# VARIABLES

@onready var pieces: Array[Sprite2D] = [
	$"PuzzleBoard/0", $"PuzzleBoard/1", $"PuzzleBoard/2",
	$"PuzzleBoard/3", $"PuzzleBoard/4", $"PuzzleBoard/5",
	$"PuzzleBoard/6", $"PuzzleBoard/7", null
]

var solved_order: Array[Sprite2D] = []
var can_move: bool = true


func _get_neighbor_index(empty_index: int, dir: Vector2i):
	# gets the index of the neighbor in a directions
	var col: int = (empty_index % 3) + dir.x
	# using floor(3) to remove the warning
	var row: int = int(empty_index / floor(3)) + dir.y
	if col < 0 or row < 0 or col > 2 or row > 2:
		return -1 # outside the grid
	return row * 3 + col # this is the index

# shuffles the puzzle at the start
func _shuffle() -> void:
	var directions: Array[Vector2i] = [
		Vector2i.LEFT,
		Vector2i.RIGHT,
		Vector2i.UP,
		Vector2i.DOWN,
	]
	
	for _i in range(SHUFFLE):
		var empty: int = pieces.find(null)
		var valid_neighbors: Array[int] = []
		for dir in directions:
			var neighbor: int = _get_neighbor_index(empty, dir)
			if neighbor != -1:
				valid_neighbors.append(neighbor)
		var random_neighbor: int = valid_neighbors.pick_random()
		
		# swap position with random neighbor
		pieces[empty] = pieces[random_neighbor]
		pieces[random_neighbor] = null

# move tile logic
func _slide(empty_index: int, tile_index: int) -> void:
	can_move = false
	var tile: Sprite2D = pieces[tile_index]
	pieces[empty_index] = tile
	pieces[tile_index] = null
	
	AudioManager.click.play()
	var tween: Tween = create_tween()
	tween.tween_property(tile, "position", TILE_POSITIONS[empty_index], ANIMATION_DURATION)
	await tween.finished
	
	# Win logic
	if pieces == solved_order:
		await get_tree().create_timer(0.6).timeout
		ScreenTransition.change_scene(CUTSCENE_3_PATH)
	else:
		can_move = true

func _ready() -> void:
	
	# HUD Visibility
	HUD.show()
	HUD.hide_all()
	HUD.set_mission("Solve the Puzzle to Defuse the Bomb")
	HUD.show_element("mission_text")
	HUD.show_element("move")
	HUD.show_element("wasd")
	
	# Start
	solved_order = pieces.duplicate()
	_shuffle()
	
	for i in range(9):
		if pieces[i]:
			pieces[i].position = TILE_POSITIONS[i]

# Input Logic
func _unhandled_input(event: InputEvent) -> void:
	if not can_move:
		return
	
	var empty_move_dir: Vector2i = Vector2i.ZERO
	
	if event.is_action_pressed("move_left"):
		empty_move_dir = Vector2i.RIGHT
	elif event.is_action_pressed("move_right"):
		empty_move_dir = Vector2i.LEFT
	elif event.is_action_pressed("move_up"):
		empty_move_dir = Vector2i.DOWN
	elif event.is_action_pressed("move_down"):
		empty_move_dir = Vector2i.UP
	
	if empty_move_dir != Vector2i.ZERO:
		var empty: int = pieces.find(null)
		var neighbor: int = _get_neighbor_index(empty, empty_move_dir)
		if neighbor != -1:
			_slide(empty, neighbor)
