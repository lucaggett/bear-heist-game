extends Node3D

signal active_bear_changed(bear: PlayerBear)

@onready var grid_manager: GridManager = $World/GridWorld
@onready var roll_window = $World/UI_Control/RollWindow

var turn_index: int = 0
var active_bear: PlayerBear = null
var bears: Array[PlayerBear] = []

func _ready() -> void:
	bears = grid_manager.get_player_bears()

	if bears.size() > 0:
		active_bear = bears[turn_index]
		active_bear_changed.emit(active_bear)

	roll_window.roll_requested.connect(_on_roll_requested)
	active_bear_changed.connect(_on_active_bear_changed)
	

	_on_active_bear_changed(active_bear)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("End Turn"):
		end_turn()

	var move_delta: Vector2i = _get_move_delta_just_pressed()
	if move_delta != Vector2i.ZERO and active_bear != null:
		if grid_manager.try_move_entity(active_bear, move_delta):
			print("Moved ", active_bear.name, " to ", active_bear.GridPos)
		else:
			print("Move blocked for ", active_bear.name, " to ", active_bear.GridPos + move_delta)

func end_turn() -> void:
	if bears.is_empty():
		active_bear = null
		active_bear_changed.emit(active_bear)
		return

	turn_index += 1
	if turn_index >= bears.size():
		turn_index = 0

	active_bear = bears[turn_index]
	print("Set active bear to ", active_bear, " | TurnIndex = ", turn_index)
	active_bear_changed.emit(active_bear)

func _get_move_delta_just_pressed() -> Vector2i:
	if Input.is_action_just_pressed("ArrowLeft"):
		return Vector2i(-1, 0)
	if Input.is_action_just_pressed("ArrowRight"):
		return Vector2i(1, 0)
	if Input.is_action_just_pressed("ArrowUp"):
		return Vector2i(0, -1)
	if Input.is_action_just_pressed("ArrowDown"):
		return Vector2i(0, 1)

	return Vector2i.ZERO

func _on_active_bear_changed(bear: PlayerBear) -> void:
	if bear == null:
		roll_window.show_no_player()
	else:
		roll_window.show_ready(bear)

func _on_roll_requested(stat_type: PlayerBear.StatType) -> void:
	if active_bear == null:
		roll_window.show_no_player()
		return

	var success: bool = active_bear.roll_check(stat_type)
	var stat_name := "Criminal" if stat_type == PlayerBear.StatType.CRIMINAL else "Bear"
	roll_window.show_roll_result(stat_name, success)
