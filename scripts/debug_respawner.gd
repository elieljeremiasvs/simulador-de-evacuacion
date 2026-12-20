extends Node

# Herramienta temporal de pruebas: regenera las personas con la tecla R.
# Se elimina o se desactiva antes de cualquier entrega.

@onready var _test_map: TestMap = get_parent() as TestMap


func _unhandled_input(event: InputEvent) -> void:
	var key_event: InputEventKey = event as InputEventKey
	if key_event != null and key_event.pressed and not key_event.echo and key_event.keycode == KEY_R:
		_test_map.respawn()
