extends Control

@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var main_panel: Control = $CenterContainer/PanelContainer
@onready var settings_panel: Control = $SettingsPanel
@onready var settings_inner: Control = $SettingsPanel/PanelContainer

@onready var play_btn: Button = $CenterContainer/PanelContainer/VBoxContainer/PlayButton
@onready var settings_btn: Button = $CenterContainer/PanelContainer/VBoxContainer/SettingsButton
@onready var quit_btn: Button = $CenterContainer/PanelContainer/VBoxContainer/QuitButton

var _waiting_for_rebind_action: StringName = &""
var _capturing_input: bool = false

func _ready() -> void:
	settings_panel.visible = false
	settings_panel.modulate.a = 0.0

	# Button connections
	for btn in [play_btn, settings_btn, quit_btn]:
		btn.mouse_entered.connect(_on_button_mouse_entered.bind(btn))
		btn.mouse_exited.connect(_on_button_mouse_exited.bind(btn))
		btn.pressed.connect(_on_button_pressed.bind(btn))

	#_setup_settings_ui()

	# Play intro surge
	anim_player.play("intro_surge")
	play_btn.grab_focus()

func _start_game() -> void:
	# Vanishing animation (fade + slightly shrink)
	var tween := create_tween().set_parallel(true)
	tween.tween_property(main_panel, "modulate:a", 0.0, 0.3)
	tween.tween_property(main_panel, "scale", Vector2(0.85, 0.85), 0.3).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween.finished.connect(func():
		get_tree().change_scene_to_file("res://scenes/Game.tscn")
	)
func _on_button_mouse_entered(btn: Button) -> void:
	var tween := create_tween().set_parallel(true)
	tween.tween_property(btn, "scale", Vector2(1.05, 1.05), 0.12).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(btn, "modulate", Color(1, 1, 1, 1), 0.12) # brighter

func _on_button_mouse_exited(btn: Button) -> void:
	var tween := create_tween().set_parallel(true)
	tween.tween_property(btn, "scale", Vector2.ONE, 0.12).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(btn, "modulate", Color(0.9, 0.9, 0.9, 1), 0.12)

func _on_button_pressed(btn: Button) -> void:
	var tween := create_tween()
	tween.tween_property(btn, "scale", Vector2(0.95, 0.95), 0.06)
	tween.tween_property(btn, "scale", Vector2.ONE, 0.06)

	match btn.name:
		"PlayButton":
			_start_game()
		"SettingsButton":
			_open_settings()
		"QuitButton":
			get_tree().quit()

func _open_settings() -> void:
	settings_panel.visible = true
	settings_panel.modulate.a = 0.0
	settings_inner.position.y = 30   # a bit lower to rise in

	var tween := create_tween().set_parallel(true)
	tween.tween_property(main_panel, "modulate:a", 0.0, 0.25)
	tween.tween_property(settings_panel, "modulate:a", 1.0, 0.25)
	tween.tween_property(settings_inner, "position:y", 0.0, 0.25)

func _close_settings() -> void:
	var tween := create_tween().set_parallel(true)
	tween.tween_property(main_panel, "modulate:a", 1.0, 0.25)
	tween.tween_property(settings_panel, "modulate:a", 0.0, 0.25)
	tween.tween_property(settings_inner, "position:y", 30.0, 0.25)
	tween.finished.connect(func():
		settings_panel.visible = false
	)
