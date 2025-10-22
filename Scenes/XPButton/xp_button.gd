class_name XPButton
extends Button

@export var player_stats: PlayerStats
@export var xp_sound: AudioStream

@onready var v_box_container: VBoxContainer = $VBoxContainer

func _ready() -> void:
	player_stats.changed.connect(_on_player_stats_changed)
	_on_player_stats_changed()

func _on_player_stats_changed() -> void:
	var has_enough_gold := player_stats.gold >= 4
	# verificacao pra desabilitar o botao de xp
	disabled = not has_enough_gold or player_stats.is_max_level()
	
	if has_enough_gold and not player_stats.is_max_level():
		v_box_container.modulate.a = 1.0
	else:
		v_box_container.modulate.a = 0.5

func _on_pressed() -> void:
	player_stats.gold -= 4
	player_stats.xp += 4
	SfxPlayer.play(xp_sound)
