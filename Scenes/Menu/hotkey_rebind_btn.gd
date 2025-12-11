class_name HotKeyRebindBtn
extends Control

@onready var label: Label = $HBoxContainer/Label
@onready var button: Button = $HBoxContainer/Button

@export var action_name: String = "quick_sell"

var is_listening: bool = false


func _ready() -> void:
	button.toggle_mode = true
	set_process_unhandled_input(false)
	set_process_unhandled_key_input(false)
	set_action_name()
	set_text_for_key()


func set_action_name() -> void:
	match action_name:
		"quick_sell":
			label.text = "Venda Rápida"
		"buy_exp":
			label.text = "Comprar EXP"
		"reroll":
			label.text = "Atualizar Loja"
		"pause":
			label.text = "Pausar"
		"combination_menu":
			label.text = "Menu de Itens"
		_:
			label.text = "SEM_TECLA"


func set_text_for_key() -> void:
	var events := InputMap.action_get_events(action_name)

	if events.size() > 0 and events[0] is InputEventKey:
		var key_event: InputEventKey = events[0]
		button.text = OS.get_keycode_string(key_event.physical_keycode)
	else:
		button.text = "—"


func _on_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		is_listening = true
		button.text = "Escolha"
		set_process_unhandled_key_input(true)

		# desativa outros botões
		for b in get_tree().get_nodes_in_group("hotkey_button"):
			if b != self:
				b.is_listening = false
				b.button.button_pressed = false
				b.set_process_unhandled_key_input(false)
	else:
		is_listening = false
		set_process_unhandled_key_input(false)
		set_text_for_key()


func _unhandled_key_input(event: InputEvent) -> void:
	if not is_listening:
		return

	if event is InputEventKey and event.pressed:
		rebind_action_key(event)
		button.button_pressed = false


func rebind_action_key(event: InputEventKey) -> void:
	# remover KEYBINDS antigos
	for e in InputMap.action_get_events(action_name):
		InputMap.action_erase_event(action_name, e)

	# adicionar nova tecla
	InputMap.action_add_event(action_name, event)

	is_listening = false
	set_process_unhandled_key_input(false)
	set_text_for_key()
