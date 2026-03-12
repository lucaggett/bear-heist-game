extends Node3D
class_name GridManager

const GridScale := 0.5
const GridSize := 100
const BushScene := preload("res://square_bush.tscn")

# Occupancy map: Vector2i -> GridBound
var EntityPositions: Dictionary = {}

func _ready() -> void:
	_rebuild_occupancy()
	spawn_bushes(30)
	align_children()

func _process(_delta: float) -> void:
	align_children()

func align_children() -> void:
	for child in get_children():
		if child is GridBound:
			child.position = Vector3(child.GridPos.x, 0, child.GridPos.y) * GridScale

# ----------------------------
# Bounds + Occupancy helpers
# ----------------------------

func _is_in_bounds(pos: Vector2i) -> bool:
	return pos.x >= 0 and pos.y >= 0 and pos.x < GridSize and pos.y < GridSize

func _rebuild_occupancy() -> void:
	EntityPositions.clear()

	for child in get_children():
		if child is GridBound:
			if not _is_in_bounds(child.GridPos):
				push_warning("%s starts out of bounds at %s" % [child.name, str(child.GridPos)])
				continue

			if EntityPositions.has(child.GridPos):
				var other: GridBound = EntityPositions[child.GridPos] as GridBound
				push_warning("Tile %s is occupied by both %s and %s" % [str(child.GridPos), other.name, child.name])

			EntityPositions[child.GridPos] = child

func _get_occupant(pos: Vector2i) -> GridBound:
	return EntityPositions.get(pos, null) as GridBound

func _set_occupancy(entity: GridBound, from_pos: Vector2i, to_pos: Vector2i) -> void:
	if EntityPositions.has(from_pos) and EntityPositions[from_pos] == entity:
		EntityPositions.erase(from_pos)

	EntityPositions[to_pos] = entity

# ----------------------------
# Movement with checks
# ----------------------------

func try_move_entity(entity: GridBound, delta: Vector2i) -> bool:
	if entity == null:
		return false

	var from_pos: Vector2i = entity.GridPos
	var to_pos: Vector2i = from_pos + delta

	if not _is_in_bounds(to_pos):
		return false

	if to_pos != from_pos:
		var occupant: GridBound = _get_occupant(to_pos)
		if occupant != null and occupant != entity:
			return false

	entity.GridPos = to_pos
	_set_occupancy(entity, from_pos, to_pos)
	return true

# ----------------------------
# Queries
# ----------------------------

func get_player_bears() -> Array[PlayerBear]:
	var bears: Array[PlayerBear] = []

	for child in get_children():
		if child is PlayerBear:
			bears.append(child as PlayerBear)

	return bears

# ----------------------------
# Map Setup
# ----------------------------

func spawn_bush(grid_pos: Vector2i) -> Node3D:
	var bush := BushScene.instantiate() as Node3D
	add_child(bush)

	bush.position = Vector3(grid_pos.x, 0, grid_pos.y) * GridScale
	bush.name = "bush_%d_%d" % [grid_pos.x, grid_pos.y]
	_set_occupancy(bush, Vector2(), Vector2i(grid_pos.x, grid_pos.y))

	return bush
	
func spawn_bushes(num: int):
	pass
