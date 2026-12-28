extends "./abstract_audio_player_pool.gd"


func play(resource: AudioStream, fade_in_duration: float, override_bus: String = "") -> AudioStreamPlayer:
	var player: AudioStreamPlayer = get_busy_player_with_resource(resource)

	if is_instance_valid(player):
		# If it's in the middle of fading out then fade it back in from wherever it got to,
		# taking proportionally less time than a full fade in.
		if is_fading_out(player):
			var remaining: float = clampf(absf(player.volume_db) / 80.0, 0.0, 1.0)
			fade_volume(player, player.volume_db, 0.0, fade_in_duration * remaining)

		# Otherwise it's already playing so don't play it again
		return player

	player = prepare(resource, override_bus)
	fade_volume(player, -80.0, 0.0, fade_in_duration)
	player.call_deferred("play")
	return player


func stop(resource: AudioStream, fade_out_duration: float = 0.0) -> void:
	if fade_out_duration <= 0.0:
			fade_out_duration = 0.01

	for player: AudioStreamPlayer in busy_players:
		if player.stream == resource:
			fade_volume(player, player.volume_db, -80, fade_out_duration)


func stop_all(fade_out_duration: float = 0.0) -> void:
	if fade_out_duration <= 0.0:
			fade_out_duration = 0.01

	for player: AudioStreamPlayer in busy_players:
		fade_volume(player, player.volume_db, -80, fade_out_duration)
