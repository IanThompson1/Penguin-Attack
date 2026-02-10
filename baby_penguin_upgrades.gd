extends Node2D

func _ready() -> void:
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Fish.text = text
	
	# Button text
	if Gamestate.baby_count == 3:
		text = "Count MAX"
	else:
		text = "Count ("+str(int(Gamestate.baby_count_cost))+")"
	$Count.text = text
	if Gamestate.baby_density_max == 10:
		text = "Density MAX"
	else:
		text = "Density ("+str(int(Gamestate.baby_density_cost))+")"
	$Density.text = text
	if Gamestate.baby_size_max == 10:
		text = "Size MAX"
	else:
		text = "Size ("+str(int(Gamestate.baby_size_cost))+")"
	$Size.text = text
	if Gamestate.baby_damage_max == 10:
		text = "Damage MAX"
	else:
		text = "Damage ("+str(int(Gamestate.baby_damage_cost))+")"
	$Damage.text = text
	
	if Gamestate.baby_ultimate == 1:
		text = "Triple \nPower \nUnlocked"
	else:
		text = "Triple \nPower \n("+str(int(Gamestate.baby_ultimate_cost))+")"
	$Ultimate.text = text
	
	var stylebox;
	for i in range(1, 4):
		stylebox = get_node("Count"+str(i)).get("theme_override_styles/panel")
		if Gamestate.baby_count >= i:
			stylebox.bg_color = Color("0a3dff")
		else:
			stylebox.bg_color = Color("ffffff")
		if Gamestate.baby_count == i:
			get_node("Count"+str(i)+"/Label").show()
		else:
			get_node("Count"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Density"+str(i)).get("theme_override_styles/panel")
		if Gamestate.baby_density == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.baby_density_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.baby_density == i:
			get_node("Density"+str(i)+"/Label").show()
		else:
			get_node("Density"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Damage"+str(i)).get("theme_override_styles/panel")
		if Gamestate.baby_damage == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.baby_damage_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.baby_damage == i:
			get_node("Damage"+str(i)+"/Label").show()
		else:
			get_node("Damage"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Size"+str(i)).get("theme_override_styles/panel")
		if Gamestate.baby_size == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.baby_size_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.baby_size == i:
			get_node("Size"+str(i)+"/Label").show()
		else:
			get_node("Size"+str(i)+"/Label").hide()


func _on_back_pressed() -> void:
	Loader.load_upgrades()


func _on_count_pressed() -> void:
	if Gamestate.fish >= Gamestate.baby_count_cost and Gamestate.baby_count < 3: 
		Gamestate.baby_count += 1
		Gamestate.fish -= Gamestate.baby_count_cost
		Gamestate.baby_count_cost += 50
		_ready()


func _on_density_pressed() -> void:
	if Gamestate.fish >= Gamestate.baby_density_cost and Gamestate.baby_density_max < 10: 
		Gamestate.baby_density_max += 1
		Gamestate.baby_density = Gamestate.baby_density_max
		Gamestate.fish -= Gamestate.baby_density_cost
		Gamestate.baby_density_cost += 5
		_ready()


func _on_size_pressed() -> void:
	if Gamestate.fish >= Gamestate.baby_size_cost and Gamestate.baby_size_max < 10: 
		Gamestate.baby_size_max += 1
		Gamestate.baby_size = Gamestate.baby_size_max
		Gamestate.fish -= Gamestate.baby_size_cost
		Gamestate.baby_size_cost += 5
		_ready()


func _on_damage_pressed() -> void:
	if Gamestate.fish >= Gamestate.baby_damage_cost and Gamestate.baby_damage_max < 10: 
		Gamestate.baby_damage_max += 1
		Gamestate.baby_damage = Gamestate.baby_damage_max
		Gamestate.fish -= Gamestate.baby_damage_cost
		Gamestate.baby_damage_cost += 5
		_ready()


func _on_density_up_pressed() -> void:
	if Gamestate.baby_density < Gamestate.baby_density_max:
		Gamestate.baby_density += 1
		_ready()


func _on_size_up_pressed() -> void:
	if Gamestate.baby_size < Gamestate.baby_size_max:
		Gamestate.baby_size += 1
		_ready()


func _on_damage_up_pressed() -> void:
	if Gamestate.baby_damage < Gamestate.baby_damage_max:
		Gamestate.baby_damage += 1
		_ready()


func _on_density_down_pressed() -> void:
	if Gamestate.baby_density > 1:
		Gamestate.baby_density -= 1
		_ready()


func _on_size_down_pressed() -> void:
	if Gamestate.baby_size > 1:
		Gamestate.baby_size -= 1
		_ready()


func _on_damage_down_pressed() -> void:
	if Gamestate.baby_damage > 1:
		Gamestate.baby_damage -= 1
		_ready()


func _on_ultimate_pressed() -> void:
	if Gamestate.fish >= Gamestate.baby_ultimate_cost and Gamestate.baby_ultimate == 0: 
		Gamestate.baby_ultimate = 1
		Gamestate.fish -= Gamestate.baby_ultimate_cost
		$Tutorial.show()
		_ready()


func _on_next_pressed() -> void:
	$Tutorial.hide()
