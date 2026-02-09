class_name MainMenu
extends Control

@onready var start_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/StartBtn
@onready var options_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/OptionsBtn
@onready var quit_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/QuitBtn
@onready var margin_container: MarginContainer = $MarginContainer
@onready var options_main_menu: OptionsMainMenu = $OptionsMainMenu
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var start_level: PackedScene = preload("res://Scenes/Arena/arena.tscn")
@export var menu_music_stream: AudioStream

@export var transition_time := 0.35
var _starting := false

func _ready() -> void:
	handle_connecting_signals()
	
	# garante estado inicial
	margin_container.visible = true
	options_main_menu.visible = false
	
	# música do menu com fade-in
	MusicPlayer.crossfade_to(menu_music_stream, transition_time)
	
	# animação do título
	if animation_player.has_animation("title_animation"):
		animation_player.play("title_animation")

func _on_start_btn_pressed() -> void:
	if _starting:
		return
	_starting = true
	
	_set_buttons_enabled(false)
	
	# suaviza música do menu
	MusicPlayer.fade_out_all(transition_time)
	
	# troca de cena com fade (tela)
	TransScene.change_scene_with_fade(start_level, transition_time)


func _on_options_btn_pressed() -> void:
	if _starting:
		return
	margin_container.visible = false
	options_main_menu.visible = true


func _on_quit_btn_pressed() -> void:
	if _starting:
		return
	get_tree().quit()


func on_exit_options() -> void:
	if _starting:
		return
	margin_container.visible = true
	options_main_menu.visible = false


func handle_connecting_signals() -> void:
	if options_main_menu and not options_main_menu.exit_options_menu.is_connected(on_exit_options):
		options_main_menu.exit_options_menu.connect(on_exit_options)


func _set_buttons_enabled(enabled: bool) -> void:
	start_btn.disabled = not enabled
	options_btn.disabled = not enabled
	quit_btn.disabled = not enabled
