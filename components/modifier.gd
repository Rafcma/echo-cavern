class_name Modifier
#Node ia custar mt processamento usar data deixa mais leve
#RefCounted é uma tecnica pra ver as referencias feitas por outras
# classes e checar se precisa estar presente
extends RefCounted

signal changed

enum Type {
	UNIT_MAXHEALTH,
	UNIT_MAXMANA,
	UNIT_ATKSPEED,
	UNIT_AD,
	UNIT_AP,
	UNIT_ARMOR,
	UNIT_MAGICRESIST,
	NO_MODIFIER
}

var type: Type
var values: Array[ModifierValue]

func _init(new_type: Type) -> void:
	#novamente como um construtor
	type = new_type
	values = []

func get_value(source: String) -> ModifierValue:
	for value: ModifierValue in values:
		if value.source == source:
			return value
		
	# se nn tiver modificador volta nulo
	return null

func add_new_value(value: ModifierValue) -> void:
	var modifier_value := get_value(value.source)
	#checa se existe o modificador
	# se nn existe duplica e coloca no array
	if not modifier_value:
		values.append(value.duplicate())
		changed.emit()
	# se existe atualiza
	else:
		modifier_value.flat_value = value.flat_value
		modifier_value.percent_value = value.percent_value
		changed.emit()

func remove_value(source: String) -> void:
	for value: ModifierValue in values:
		if value.source == source:
			values.erase(value)
			changed.emit()

func clear_values() -> void:
	values.clear()
	changed.emit()

#metodo que calcula o resultado do modificador
func get_modified_value(base: float) -> float:
	var flat_result: float = base
	var percent_result: float = 1.0
	
	# 0 sempre faz o overwrite e retorna 0
	for value: ModifierValue in values:
		if value.type == ModifierValue.Type.ZERO:
			return 0
	
	# aplica os modificadores diretos primeiro
	for value: ModifierValue in values:
		if value.type == ModifierValue.Type.FLAT:
			flat_result += value.flat_value
	
	# aplica modificadores com porcentagem
	for value: ModifierValue in values:
		if value.type == ModifierValue.Type.PERCENT_BASED:
			percent_result += value.percent_value
	
	return flat_result * percent_result
	

#region debug
## pra debug
func _to_string() -> String:
	return "> Tipo do modificador: %s" % [Type.keys()[type]]
#endregion
