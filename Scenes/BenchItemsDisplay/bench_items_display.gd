class_name BenchItemsDisplay
extends Node2D

const BENCH_ITEM = preload("uid://bj3gq085xtne1")

var slots: Array[Marker2D]


func _ready() -> void:
	for marker: Marker2D in get_children():
		slots.append(marker)
	
	var items := [
		preload("uid://bsgxpsga25kty"),
		preload("uid://b2lsqe4le33q3"),
		preload("uid://bua7h8xru2i4s")
	]
	for _i: int in slots.size():
		add_item(items.pick_random())


func add_item(item: Item) -> void:
	var slot := _get_first_available_slot()
	
	if not slot:
		print("Sem espaco pro item")
	
	var bench_item := BENCH_ITEM.instantiate()
	slot.add_child(bench_item)
	bench_item.item = item


func _get_first_available_slot() -> Marker2D:
	for slot: Marker2D in slots:
		if slot.get_child_count() == 0:
			return slot
	
	return null
