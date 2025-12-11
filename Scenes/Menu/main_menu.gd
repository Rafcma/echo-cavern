class_name MainMenu
extends Control

@onready var start_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/StartBtn
@onready var options_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/OptionsBtn
@onready var quit_btn: Button = $MarginContainer/HBoxContainer/VBoxContainer/QuitBtn
@onready var margin_container: MarginContainer = $MarginContainer
@onready var options_main_menu: OptionsMainMenu = $OptionsMainMenu
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var start_level = preload("res://Scenes/Arena/arena.tscn") as PackedScene
@export var menu_music_stream: AudioStream

func _ready() -> void:
	handle_connecting_signals()
	MusicPlayer.play(menu_music_stream)
	animation_player.play("title_animation")

func _on_start_btn_pressed() -> void:
	MusicPlayer.stop()
	get_tree().change_scene_to_packed(start_level)

func _on_options_btn_pressed() -> void:
	margin_container.visible = false
	options_main_menu.visible = true

func _on_quit_btn_pressed() -> void:
	get_tree().quit()

func on_exit_options() -> void:
	margin_container.visible = true
	options_main_menu.visible = false

func handle_connecting_signals() -> void:
	options_main_menu.exit_options_menu.connect(on_exit_options)
