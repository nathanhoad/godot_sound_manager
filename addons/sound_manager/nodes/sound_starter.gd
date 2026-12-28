@icon("uid://dldr02i8eeord")
## A simple node to help with playing sounds with SoundManager.
class_name SoundStarter extends Node


## Used with [member play_as].
const AS_MUSIC: String = "music"
## Used with [member play_as].
const AS_SOUND: String = "sound"
## Used with [member play_as].
const AS_UI_SOUND: String = "ui"
## Used with [member play_as].
const AS_AMBIENT: String = "ambient"

## Used with [member play_when].
const WHEN_CALLED: String = "called"
## Used with [member play_when].
const WHEN_READY: String = "ready"
## Used with [member play_when].
const WHEN_FREE: String = "free"


## The sound to play. Use an [AudioStreamRandomizer] to randomize the sound.
@export var sound: AudioStream

## Which sound handler should play this sound? One of "music", "sound", "ui", or "ambient".
@export_enum(AS_MUSIC, AS_SOUND, AS_UI_SOUND, AS_AMBIENT) var play_as: String = AS_MUSIC

## When to play the sound.
@export_enum(WHEN_CALLED, WHEN_READY, WHEN_FREE) var play_when: String = WHEN_CALLED


func _ready() -> void:
	if play_when == WHEN_READY:
		play()


func _exit_tree() -> void:
	if play_when == WHEN_FREE and (is_queued_for_deletion() or owner.is_queued_for_deletion()):
		play()


## Play the sound.
func play() -> void:
	if not is_instance_valid(sound): return

	match play_as:
		AS_MUSIC:
			SoundManager.play_music(sound)
		AS_SOUND:
			SoundManager.play_sound(sound)
		AS_UI_SOUND:
			SoundManager.play_ui_sound(sound)
		AS_AMBIENT:
			SoundManager.play_ambient_sound(sound)
