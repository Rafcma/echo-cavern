class_name Attack
extends Node


@export var parent: Node2D
@export var anchor: Node2D
@export var spawn_point: Node2D
@export var spawner: SceneSpawner


func attack(target: Vector2) -> Node2D:
	var angle := parent.global_position.direction_to(target).angle()
	anchor.rotation = angle
	
