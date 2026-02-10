extends Node2D

# update UI elements
func _ready() -> void:
	$Tutorial8.hide()
	#test 
	if Gamestate.test:
		Gamestate.highest_level = 24
		Gamestate.fish = 15000
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 2:
		$Tutorial6.show()
	
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Fish.text = text
	
	# Ramp Height
	if Gamestate.ramp_speed == 10:
		text = "MAX Height"
	else:
		text = "Upgrade ("+str(Gamestate.ramp_speed_cost)+")"
	$RampHeight.text = text
	
	var stylebox;
	for i in range(1, 11):
		stylebox = get_node("Panel"+str(i)).get("theme_override_styles/panel")
		if Gamestate.ramp_speed >= i:
			stylebox.bg_color = Color("0a3dff")
		else:
			stylebox.bg_color = Color("ffffff")
		if Gamestate.ramp_speed == i:
			get_node("Panel"+str(i)+"/Label").show()
		else:
			get_node("Panel"+str(i)+"/Label").hide()
	
	# Penguins
	if Gamestate.rock_count > 0:
		$RockPenguin/Unlock.text = "upgrade"
	else:
		$RockPenguin/Unlock.text = "unlock("+str(int(Gamestate.rock_cost))+")"
	if Gamestate.baby_count > 0:
		$BabyPenguin/Unlock.text = "upgrade"
	else:
		$BabyPenguin/Unlock.text = "unlock("+str(int(Gamestate.baby_cost))+")"
	if Gamestate.puffin_count > 0:
		$PuffinPenguin/Unlock.text = "upgrade"
	else:
		$PuffinPenguin/Unlock.text = "unlock("+str(int(Gamestate.puffin_cost))+")"
	if Gamestate.nimrod_count > 0:
		$NimrodPenguin/Unlock.text = "upgrade"
	else:
		$NimrodPenguin/Unlock.text = "beat level 6"
	if Gamestate.emperor_count > 0:
		$EmperorPenguin/Unlock.text = "upgrade"
	else:
		$EmperorPenguin/Unlock.text = "unlock("+str(int(Gamestate.emperor_cost))+")"

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		_on_close_pressed()


func _on_close_pressed() -> void:
	Loader.load_level_selection()


func _on_ramp_height_pressed() -> void:
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 3:
		if Gamestate.fish >= 0 and Gamestate.ramp_speed < 10: 
			Gamestate.ramp_speed += 1
			Gamestate.fish -= 0
			Gamestate.ramp_speed_cost += 10
			Gamestate.tutorial_step = 4
			_ready()
	elif Gamestate.fish >= Gamestate.ramp_speed_cost and Gamestate.ramp_speed < 10: 
		Gamestate.ramp_speed += 1
		Gamestate.fish -= Gamestate.ramp_speed_cost
		Gamestate.ramp_speed_cost += 10
		_ready()


func _on_basic_penguin_pressed() -> void:
	Loader.load_basic_upgrades()

func _on_rock_penguin_pressed() -> void:
	if Gamestate.rock_count > 0:
		Loader.load_rock_upgrades()
	elif Gamestate.fish >= Gamestate.rock_cost:
		Gamestate.fish -= Gamestate.rock_cost
		Gamestate.rock_count = 1
		$RockPenguin/Unlock.text = "upgrade"

func _on_baby_penguin_pressed() -> void:
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 4:
		Gamestate.baby_count = 1
		$BabyPenguin/Unlock.text = "upgrade"
		Gamestate.tutorial_step = 5
		$Tutorial7.hide()
		$Tutorial8.show()
		return
	if Gamestate.baby_count > 0:
		Loader.load_baby_upgrades()
	elif Gamestate.fish >= Gamestate.baby_cost:
		Gamestate.fish -= Gamestate.baby_cost
		Loader.load_baby_upgrades()

func _on_puffin_penguin_pressed() -> void:
	if Gamestate.puffin_count > 0:
		Loader.load_puffin_upgrades()
	elif Gamestate.fish >= Gamestate.puffin_cost:
		Gamestate.fish -= Gamestate.puffin_cost
		Gamestate.puffin_count = 1
		$PuffinPenguin/Unlock.text = "upgrade"

func _on_nimrod_penguin_pressed() -> void:
	if Gamestate.nimrod_count > 0:
		Loader.load_nimrod_upgrades()
	#elif Gamestate.fish >= Gamestate.nimrod_cost:
		#Gamestate.fish -= Gamestate.nimrod_cost
		#Gamestate.nimrod_count = 1
		#$NimrodPenguin/Unlock.text = "upgrade"
		#Loader.load_nimrod_upgrades()

func _on_emperor_penguin_pressed() -> void:
	if Gamestate.emperor_count > 0:
		Loader.load_emperor_upgrades()
	elif Gamestate.fish >= Gamestate.emperor_cost:
		Gamestate.fish -= Gamestate.emperor_cost
		Gamestate.emperor_count = 1
		$EmperorPenguin/Unlock.text = "upgrade"


func Tutorial6() -> void:
	$Tutorial6.hide()
	$Tutorial7.show()
	Gamestate.tutorial_step = 3
