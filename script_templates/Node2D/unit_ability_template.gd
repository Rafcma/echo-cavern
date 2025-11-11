# meta-name: Custom UnitAbility script
# meta-description: Instanciada quando uma unidade usa habilidade
# meta-default: false
# meta-space-indent: 4
class_name _CLASS_
extends UnitAbility


func use() -> void:
	print("use essa variavel pra acessar o cast do BattleUnit: %s" % caster)
	SfxPlayer.play(sound) # variavel pra efeito sonoro
	ability_cast_finished.emit() # SEMPRE emitir o sinal quando acabar o uso
