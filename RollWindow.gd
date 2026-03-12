extends Control
class_name RollWindow

signal roll_requested(stat_type: PlayerBear.StatType)

@onready var result_label: Label = $VBoxContainer/ResultLabel
@onready var criminal_btn: Button = $VBoxContainer/CriminalButton
@onready var bear_btn: Button = $VBoxContainer/BearButton

func _ready() -> void:
	result_label.text = "Ready."
	criminal_btn.pressed.connect(_on_criminal_pressed)
	bear_btn.pressed.connect(_on_bear_pressed)

func _on_criminal_pressed() -> void:
	roll_requested.emit(PlayerBear.StatType.CRIMINAL)

func _on_bear_pressed() -> void:
	roll_requested.emit(PlayerBear.StatType.BEAR)

func show_no_player() -> void:
	result_label.text = "No active player."

func show_ready(player: PlayerBear) -> void:
	result_label.text = "%s's turn." % player.name

func show_roll_result(stat_name: String, success: bool) -> void:
	result_label.text = "%s -> %s" % [
		stat_name,
		"SUCCESS" if success else "FAIL"
	]
