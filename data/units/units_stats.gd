class_name UnitStats
extends Resource

enum Rarity {COMMON, UNCOMMON, RARE, LEGENDARY}
enum Team {PLAYER, ENEMY}

#Define as cores dos cards
const RARITY_COLORS := {
	Rarity.COMMON: Color("0a2f1c"),
	Rarity.UNCOMMON: Color("112e45"),
	Rarity.RARE: Color("55043d"),
	Rarity.LEGENDARY: Color("5a3a01"),
}

#Define sprite sheet a ser usado para cordenadas
const TEAM_SPRITESHEET := {
	Team.PLAYER: preload("res://assets/sprites/rogues-outline.png"),
	Team.ENEMY: preload("res://assets/sprites/monsters.png")
}

#velocidade das unidades no state
const MOVE_ONE_TILE_SPEED := 1.0

@export var name: String

@export_category("Data")
@export var rarity: Rarity
@export var gold_cost := 1
@export_range(1, 3) var tier := 1 : set = _set_tier
@export var traits: Array[Trait]
@export var pool_count := 5


@export_category("Visuals")
@export var skin_coordinates: Vector2i

@export_category("Battle")
@export var team: Team


func get_combined_unit_count() -> int:
	return 3 ** (tier-1)

func get_gold_value() -> int:
	return gold_cost * get_combined_unit_count()

func _set_tier(value: int) -> void:
	tier = value
	emit_changed()

func _to_string() -> String:
	return name
