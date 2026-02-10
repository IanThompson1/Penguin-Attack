extends Camera2D

var activePenguin
var startPos = global_position.x
var maxCamera = 1725
var minCamera = 575
var seeking = 0

func _ready() -> void:
	startPos = global_position.x
	maxCamera = 1725
	minCamera = 575
	activePenguin = get_parent().activePenguin

func _process(delta: float) -> void:
	activePenguin = get_parent().activePenguin
	if activePenguin != null and activePenguin.position.x > minCamera and activePenguin.position.x < maxCamera:
		position.x = activePenguin.position.x
		if position.x < minCamera:
			position.x = minCamera
		if position.x > maxCamera:
			position.x = maxCamera
	elif activePenguin == null and seeking == 0:
		position.x = startPos

func seek_right():
	seeking = 1
	position_smoothing_speed = 1
	position.x = maxCamera

func seek_left():
	position_smoothing_speed = 5
	seeking = 0
