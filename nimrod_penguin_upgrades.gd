extends Node2D

func _ready() -> void:
	# Fish label
	var text = str(int(Gamestate.fish))+"Fish"
	$Fish.text = text
	
	# Button text
	if Gamestate.nimrod_count == 3:
		text = "Count MAX"
	else:
		text = "Count ("+str(int(Gamestate.nimrod_count_cost))+")"
	$Count.text = text
	if Gamestate.nimrod_density_max == 10:
		text = "Density MAX"
	else:
		text = "Density ("+str(int(Gamestate.nimrod_density_cost))+")"
	$Density.text = text
	if Gamestate.nimrod_size_max == 10:
		text = "Size MAX"
	else:
		text = "Size ("+str(int(Gamestate.nimrod_size_cost))+")"
	$Size.text = text
	if Gamestate.nimrod_damage_max == 10:
		text = "Damage MAX"
	else:
		text = "Damage ("+str(int(Gamestate.nimrod_damage_cost))+")"
	$Damage.text = text
	
	if Gamestate.nimrod_ultimate == 1:
		text = "Spin!!! \nPower \nUnlocked"
	else:
		text = "Spin!!! \nPower \n("+str(int(Gamestate.nimrod_ultimate_cost))+")"
	$Ultimate.text = text
	
	var stylebox;
	for i in range(1, 4):
		stylebox = get_node("Count"+str(i)).get("theme_override_styles/panel")
		if Gamestate.nimrod_count >= i:
			stylebox.bg_color = Color("0a3dff")
		else:
			stylebox.bg_color = Color("ffffff")
		if Gamestate.nimrod_count == i:
			get_node("Count"+str(i)+"/Label").show()
		else:
			get_node("Count"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Density"+str(i)).get("theme_override_styles/panel")
		if Gamestate.nimrod_density == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.nimrod_density_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.nimrod_density == i:
			get_node("Density"+str(i)+"/Label").show()
		else:
			get_node("Density"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Damage"+str(i)).get("theme_override_styles/panel")
		if Gamestate.nimrod_damage == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.nimrod_damage_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.nimrod_damage == i:
			get_node("Damage"+str(i)+"/Label").show()
		else:
			get_node("Damage"+str(i)+"/Label").hide()
	for i in range(1, 11):
		stylebox = get_node("Size"+str(i)).get("theme_override_styles/panel")
		if Gamestate.nimrod_size == i:
			stylebox.bg_color = Color("3F48CC")
			stylebox.border_color = Color("ffffff")
		elif Gamestate.nimrod_size_max >= i:
			stylebox.bg_color = Color("B5E61D")
			stylebox.border_color = Color("000000")
		else:
			stylebox.bg_color = Color("FFAEC9")
		if Gamestate.nimrod_size == i:
			get_node("Size"+str(i)+"/Label").show()
		else:
			get_node("Size"+str(i)+"/Label").hide()


func _on_back_pressed() -> void:
	Loader.load_upgrades()


func _on_count_pressed() -> void:
	if Gamestate.fish >= Gamestate.nimrod_count_cost and Gamestate.nimrod_count < 3: 
		Gamestate.nimrod_count += 1
		Gamestate.fish -= Gamestate.nimrod_count_cost
		Gamestate.nimrod_count_cost += 50
		_ready()


func _on_density_pressed() -> void:
	if Gamestate.fish >= Gamestate.nimrod_density_cost and Gamestate.nimrod_density_max < 10: 
		Gamestate.nimrod_density_max += 1
		Gamestate.nimrod_density = Gamestate.nimrod_density_max
		Gamestate.fish -= Gamestate.nimrod_density_cost
		Gamestate.nimrod_density_cost += 5
		_ready()


func _on_size_pressed() -> void:
	if Gamestate.fish >= Gamestate.nimrod_size_cost and Gamestate.nimrod_size_max < 10: 
		Gamestate.nimrod_size_max += 1
		Gamestate.nimrod_size = Gamestate.nimrod_size_max
		Gamestate.fish -= Gamestate.nimrod_size_cost
		Gamestate.nimrod_size_cost += 5
		_ready()


func _on_damage_pressed() -> void:
	if Gamestate.fish >= Gamestate.nimrod_damage_cost and Gamestate.nimrod_damage_max < 10: 
		Gamestate.nimrod_damage_max += 1
		Gamestate.nimrod_damage = Gamestate.nimrod_damage_max
		Gamestate.fish -= Gamestate.nimrod_damage_cost
		Gamestate.nimrod_damage_cost += 5
		_ready()


func _on_density_up_pressed() -> void:
	if Gamestate.nimrod_density < Gamestate.nimrod_density_max:
		Gamestate.nimrod_density += 1
		_ready()


func _on_size_up_pressed() -> void:
	if Gamestate.nimrod_size < Gamestate.nimrod_size_max:
		Gamestate.nimrod_size += 1
		_ready()


func _on_damage_up_pressed() -> void:
	if Gamestate.nimrod_damage < Gamestate.nimrod_damage_max:
		Gamestate.nimrod_damage += 1
		_ready()


func _on_density_down_pressed() -> void:
	if Gamestate.nimrod_density > 1:
		Gamestate.nimrod_density -= 1
		_ready()


func _on_size_down_pressed() -> void:
	if Gamestate.nimrod_size > 1:
		Gamestate.nimrod_size -= 1
		_ready()


func _on_damage_down_pressed() -> void:
	if Gamestate.nimrod_damage > 1:
		Gamestate.nimrod_damage -= 1
		_ready()


func _on_ultimate_pressed() -> void:
	if Gamestate.fish >= Gamestate.nimrod_ultimate_cost and Gamestate.nimrod_ultimate == 0: 
		Gamestate.nimrod_ultimate = 1
		Gamestate.fish -= Gamestate.nimrod_ultimate_cost
		$Tutorial.show()
		_ready()


func _on_next_pressed() -> void:
	$Tutorial.hide()
