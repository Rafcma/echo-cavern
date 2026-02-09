extends Node

@export var default_fade_time := 0.35
@export var min_db := -40.0
@export var max_db := 0.0

var _tweens: Dictionary = {} # player -> Tween

func play(audio: AudioStream, single := false) -> void:
	if not audio:
		return

	if single:
		stop()

	for player: AudioStreamPlayer in get_children():
		if not player.playing:
			_kill_tween(player)
			player.stream = audio
			player.volume_db = max_db
			player.play()
			return

	# se todos estiverem ocupados, reutiliza o primeiro
	var p := get_child(0) as AudioStreamPlayer
	if p:
		_kill_tween(p)
		p.stream = audio
		p.volume_db = max_db
		p.play()

func stop() -> void:
	for player: AudioStreamPlayer in get_children():
		_kill_tween(player)
		player.stop()

# NOVO: fade out de tudo e stop ao final
func fade_out_all(time := -1.0) -> void:
	if time < 0.0:
		time = default_fade_time

	for player: AudioStreamPlayer in get_children():
		if player.playing:
			_kill_tween(player)
			var t := create_tween()
			_tweens[player] = t
			t.tween_property(player, "volume_db", min_db, time)\
				.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
			t.tween_callback(func():
				player.stop()
				player.volume_db = max_db
				_tweens.erase(player)
			)

# NOVO: crossfade (ideal pra menu->jogo)
func crossfade_to(audio: AudioStream, time := -1.0) -> void:
	if not audio:
		return
	if time < 0.0:
		time = default_fade_time

	# 1) fade out de quem está tocando
	for p: AudioStreamPlayer in get_children():
		if p.playing:
			_kill_tween(p)
			var tout := create_tween()
			_tweens[p] = tout
			tout.tween_property(p, "volume_db", min_db, time)\
				.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
			tout.tween_callback(func():
				p.stop()
				p.volume_db = max_db
				_tweens.erase(p)
			)

	# 2) pega um player livre e sobe o volume
	var free_player: AudioStreamPlayer = null
	for p: AudioStreamPlayer in get_children():
		if not p.playing:
			free_player = p
			break
	if free_player == null:
		free_player = get_child(0) as AudioStreamPlayer

	if free_player:
		_kill_tween(free_player)
		free_player.stream = audio
		free_player.volume_db = min_db
		free_player.play()

		var tin := create_tween()
		_tweens[free_player] = tin
		tin.tween_property(free_player, "volume_db", max_db, time)\
			.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		tin.tween_callback(func():
			_tweens.erase(free_player)
		)

func _kill_tween(player: AudioStreamPlayer) -> void:
	if _tweens.has(player):
		var t: Tween = _tweens[player]
		if is_instance_valid(t):
			t.kill()
		_tweens.erase(player)
