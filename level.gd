extends Node2D

var basicScene = preload("res://basic_penguin.tscn")
var rockScene = preload("res://rock_penguin.tscn")
var babyScene = preload("res://baby_penguin.tscn")
var puffinScene = preload("res://puffin_penguin.tscn")
var nimrodScene = preload("res://nimrod_penguin.tscn")
var emperorScene = preload("res://emperor_penguin.tscn")

var this_level = Gamestate.current_level

var CurrentRampState = RampState.idle
# state machine 
enum RampState{
	idle,
	heightAdjust,
	launched,
	airborn,
	pause, 
	seek,
	reset
}

var speed = 1
var activePenguin = null
var activePenguinType = null
var num_basic
var num_rock
var num_baby
var num_puffin
var num_nimrod
var num_emperor
var num_enemies
var stars

func _ready() -> void:
	Engine.time_scale = 1
	this_level = Gamestate.current_level
	if this_level == 1:
		Gamestate.fish -= Gamestate.golem_value*2
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 0:
		$Tutorial1.show()
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Camera/Fish.text = text
	Gamestate.ouroboros = 0
	CurrentRampState = RampState.idle
	pause_nodes(0)
	$Camera/SeekLeft.hide()
	$Camera/SeekRight.show()
	num_basic = Gamestate.basic_count
	num_rock = Gamestate.rock_count
	num_baby = Gamestate.baby_count
	num_puffin = Gamestate.puffin_count
	num_nimrod = Gamestate.nimrod_count
	num_emperor = Gamestate.emperor_count
	num_enemies = get_tree().get_nodes_in_group("golems").size() + get_tree().get_nodes_in_group("biggolems").size()
	stars = 0
	$Camera/PauseMenu/star1.texture = load("res://art/unstar.png")
	$Camera/PauseMenu/star2.texture = load("res://art/unstar.png")
	$Camera/PauseMenu/star3.texture = load("res://art/unstar.png")
	if num_rock > 0:
		$RockPenguinButton.show()
	else:
		$RockPenguinButton.hide()
	if num_baby > 0:
		$BabyPenguinButton.show()
	else:
		$BabyPenguinButton.hide()
	if num_puffin > 0:
		$PuffinPenguinButton.show()
	else:
		$PuffinPenguinButton.hide()
	if num_nimrod > 0:
		$NimrodPenguinButton.show()
	else:
		$NimrodPenguinButton.hide()
	if num_emperor > 0:
		$EmperorPenguinButton.show()
	else:
		$EmperorPenguinButton.hide()
	reset_ui()
	$BasicPenguinButton.pressed.connect(_on_basic_penguin_button_pressed)
	$BasicPenguinButton/BasicPenguinButton.pressed.connect(_on_basic_penguin_button_pressed)
	$BabyPenguinButton.pressed.connect(_on_baby_penguin_button_pressed)
	$BabyPenguinButton/BabyPenguinButton.pressed.connect(_on_baby_penguin_button_pressed)
	$RockPenguinButton.pressed.connect(_on_rock_penguin_button_pressed)
	$RockPenguinButton/RockPenguinButton.pressed.connect(_on_rock_penguin_button_pressed)
	$PuffinPenguinButton.pressed.connect(_on_puffin_penguin_button_pressed)
	$PuffinPenguinButton/PuffinPenguinButton.pressed.connect(_on_puffin_penguin_button_pressed)
	$NimrodPenguinButton.pressed.connect(_on_nimrod_penguin_button_pressed)
	$NimrodPenguinButton/NimrodPenguinButton.pressed.connect(_on_nimrod_penguin_button_pressed)
	$EmperorPenguinButton.pressed.connect(_on_emperor_penguin_button_pressed)
	$EmperorPenguinButton/EmperorPenguinButton.pressed.connect(_on_emperor_penguin_button_pressed)
	if this_level == 32:
		Engine.time_scale = 0.4
		
	
	
