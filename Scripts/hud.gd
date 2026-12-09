extends CanvasLayer

# VARIABLES

# Variables for Nodes
@onready var mission_text: RichTextLabel = $MissionText
@onready var interact: RichTextLabel = $Interact
@onready var skip: RichTextLabel = $Skip
@onready var move: RichTextLabel = $Move
@onready var space: Sprite2D = $Interact/Space
@onready var backspace: Sprite2D = $Skip/Backspace
@onready var wasd: Sprite2D = $Move/WASD

var active_interact_zone: int = 0

# takes name as string and returns the element
func _get_elemtent(node: String) -> CanvasItem:
	match node:
		"mission_text":
			return mission_text
		"interact":
			return interact
		"skip":
			return skip
		"move":
			return move
		"space":
			return space
		"backspace":
			return backspace
		"wasd":
			return wasd
		_:
			# unknown element
			return null

# Element Visibility
func show_element(node: String) -> void:
	var element: CanvasItem = _get_elemtent(node)
	if element:
		element.show()
func hide_element(node: String) -> void:
	var element: CanvasItem = _get_elemtent(node)
	if element:
		element.hide()
func hide_all() -> void:
	hide_element("mission_text")
	hide_element("interact")
	hide_element("skip")
	hide_element("move")
	hide_element("space")
	hide_element("backspace")
	hide_element("wasd")
func show_interact_prompt() -> void:
	active_interact_zone += 1
	show_element("interact")
	show_element("space")
	pass
func hide_interact_prompt() -> void:
	active_interact_zone = maxi(active_interact_zone - 1, 0)
	if active_interact_zone == 0:
		hide_element("interact")
		hide_element("skip")

# mission text for world 1, 2, and 3
func set_mission(mission: String) -> void:
	mission_text.text = mission
