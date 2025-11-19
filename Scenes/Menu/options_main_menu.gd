class_name OptionsMainMenu
extends Control

signal exit_options_menu

@onready var quit_options_btn: Button = $MarginContainer/VBoxContainer/QuitOptionsBtn

func _ready():
	quit_options_btn.button_down.connect(_on_quit_btn_button_down)

func _on_quit_btn_button_down() -> void:
	exit_options_menu.emit()
