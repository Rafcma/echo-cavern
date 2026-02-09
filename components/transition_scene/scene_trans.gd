extends CanvasLayer

@onready var fade: ColorRect = $Fade
var _is_busy := false

func _ready() -> void:
	fade.modulate.a = 0.0

func change_scene_with_fade(scene: PackedScene, duration := 0.35) -> void:
	if _is_busy: return
	_is_busy = true

	# Fade OUT
	var t := create_tween()
	t.tween_property(fade, "modulate:a", 1.0, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await t.finished

	get_tree().change_scene_to_packed(scene)

	# 1 frame pro Tree estabilizar
	await get_tree().process_frame

	# Fade IN
	var t2 := create_tween()
	t2.tween_property(fade, "modulate:a", 0.0, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await t2.finished

	_is_busy = false
