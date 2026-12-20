class_name TestMap
extends Node2D

# Genera las personas del mapa de prueba y las reparte entre las salidas.
# No mueve personas ni calcula estadísticas.

const EXIT_GROUP: String = "exits"
const MAP_WIDTH_M: float = 8.0
const MAP_HEIGHT_M: float = 4.5

@export var person_count: int
@export var person_scene: PackedScene

var _exits: Array[Node2D] = []
var _people: Array[Person] = []


func _ready() -> void:
	_exits = _collect_exits()
	if _exits.is_empty():
		push_error("No hay salidas en el grupo 'exits'. No se crean personas.")
	_spawn_people()


func respawn() -> void:
	for person in _people:
		person.queue_free()
	_people.clear()
	_spawn_people()


func _spawn_people() -> void:
	if _exits.is_empty():
		return
	for _index in person_count:
		var spawn_position: Vector2 = _random_valid_position()
		var person: Person = person_scene.instantiate() as Person
		person.position = spawn_position
		person.setup(ExitAssignment.pick_exit(spawn_position, _exits).position)
		add_child(person)
		person.exited.connect(_on_person_exited.bind(person))
		_people.append(person)


func _on_person_exited(person: Person) -> void:
	_people.erase(person)


# Recorre los hijos para respetar el orden de la escena, que decide los empates.
func _collect_exits() -> Array[Node2D]:
	var exits: Array[Node2D] = []
	for child in get_children():
		var exit_node: Node2D = child as Node2D
		if exit_node != null and exit_node.is_in_group(EXIT_GROUP):
			exits.append(exit_node)
	return exits


func _random_valid_position() -> Vector2:
	var map_size: Vector2 = Vector2(MAP_WIDTH_M, MAP_HEIGHT_M) * Person.PX_PER_METER
	var candidate: Vector2 = _random_point(map_size)
	while _is_near_any_exit(candidate):
		candidate = _random_point(map_size)
	return candidate


func _random_point(map_size: Vector2) -> Vector2:
	return Vector2(randf_range(0.0, map_size.x), randf_range(0.0, map_size.y))


func _is_near_any_exit(point: Vector2) -> bool:
	for exit_node in _exits:
		if point.distance_to(exit_node.position) <= Person.ARRIVAL_RADIUS_PX:
			return true
	return false
