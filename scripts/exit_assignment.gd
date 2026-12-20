class_name ExitAssignment
extends RefCounted

# Devuelve la salida más cercana en línea recta.
# En empate gana la primera de la lista, que es la de menor número en la escena.


static func pick_exit(from_position: Vector2, exits: Array[Node2D]) -> Node2D:
	var best_exit: Node2D = null
	var best_distance: float = INF
	for exit_node in exits:
		var distance: float = from_position.distance_to(exit_node.position)
		if distance < best_distance:
			best_distance = distance
			best_exit = exit_node
	return best_exit
