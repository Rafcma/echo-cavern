class_name ShurikenAbility
extends UnitAbility

@export var base_damage_per_tier: Array[int]

@onready var hit_box: HitBox = $HitBox
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func use() -> void:
	#setup padrao pro hitbox + soma de dano caso tenha item de habilidade
	hit_box.damage = base_damage_per_tier[caster.stats.tier-1]
	hit_box.collision_layer = caster.stats.get_team_collision_layer()
	hit_box.collision_mask = caster.stats.get_team_collision_mask()
	hit_box.damage += caster.stats.ability_power
	
	SfxPlayer.play(sound)
	animation_player.play("spin_around")
	# conecta o final da animação com one shot
	# e emite o sinal que acabou a habilidade em uma função anonima
	animation_player.animation_finished.connect(
		func(_anim_name: String) -> void:
			ability_cast_finished.emit()
	, CONNECT_ONE_SHOT)
