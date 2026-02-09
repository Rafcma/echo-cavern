class_name ItemHandler
extends Node

signal item_removed(item: Item)
signal items_changed

const MAX_ITEMS_HELD := 3

@export var item_db: ItemDB
@export var equipped_items: Array[Item] = []


func _ready() -> void:
	for i in equipped_items.size():
		if equipped_items[i]:
			equipped_items[i].equip_index = i
	
	items_changed.connect(func(): print(equipped_items))


func add_item(new_item: Item) -> bool:
	#pega a receita de combinacao com o item novo qnd adiciona
	var recipe := item_db.get_recipe_for_new_item(equipped_items, new_item)
	
	#se tiver combinacao, retorna o item completo
	if recipe:
		_combine_components(recipe, new_item)
		return true
	
	#se n tiver combinacao, equipa o item sozinho
	return _try_equipping_item(new_item)
	


func _remove_item(idx: int) -> void:
	#pega o item no index e remove
	var item := equipped_items[idx]
	equipped_items[idx] = null
	item_removed.emit(item)


func copy_items_to(other_handler: ItemHandler) -> void:
	#copia os itens de um handler pro outro
	#pra adicionar no meio da luta
	other_handler.equipped_items.clear()
	for item: Item in equipped_items:
		other_handler.add_item(item)


func _combine_components(recipe: ItemRecipe, new_item: Item) -> void:
	var equipped_component := recipe.get_other_source_item(new_item)
	var idx := Item.find_item(equipped_items, equipped_component)
	#remove pra nn duplicar os bonus
	_remove_item(idx)
	equipped_items[idx] = recipe.result
	equipped_items[idx].equip_index = idx
	items_changed.emit()


func _try_equipping_item(item: Item) -> bool:
	#checa se tem slot de item
	if equipped_items.size() >= MAX_ITEMS_HELD:
		print("sem espaco")
		return false
	
	#adiciona no final da lista de itens equipados
	equipped_items.append(item)
	equipped_items[-1].equip_index = equipped_items.size()-1
	items_changed.emit()
	return true
