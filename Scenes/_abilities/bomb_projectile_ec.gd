class_name BombProjectileEC
extends Projectile

signal exploded

const EXPLOSION_SCENE: PackedScene = preload("res://Scenes/_abilities/bomb_explosion.tscn")

var explosion_damage: int = 0
var explosion_collision_layer: int = 0
var explosion_collision_mask: int = 0

var _has_exploded: bool = false


func _physics_process(delta: float) -> void:
	# CÓPIA do comportamento do Projectile base (sem chamar ._physics_process)
	if not target:
		return

	global_position += direction * speed * delta

	# Quando chegar suficientemente perto do alvo, explode
	if global_position.distance_to(target) <= speed * delta:
		explode()


func explode() -> void:
	if _has_exploded:
		return
	_has_exploded = true

	if EXPLOSION_SCENE:
		var explosion: BombExplosion = EXPLOSION_SCENE.instantiate() as BombExplosion
		get_tree().root.add_child(explosion)

		explosion.global_position = target
		explosion.setup(
			explosion_damage,
			explosion_collision_layer,
			explosion_collision_mask
		)

	exploded.emit()
	queue_free()
