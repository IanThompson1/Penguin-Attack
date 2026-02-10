extends Node2D

func _ready() -> void:
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 5:
		$Tutorial9.show()
	
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Fish.text = text
	
	# Button text
	if Gamestate.basic_count == 4:
		text = "Count MAX"
	else:
		text = "Count ("+str(int(Gamestate.basic_count_cost))+")"
	$Count.text = text
	if Gamestate.basic_density_max == 10:
		text = "Density MAX"
	else:
		text = "Density ("+str(int(Gamestate.basic_density_cost))+")"
	$Density.text = text
	if Gamestate.basic_size_max == 10:
		text = "Size MAX"
	else:
		text = "Size ("+str(int(Gamestate.basic_size_cost))+")"
	$Size.text = text
	if Gamestate.basic_damage_max == 10:
		text = "Damage MAX"
	else:
		text = "Damage ("+str(int(Gamestate.basic_damage_cost))+")"
	$Damage.text = text
	
	if Gamestate.basic_ultimate == 1:
		text = "Ouroboros \nPower \nUnlocked"
	else:
		text = "Ouroboros \nPower \n(Free)"
	$Ultimate.text = text
	
	var stylebox;
	for i in range(1, 5):
		stylebox = get_node("Count"+str(i)).get("theme_override_styles/panel")
		if Gamestate.basic_count >= i:
			stylebox.bg_color = Color("0a3dff")
		else:
			stylebox.bg_color = Color("ffffff")
		if Gamestate.basic_count == i:
			get_node("Count"+str(i)+"/Label").show()
		else:
			get_node("Count"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Density"+str(i)).get("theme_override_styles/panel")
		if Gamestate.basic_density == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.basic_density_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.basic_density == i:
			get_node("Density"+str(i)+"/Label").show()
		else:
			get_node("Density"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Damage"+str(i)).get("theme_override_styles/panel")
		if Gamestate.basic_damage == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.basic_damage_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.basic_damage == i:
			get_node("Damage"+str(i)+"/Label").show()
		else:
			get_node("Damage"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Size"+str(i)).get("theme_override_styles/panel")
		if Gamestate.basic_size == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.basic_size_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.basic_size == i:
			get_node("Size"+str(i)+"/Label").show()
		else:
			get_node("Size"+str(i)+"/Label").hide()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		_on_back_pressed()

func _on_back_pressed() -> void:
	Loader.load_upgrades()


func _on_count_pressed() -> void:
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 5:
		Gamestate.tutorial_step = 6
		Gamestate.basic_count += 1
		Gamestate.fish -= 0
		Gamestate.basic_count_cost += 50
		$Tutorial9.hide()
		$Tutorial10.show()
		_ready()
	elif Gamestate.fish >= Gamestate.basic_count_cost and Gamestate.basic_count < 4: 
		Gamestate.basic_count += 1
		Gamestate.fish -= Gamestate.basic_count_cost
		Gamestate.basic_count_cost += 50
		_ready()


func _on_density_pressed() -> void:
	if Gamestate.fish >= Gamestate.basic_density_cost and Gamestate.basic_density_max < 10: 
		Gamestate.basic_density_max += 1
		Gamestate.basic_density = Gamestate.basic_density_max
		Gamestate.fish -= Gamestate.basic_density_cost
		Gamestate.basic_density_cost += 5
		_ready()


func _on_size_pressed() -> void:
	if Gamestate.fish >= Gamestate.basic_size_cost and Gamestate.basic_size_max < 10: 
		Gamestate.basic_size_max += 1
		Gamestate.basic_size = Gamestate.basic_size_max
		Gamestate.fish -= Gamestate.basic_size_cost
		Gamestate.basic_size_cost += 5
		_ready()


func _on_damage_pressed() -> void:
	if Gamestate.fish >= Gamestate.basic_damage_cost and Gamestate.basic_damage_max < 10: 
		Gamestate.basic_damage_max += 1
		Gamestate.basic_damage = Gamestate.basic_damage_max
		Gamestate.fish -= Gamestate.basic_damage_cost
		Gamestate.basic_damage_cost += 5
		_ready()


func _on_density_up_pressed() -> void:
	if Gamestate.basic_density < Gamestate.basic_density_max:
		Gamestate.basic_density += 1
		_ready()


func _on_size_up_pressed() -> void:
	if Gamestate.basic_size < Gamestate.basic_size_max:
		Gamestate.basic_size += 1
		_ready()


func _on_damage_up_pressed() -> void:
	if Gamestate.basic_damage < Gamestate.basic_damage_max:
		Gamestate.basic_damage += 1
		_ready()


func _on_density_down_pressed() -> void:
	if Gamestate.basic_density > 1:
		Gamestate.basic_density -= 1
		_ready()


func _on_size_down_pressed() -> void:
	if Gamestate.basic_size > 1:
		Gamestate.basic_size -= 1
		_ready()


func _on_damage_down_pressed() -> void:
	if Gamestate.basic_damage > 1:
		Gamestate.basic_damage -= 1
		_ready()


func _on_ultimate_pressed() -> void:
	if Gamestate.tutorial_finished == false and Gamestate.tutorial_step == 6:
		Gamestate.tutorial_step = 7
		Gamestate.basic_ultimate = 1
		Gamestate.fish -= 0
		$Tutorial10.hide()
		$Tutorial11.show()
		_ready()
	elif Gamestate.fish >= Gamestate.basic_ultimate_cost and Gamestate.basic_ultimate == 0: 
		Gamestate.basic_ultimate = 1
		Gamestate.fish -= Gamestate.basic_ultimate_cost
		$Tutorial10.hide()
		$Tutorial11.show()
		_ready()


func Tutorial11() -> void:
	$Tutorial11.hide()
	$Tutorial12.show()

func Tutorial12() -> void:
	$Tutorial12.hide()
	$Tutorial13.show()

func Tutorial13() -> void:
	$Tutorial13.hide()
	Gamestate.tutorial_finished = true
	Gamestate.tutorial_step = 8
