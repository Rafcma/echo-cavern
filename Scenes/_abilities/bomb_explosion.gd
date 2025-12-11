class_name BombExplosion
extends Node2D

@export var sound: AudioStream

@onready var hit_box: HitBox = $HitBox
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func setup(damage: int, collision_layer: int, collision_mask: int) -> void:
	# Configura dano e time da explosão
	hit_box.damage = damage
	hit_box.collision_layer = collision_layer
	hit_box.collision_mask = collision_mask


func _ready() -> void:
	if sound:
		SfxPlayer.play(sound)

	animation_player.play("explode")

	animation_player.animation_finished.connect(
		func(_anim_name: StringName) -> void:
			queue_free()
	, CONNECT_ONE_SHOT)
