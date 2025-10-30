@icon("res://assets/icons/refresh-gray.png")
class_name FlipSprite
extends Node


@export var sprite: Sprite2D

#funcao pra girar o sprite na direcao que ta indo
func flip_sprite_towards(other_position: Vector2) -> void:
	var new_dir: Vector2 = sprite.global_position.direction_to(other_position)
	
	# se o sign for 0 não precisa girar(pensa numa flecha apontando pro lado)
	if sign(new_dir.x) == 0:
		return
	
	sprite.flip_h = sign(new_dir.x) == 1