func reset_ui() -> void:
	var enemies = get_tree().get_nodes_in_group("golems").size()+get_tree().get_nodes_in_group("biggolems").size()
	if enemies == 0:
		stars = 3
	if enemies == 1:
		stars = 2
	if enemies == 2:
		stars = 1
	if enemies > 2:
		stars = 0
	if this_level == 1 and enemies == 1:
		stars = 1
	#update gamestate stars
	if stars > Gamestate.levelstars[this_level-1]:
		Gamestate.fish += (stars - Gamestate.levelstars[this_level-1])*Gamestate.star_value
		Gamestate.levelstars[this_level-1] = stars
	if stars > 0:
		$Camera/PauseMenu/star1.texture = load("res://art/yestar.png")
	if stars > 1:
		$Camera/PauseMenu/star2.texture = load("res://art/yestar.png")
	if stars > 2:
		$Camera/PauseMenu/star3.texture = load("res://art/yestar.png")
	#update highest level
	if Gamestate.num_levels > Gamestate.highest_level:
		if Gamestate.levelstars[Gamestate.highest_level-1] > 0:
			Gamestate.highest_level += 1
			if Gamestate.highest_level == 7:
				Gamestate.nimrod_count = 1

	$BasicPenguinButton/Label.text = "x"+str(int(num_basic))
	$RockPenguinButton/Label.text = "x"+str(int(num_rock))
	$BabyPenguinButton/Label.text = "x"+str(int(num_baby))
	$PuffinPenguinButton/Label.text = "x"+str(int(num_puffin))
	$NimrodPenguinButton/Label.text = "x"+str(int(num_nimrod))
	$EmperorPenguinButton/Label.text = "x"+str(int(num_emperor))
	var text = str(int(Gamestate.fish))+"Fish"
	$Camera/Fish.text = text

func _process(delta: float) -> void:
	match CurrentRampState:
		RampState.idle:
			$Ramp/rampAdjust.editable = true
		RampState.heightAdjust:
			pass
		RampState.launched:
			$Ramp/rampAdjust.editable = false
		RampState.airborn:
			pass
		RampState.pause:
			pass
		RampState.seek:
			pass
		_:
			print("non State!")

func _on_basic_penguin_button_pressed() -> void:
	if CurrentRampState == RampState.idle and num_basic > 0:
		Gamestate.ouroboros = 0
		$NextShot.start()
		CurrentRampState = RampState.launched
		var basicPenguin = basicScene.instantiate()
		add_child(basicPenguin)
		activePenguin = basicPenguin
		activePenguinType = ""
		$Ramp.shoot(basicPenguin)
		num_basic -= 1
		reset_ui()

func _on_rock_penguin_button_pressed() -> void:
	if CurrentRampState == RampState.idle and num_rock > 0:
		Gamestate.ouroboros = 0
		$NextShot.start()
		CurrentRampState = RampState.launched
		var rockPenguin = rockScene.instantiate()
		add_child(rockPenguin)
		activePenguin = rockPenguin
		activePenguinType = "rock"
		if Gamestate.rock_ultimate == 1:
			Gamestate.rock_ability = 1
		$Ramp.shoot(rockPenguin)
		num_rock -= 1
		reset_ui()

func _on_baby_penguin_button_pressed() -> void:
	if CurrentRampState == RampState.idle and num_baby > 0:
		Gamestate.ouroboros = 0
		$NextShot.start()
		CurrentRampState = RampState.launched
		var babyPenguin = babyScene.instantiate()
		add_child(babyPenguin)
		activePenguin = babyPenguin
		activePenguinType = "baby"
		$Ramp.shoot(babyPenguin)
		if Gamestate.baby_ultimate == 1:
			Gamestate.baby_ability = 2
		num_baby -= 1
		reset_ui()

func _on_puffin_penguin_button_pressed() -> void:
	if CurrentRampState == RampState.idle and num_puffin > 0:
		Gamestate.ouroboros = 0
		$NextShot.start()
		CurrentRampState = RampState.launched
		var puffinPenguin = puffinScene.instantiate()
		add_child(puffinPenguin)
		activePenguin = puffinPenguin
		activePenguinType = "puffin"
		if Gamestate.puffin_ultimate == 1:
			Gamestate.puffin_ability = 1
		$Ramp.shoot(puffinPenguin)
		num_puffin -= 1
		reset_ui()

func _on_nimrod_penguin_button_pressed() -> void:
	if CurrentRampState == RampState.idle and num_nimrod > 0:
		Gamestate.ouroboros = 0
		$NextShot.start()
		CurrentRampState = RampState.launched
		var nimrodPenguin = nimrodScene.instantiate()
		add_child(nimrodPenguin)
		activePenguin = nimrodPenguin
		activePenguinType = "nimrod"
		$Ramp.shoot(nimrodPenguin)
		num_nimrod -= 1
		reset_ui()

func _on_emperor_penguin_button_pressed() -> void:
	if CurrentRampState == RampState.idle and num_emperor > 0:
		Gamestate.ouroboros = 0
		$NextShot.start()
		CurrentRampState = RampState.launched
		var emperorPenguin = emperorScene.instantiate()
		add_child(emperorPenguin)
		activePenguin = emperorPenguin
		activePenguinType = ""
		$Ramp.shoot(emperorPenguin)
		num_emperor -= 1
		reset_ui()

