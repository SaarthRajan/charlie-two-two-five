extends CanvasLayer

# Logic for screen transitions
# This is linked to a global autoload
# to help with screen transition

# VARIABLES
@onready var color_rect: ColorRect = $ColorRect
var is_transitioning: bool = false

func _ready() -> void:
	color_rect.modulate.a = 0.0 # hide on ready


func change_scene(scene_path:String, duration = 0.5) -> void:
	
	if is_transitioning:
		return # prevent double calling
	is_transitioning = true
	
	# smoothly fade out to black using tween
	var tween_fade_in: Tween = create_tween()
	tween_fade_in.tween_property(color_rect, "modulate:a", 1.0, duration)
	await tween_fade_in.finished
	
	# change scene
	get_tree().change_scene_to_file(scene_path)
	await get_tree().create_timer(duration).timeout
	
	# smoothly fade in to new scene
	var tween_fade_out: Tween = create_tween()
	tween_fade_out.tween_property(color_rect, "modulate:a", 0.0, duration)
	
	is_transitioning = false
	
