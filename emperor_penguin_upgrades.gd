extends Node2D

func _ready() -> void:
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Fish.text = text
	
	# Button text
	if Gamestate.emperor_count == 2:
		text = "Count MAX"
	else:
		text = "Count ("+str(int(Gamestate.emperor_count_cost))+")"
	$Count.text = text
	if Gamestate.emperor_density_max == 10:
		text = "Density MAX"
	else:
		text = "Density ("+str(int(Gamestate.emperor_density_cost))+")"
	$Density.text = text
	if Gamestate.emperor_size_max == 10:
		text = "Size MAX"
	else:
		text = "Size ("+str(int(Gamestate.emperor_size_cost))+")"
	$Size.text = text
	if Gamestate.emperor_damage_max == 10:
		text = "Damage MAX"
	else:
		text = "Damage ("+str(int(Gamestate.emperor_damage_cost))+")"
	$Damage.text = text
	
	if Gamestate.emperor_ultimate == 1:
		text = "Double \nPower \nUnlocked"
	else:
		text = "Double \nPower \n("+str(int(Gamestate.emperor_ultimate_cost))+")"
	$Ultimate.text = text
	
	var stylebox;
	for i in range(1, 3):
		stylebox = get_node("Count"+str(i)).get("theme_override_styles/panel")
		if Gamestate.emperor_count >= i:
			stylebox.bg_color = Color("0a3dff")
		else:
			stylebox.bg_color = Color("ffffff")
		if Gamestate.emperor_count == i:
			get_node("Count"+str(i)+"/Label").show()
		else:
			get_node("Count"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Density"+str(i)).get("theme_override_styles/panel")
		if Gamestate.emperor_density == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.emperor_density_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.emperor_density == i:
			get_node("Density"+str(i)+"/Label").show()
		else:
			get_node("Density"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Damage"+str(i)).get("theme_override_styles/panel")
		if Gamestate.emperor_damage == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.emperor_damage_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.emperor_damage == i:
			get_node("Damage"+str(i)+"/Label").show()
		else:
			get_node("Damage"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Size"+str(i)).get("theme_override_styles/panel")
		if Gamestate.emperor_size == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.emperor_size_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.emperor_size == i:
			get_node("Size"+str(i)+"/Label").show()
		else:
			get_node("Size"+str(i)+"/Label").hide()


func _on_back_pressed() -> void:
	Loader.load_upgrades()


func _on_count_pressed() -> void:
	if Gamestate.fish >= Gamestate.emperor_count_cost and Gamestate.emperor_count < 2: 
		Gamestate.emperor_count += 1
		Gamestate.fish -= Gamestate.emperor_count_cost
		Gamestate.emperor_count_cost += 50
		_ready()


func _on_density_pressed() -> void:
	if Gamestate.fish >= Gamestate.emperor_density_cost and Gamestate.emperor_density_max < 10: 
		Gamestate.emperor_density_max += 1
		Gamestate.emperor_density = Gamestate.emperor_density_max
		Gamestate.fish -= Gamestate.emperor_density_cost
		Gamestate.emperor_density_cost += 5
		_ready()


func _on_size_pressed() -> void:
	if Gamestate.fish >= Gamestate.emperor_size_cost and Gamestate.emperor_size_max < 10: 
		Gamestate.emperor_size_max += 1
		Gamestate.emperor_size = Gamestate.emperor_size_max
		Gamestate.fish -= Gamestate.emperor_size_cost
		Gamestate.emperor_size_cost += 5
		_ready()


func _on_damage_pressed() -> void:
	if Gamestate.fish >= Gamestate.emperor_damage_cost and Gamestate.emperor_damage_max < 10: 
		Gamestate.emperor_damage_max += 1
		Gamestate.emperor_damage = Gamestate.emperor_damage_max
		Gamestate.fish -= Gamestate.emperor_damage_cost
		Gamestate.emperor_damage_cost += 5
		_ready()


func _on_density_up_pressed() -> void:
	if Gamestate.emperor_density < Gamestate.emperor_density_max:
		Gamestate.emperor_density += 1
		_ready()


func _on_size_up_pressed() -> void:
	if Gamestate.emperor_size < Gamestate.emperor_size_max:
		Gamestate.emperor_size += 1
		_ready()


func _on_damage_up_pressed() -> void:
	if Gamestate.emperor_damage < Gamestate.emperor_damage_max:
		Gamestate.emperor_damage += 1
		_ready()


func _on_density_down_pressed() -> void:
	if Gamestate.emperor_density > 1:
		Gamestate.emperor_density -= 1
		_ready()


func _on_size_down_pressed() -> void:
	if Gamestate.emperor_size > 1:
		Gamestate.emperor_size -= 1
		_ready()


func _on_damage_down_pressed() -> void:
	if Gamestate.emperor_damage > 1:
		Gamestate.emperor_damage -= 1
		_ready()


func _on_ultimate_pressed() -> void:
	if Gamestate.fish >= Gamestate.emperor_ultimate_cost and Gamestate.emperor_ultimate == 0: 
		Gamestate.emperor_ultimate = 1
		Gamestate.fish -= Gamestate.emperor_ultimate_cost
		_ready()
		$Tutorial.show()

func _on_next_pressed() -> void:
	$Tutorial.hide()