func air():
	play_sound("res://sounds/swoosh.wav")
	CurrentRampState = RampState.airborn
	if activePenguinType == "nimrod":
		activePenguin.fun_spin()
	if activePenguinType == "baby" and Gamestate.baby_ultimate == 1 and Gamestate.baby_ability > 0:
		var babyPenguin2 = babyScene.instantiate()
		add_child(babyPenguin2)
		$Ramp.shoot(babyPenguin2)
		Gamestate.baby_ability -= 1
	$Ramp.start_trace()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		if CurrentRampState == RampState.pause:
			_on_close_pressed()
		else:
			_on_pause_pressed()
	if event.is_action_pressed("Left_Click"):
		if CurrentRampState == RampState.airborn and activePenguin != null:
			if activePenguinType == "rock" and Gamestate.rock_ultimate == 1 and Gamestate.rock_ability == 1:
				Gamestate.rock_ability = 0
				activePenguin as RigidBody2D
				activePenguin.apply_impulse((activePenguin.linear_velocity*activePenguin.mass)/2)
			if activePenguinType == "puffin" and Gamestate.puffin_ultimate == 1 and Gamestate.puffin_ability == 1:
				Gamestate.puffin_ability = 0
				activePenguin as RigidBody2D
				var horizontalSpeed = abs(activePenguin.linear_velocity.x)
				activePenguin.linear_velocity.x = 0
				activePenguin.linear_velocity.y = horizontalSpeed*2 + abs(activePenguin.linear_velocity.y)

var lastRampState = RampState.idle

func _on_pause_pressed() -> void:
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Camera/Fish.text = text
	#lastRampState = CurrentRampState
	#CurrentRampState = RampState.pause
	pause_nodes(1)

func _on_close_pressed() -> void:
	#CurrentRampState = lastRampState
	pause_nodes(0)

func _on_retry_pressed() -> void:
	Loader.load_level(this_level)

func _on_level_selection_pressed() -> void:
	Loader.load_level_selection()

func _on_next_shot_timeout() -> void:
	if CurrentRampState == RampState.idle:
		return
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 0:
		$Tutorial4.show()
	#check game status
	var num_enemies = get_tree().get_nodes_in_group("golems").size() + get_tree().get_nodes_in_group("biggolems").size()
	if Gamestate.ouroboros == 1:
		Gamestate.ouroboros = 0
		num_basic += 1
	if num_enemies < 1 or total_penguins() < 1:
		_on_pause_pressed()
	reset_ui()
	CurrentRampState = RampState.idle

func total_penguins() -> int:
	return num_basic + num_rock + num_baby + num_puffin + num_nimrod + num_emperor
	
func _on_next_pressed() -> void:
	Loader.load_level(this_level+1)

func pause_nodes(show) -> void:
	if show:
		$Camera/Fish.show()
		$Camera/Close.show()
		$Camera/LevelSelection.show()
		$Camera/Retry.show()
		$Camera/Next.show()
		$Camera/PauseMenu.show()
	else:
		$Camera/Fish.hide()
		$Camera/Close.hide()
		$Camera/LevelSelection.hide()
		$Camera/Retry.hide()
		$Camera/Next.hide()
		$Camera/PauseMenu.hide()


func _on_seek_right_pressed() -> void:
	if CurrentRampState == RampState.idle:
		CurrentRampState = RampState.seek
		$Camera.seek_right()
		$Camera/SeekLeft.show()
		$Camera/SeekRight.hide()


func _on_seek_left_pressed() -> void:
	if CurrentRampState == RampState.seek:
		CurrentRampState = RampState.idle
		$Camera.seek_left()
		$Camera/SeekLeft.hide()
		$Camera/SeekRight.show()

func play_sound(path: String):
	if Gamestate.sound:
		var sfx = AudioStreamPlayer.new()
		if path == "ice":
			var crack = randi_range(1, 10)
			path = "res://sounds/ice_break/crack0"+str(crack)+".mp3"
			if crack == 10:
				path = "res://sounds/ice_break/crack"+str(crack)+".mp3"
			sfx.volume_db = -20
		else:
			sfx.volume_db = -10
		sfx.stream = load(path)
		add_child(sfx)
		sfx.play()
		sfx.finished.connect(Callable(sfx, "queue_free"))

func Tutorial1() -> void:
	$Tutorial1.hide()
	$Tutorial2.show()

func Tutorial2() -> void:
	$Tutorial1.hide()
	$Tutorial2.hide()
	$Tutorial3.show()

func Tutorial3() -> void:
	$Tutorial1.hide()
	$Tutorial2.hide()
	$Tutorial3.hide()
	
func Tutorial4() -> void:
	$Tutorial1.hide()
	$Tutorial2.hide()
	$Tutorial3.hide()
	Gamestate.tutorial_step = 1
	Loader.load_level_selection()


func _on_slow_timeout() -> void:
	Engine.time_scale = 1
