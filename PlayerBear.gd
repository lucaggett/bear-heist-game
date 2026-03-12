extends GridBound
class_name PlayerBear

signal bear_betrayal(bear: PlayerBear)

@export var bear_id: int
var CriminalStat = 3
var BearStat = 3
var CurrentRoll
var Streaks = {
	StatType.CRIMINAL: 0,
	StatType.BEAR: 0
}


enum StatType {
	CRIMINAL,
	BEAR
}

func roll_check(type: StatType) -> bool:
	print("Criminal Stat: ", CriminalStat, " | Bear Stat: ", BearStat)
	# True for Success, False for Failure
	CurrentRoll = randi_range(1, 6)
	if get_stat(type) >= CurrentRoll:
		Streaks[type] += 1
		if Streaks[type] >= 3:
			increase_stat(type)
			Streaks[type] = 0
		return true
	else:
		return false

func get_stat(type: StatType):
	match type:
		StatType.CRIMINAL: return self.CriminalStat
		StatType.BEAR: return self.BearStat

func increase_stat(type: StatType):
	if type == StatType.CRIMINAL:
		CriminalStat += 1
		BearStat -= 1
		if CriminalStat > 5:
			bear_betrayal.emit(self)
	else:
		BearStat += 1
		CriminalStat -= 1
		if BearStat > 5:
			bear_betrayal.emit(self)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
