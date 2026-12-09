extends Node

# CONSTANTS

# file paths
const TRAIN_SFX = "res://Sounds/SFX/train.mp3"
const FOOTSTEP_SFX = "res://Sounds/SFX/footstep.ogg"
const CLANG_SFX = "res://Sounds/SFX/clang.ogg"
const DOOR_SFX = "res://Sounds/SFX/door.ogg"


const SOUND_RANGE_UPPER: float = 1.08
const SOUND_RANGE_LOWER: float = 0.95
const BLIP_START_TIME: float = 0.05
const BLIP_TIMER: float = 0.1
const FOOTSTEP_TIMER: float = 0.05

# variables for nodes
@onready var bgm: AudioStreamPlayer = $BGM
@onready var sfx: AudioStreamPlayer = $SFX
@onready var blip: AudioStreamPlayer = $Blip
@onready var click: AudioStreamPlayer = $Click
@onready var footstep: AudioStreamPlayer = $Footstep

# audio flags in settings
var sfx_on: bool = true
var music_on: bool = true

# background music
func _ready() -> void:
	bgm.play()
	pass

# play sfx in cutscenes (excludes footsteps and dialogue sfx)
func play_sfx(audio_path: String, volume: float = 0.0, start_timestamp: float = 0.0) -> void:
	if sfx_on:
		sfx.stream = load(audio_path)
		sfx.volume_db = volume
		sfx.play(start_timestamp)

# player footsteps
func play_footstep():
	if footstep.playing:
		return
	
	if sfx_on:
		# so footsteps sound natural
		footstep.pitch_scale = randf_range(SOUND_RANGE_LOWER, SOUND_RANGE_UPPER)
		footstep.play()
		await get_tree().create_timer(FOOTSTEP_TIMER).timeout

# dialogue sfx
func play_blip():
	if blip.playing:
		return
	
	if sfx_on:
		# so the text sounds natural
		blip.pitch_scale = randf_range(SOUND_RANGE_LOWER, SOUND_RANGE_UPPER)
		blip.play(BLIP_START_TIME)
		await get_tree().create_timer(BLIP_TIMER).timeout
		blip.stop()
