extends Node
class_name BossCombatJuiceController
# PixelForgeFX - Drop-in 2D Hit-Stop & Trauma Camera Shake Controller (Godot 4)

@export var camera: Camera2D
@export var max_offset: Vector2 = Vector2(12.0, 12.0)
@export var decay_rate: float = 2.8

var _trauma: float = 0.0

func trigger_impact(trauma_amount: float = 0.55, hit_stop_sec: float = 0.05) -> void:
	_trauma = clampf(_trauma + trauma_amount, 0.0, 1.0)
	if hit_stop_sec > 0.0:
		Engine.time_scale = 0.05
		await get_tree().create_timer(hit_stop_sec, true, false, true).timeout
		Engine.time_scale = 1.0

func _process(delta: float) -> void:
	if camera == null:
		return
	if _trauma > 0.0:
		_trauma = maxf(_trauma - decay_rate * delta, 0.0)
		var shake := _trauma * _trauma
		camera.offset = Vector2(
			randf_range(-1.0, 1.0) * max_offset.x * shake,
			randf_range(-1.0, 1.0) * max_offset.y * shake
		)
	else:
		camera.offset = Vector2.ZERO
