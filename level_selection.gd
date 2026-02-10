extends Node2D


var currentState = Gamestate.levels.one
var min_range = 1

func _ready() -> void:
	currentState = Gamestate.selection
	match Gamestate.selection:
		Gamestate.levels.one:
			min_range = 0
			$level8/SeekRight.show()
			$level8/SeekLeft.hide()
		Gamestate.levels.two:
			min_range = 8
			$level8/SeekRight.show()
			$level8/SeekLeft.show()
		Gamestate.levels.three:
			min_range = 16
			$level8/SeekRight.show()
			$level8/SeekLeft.show()
		Gamestate.levels.four:
			min_range = 24
			$level8/SeekRight.hide()
			$level8/SeekLeft.show()
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 1:
		$Tutorial5.show()
	
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Fish.text = text
	
	for i in range(1, 9):
		if Gamestate.highest_level >= min_range+i:
			get_node("level"+str(i)+"/Label").text = str(min_range+i)
		else:
			get_node("level"+str(i)+"/Label").text = str(min_range+i)+" Locked"
		if Gamestate.levelstars[i-1+min_range] > 0:
			get_node("level"+str(i)+"/star1").texture = load("res://art/yestar.png")
		else:
			get_node("level"+str(i)+"/star1").texture = load("res://art/unstar.png")
		if Gamestate.levelstars[i-1+min_range] > 1:
			get_node("level"+str(i)+"/star2").texture = load("res://art/yestar.png")
		else:
			get_node("level"+str(i)+"/star2").texture = load("res://art/unstar.png")
		if Gamestate.levelstars[i-1+min_range] > 2:
			get_node("level"+str(i)+"/star3").texture = load("res://art/yestar.png")
		else:
			get_node("level"+str(i)+"/star3").texture = load("res://art/unstar.png")

func _on_upgrades_pressed() -> void:
	Loader.load_upgrades()

func _on_level_1_pressed() -> void:
	Loader.load_level(1+min_range)

func _on_level_2_pressed() -> void:
	Loader.load_level(2+min_range)

func _on_level_3_pressed() -> void:
	Loader.load_level(3+min_range)

func _on_level_4_pressed() -> void:
	Loader.load_level(4+min_range)

func _on_level_5_pressed() -> void:
	Loader.load_level(5+min_range)

func _on_level_6_pressed() -> void:
	Loader.load_level(6+min_range)

func _on_level_7_pressed() -> void:
	Loader.load_level(7+min_range)

func _on_level_8_pressed() -> void:
	Loader.load_level(8+min_range)


func _on_seek_right_pressed() -> void:
	if Gamestate.selection == Gamestate.levels.one:
		Gamestate.selection = Gamestate.levels.two
	elif Gamestate.selection == Gamestate.levels.two:
		Gamestate.selection = Gamestate.levels.three
	elif Gamestate.selection == Gamestate.levels.three:
		Gamestate.selection = Gamestate.levels.four
		$level8/SeekRight.hide()
	$level8/SeekLeft.show()
	_ready()

func _on_seek_left_pressed() -> void:
	if Gamestate.selection == Gamestate.levels.four:
		Gamestate.selection = Gamestate.levels.three
	elif Gamestate.selection == Gamestate.levels.three:
		Gamestate.selection = Gamestate.levels.two
	elif Gamestate.selection == Gamestate.levels.two:
		Gamestate.selection = Gamestate.levels.one
		$level8/SeekLeft.hide()
	$level8/SeekRight.show()
	_ready()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		_on_back_pressed()

func _on_back_pressed() -> void:
	Loader.load_title()

func Tutorial5() -> void:
	Gamestate.tutorial_step = 2
	Loader.load_upgrades()
