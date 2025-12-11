class_name BombAbility
extends UnitAbility

@export var base_damage_per_tier: Array[int]


func use() -> void:
	# Nome do grupo de inimigos baseado no time do caster
	var group_name: StringName = UnitStats.TARGET[caster.stats.team]
	var all_enemies: Array = get_tree().get_nodes_in_group(group_name)

	# Filtra inimigos válidos
	var valid_enemies: Array = all_enemies.filter(
		func(obj: Object) -> bool:
			return is_instance_valid(obj)
	)

	if valid_enemies.is_empty():
		# Ninguém pra bombardear, encerra a habilidade
		ability_cast_finished.emit()
		return

	# Escolhe um inimigo aleatório
	var enemy: BattleUnit = valid_enemies.pick_random() as BattleUnit

	# --- Cálculo de dano seguro (sem índice -1) ---

	var base_damage: int = 0

	# Caso o array não tenha sido configurado na inspector
	if base_damage_per_tier.is_empty():
		# fallback: usa o dano de ataque padrão da unit
		base_damage = caster.stats.get_attack_damage()
	else:
		# índice desejado baseado no tier (tier 1 -> index 0)
		var requested_index: int = caster.stats.tier - 1

		# garante que não fique negativo
		if requested_index < 0:
			requested_index = 0

		# maior índice válido do array
		var max_index: int = base_damage_per_tier.size() - 1

		# se o tier for maior que o array, usamos o último valor
		if requested_index > max_index:
			requested_index = max_index

		base_damage = base_damage_per_tier[requested_index]

	var damage: int = base_damage + caster.stats.ability_power

	if sound:
		SfxPlayer.play(sound)

	# Dispara a bomba pela Attack de ranged
	var projectile_node: Node2D = caster.ranged_attack.attack(enemy.global_position)

	# Se for BombProjectileEC (nosso projétil de bomba), configuramos tudo certinho
	if projectile_node is BombProjectileEC:
		var bomb: BombProjectileEC = projectile_node as BombProjectileEC

		bomb.target = enemy.global_position
		bomb.explosion_damage = damage
		bomb.explosion_collision_layer = caster.stats.get_team_collision_layer()
		bomb.explosion_collision_mask = caster.stats.get_team_collision_mask()

		bomb.exploded.connect(
			func() -> void:
				ability_cast_finished.emit(),
				CONNECT_ONE_SHOT
		)

	else:
		# Fallback de segurança: se por algum motivo não for BombProjectileEC
		if projectile_node is Projectile:
			var projectile: Projectile = projectile_node as Projectile
			projectile.target = enemy.global_position
			projectile.hitbox.collision_layer = caster.stats.get_team_collision_layer()
			projectile.hitbox.collision_mask = caster.stats.get_team_collision_mask()
			projectile.hitbox.damage = caster.stats.get_attack_damage()

		ability_cast_finished.emit()
