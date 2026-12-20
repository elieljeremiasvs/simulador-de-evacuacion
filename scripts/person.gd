class_name Person
extends Node2D

# Persona de la etapa 1: avanza en línea recta hacia su salida asignada.

signal exited

const PX_PER_METER: float = 40.0
const BASE_SPEED_MPS: float = 1.2
const ARRIVAL_RADIUS_M: float = 0.5
const BASE_SPEED_PX: float = BASE_SPEED_MPS * PX_PER_METER
const ARRIVAL_RADIUS_PX: float = ARRIVAL_RADIUS_M * PX_PER_METER

@export var draw_radius_px: float = 3.0
@export var draw_color: Color = Color.WHITE

var _target_position: Vector2


func setup(target_position: Vector2) -> void:
	_target_position = target_position


func _process(delta: float) -> void:
	var to_target: Vector2 = _target_position - position
	# Se comprueba la llegada antes de moverse para no pasarse de la salida.
	if to_target.length() <= ARRIVAL_RADIUS_PX:
		exited.emit()
		queue_free()
		return
	position += to_target.normalized() * BASE_SPEED_PX * delta


func _draw() -> void:
	draw_circle(Vector2.ZERO, draw_radius_px, draw_color)
