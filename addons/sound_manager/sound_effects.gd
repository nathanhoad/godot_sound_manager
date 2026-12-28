extends "./abstract_audio_player_pool.gd"


## If true, playing the same sound on the same bus more than once in a single frame will only
## play it once. The player that is already playing it is returned for the extra calls.
var once_per_frame: bool = false


func play(resource: AudioStream, override_bus: String = "") -> AudioStreamPlayer:
	var frame: int = Engine.get_process_frames()

	if once_per_frame:
		var target_bus: String = override_bus if override_bus != "" else bus
		for busy_player: AudioStreamPlayer in busy_players:
			if busy_player.stream == resource \
			and busy_player.bus == target_bus \
			and busy_player.get_meta(&"sound_manager_started_frame", -1) == frame:
				return busy_player

	var player: AudioStreamPlayer = prepare(resource, override_bus)
	player.set_meta(&"sound_manager_started_frame", frame)
	player.call_deferred("play")
	return player


func stop(resource: AudioStream) -> void:
	for player: AudioStreamPlayer in busy_players:
		if player.stream == resource:
			player.call_deferred("stop")
