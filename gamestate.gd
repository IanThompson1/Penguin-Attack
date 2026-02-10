extends Node


#next: music, height adjustments. 


#instructions on adding a new penguin: 

#penguin scene:
	#duplicate basic, rename, remove script, copy script, replace animation, 
	#size sprite to collision shape, timer signal, rename gamestate upgrades

#gamestate script:
	#upgrades

#level(s) scene:
	#duplicate penguin button stuff, button signal + sprite
#script: 
	#button script, num penguins x3, preload, reset_ui

#penguin upgrade scene:
	#duplicate, reset names sprite signals, script names

#upgrade menu button:
	#loader script load upgrades, button values, text x2

#ultimate ability: N/A



#instructions on adding a new level:

#level scene:
	#duplicate scene, rename nodes, new script
	#var this_level, customize ice and golems

var levelstars = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
var num_levels = 32
var current_level = 0
var highest_level = 1
var tutorial_finished = false
var tutorial_step = 0

enum levels{
	one, 
	two, 
	three,
	four
}
var selection = levels.one

var test = 0

func _ready() -> void:
	load_game()
	#check if levelstars array length is longer, if so copy data over. 
	var temp = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
	if levelstars.size() < temp.size():
		if highest_level == levelstars.size():
			highest_level += 1
		for i in range(levelstars.size()):
			temp[i] = levelstars[i]
		levelstars = temp
		save_game()
		load_game()
	if test:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	var window_size = get_viewport().get_visible_rect().size
	print("Window size: ", window_size)
	#1152 648



#func _input(event: InputEvent) -> void:
	#if Input.is_action_just_pressed("full_screen"):
		#fullscreen = not fullscreen
		#toggle_fullscreen()
#
#func toggle_fullscreen():
	#if fullscreen:
		#DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	#else:
		#DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


# Save data
func save_game():
	var data = {
		"tutorial_finished" = tutorial_finished,
		"tutorial_step" = tutorial_step,
		"levelstars" = levelstars,
		"current_level" = current_level,
		"highest_level" =  highest_level,
		"fish" = fish,
		"sound" = sound,
		"ramp_speed_cost" = ramp_speed_cost, 
		"ramp_speed" = ramp_speed, 
		"ramp_angle" = ramp_angle, 
		"basic_count_cost" = basic_count_cost, 
		"basic_density_cost" = basic_density_cost, 
		"basic_size_cost" = basic_size_cost, 
		"basic_damage_cost" = basic_damage_cost, 
		"basic_count" = basic_count, 
		"basic_density" = basic_density, 
		"basic_size" = basic_size, 
		"basic_damage" = basic_damage, 
		"basic_density_max" = basic_density_max, 
		"basic_size_max" = basic_size_max, 
		"basic_damage_max" = basic_damage_max, 
		"basic_ultimate_cost" = basic_ultimate_cost, 
		"basic_ultimate" = basic_ultimate, 
		"ouroboros" = ouroboros, 

		"rock_cost" = rock_cost, 
		"rock_count_cost" = rock_count_cost, 
		"rock_density_cost" = rock_density_cost, 
		"rock_size_cost" = rock_size_cost, 
		"rock_damage_cost" = rock_damage_cost, 
		"rock_count" = rock_count, 
		"rock_density" = rock_density, 
		"rock_size" = rock_size, 
		"rock_damage" = rock_damage, 
		"rock_density_max" = rock_density_max, 
		"rock_size_max" = rock_size_max, 
		"rock_damage_max" = rock_damage_max, 
		"rock_ultimate_cost" = rock_ultimate_cost, 
		"rock_ultimate" = rock_ultimate, 
		"rock_ability" = rock_ability, 

		"baby_cost" = baby_cost, 
		"baby_count_cost" = baby_count_cost, 
		"baby_density_cost" = baby_density_cost, 
		"baby_size_cost" = baby_size_cost, 
		"baby_damage_cost" = baby_damage_cost, 
		"baby_count" = baby_count, 
		"baby_density" = baby_density, 
		"baby_size" = baby_size, 
		"baby_damage" = baby_damage, 
		"baby_density_max" = baby_density_max, 
		"baby_size_max" = baby_size_max, 
		"baby_damage_max" = baby_damage_max, 
		"baby_ultimate_cost" = baby_ultimate_cost, 
		"baby_ultimate" = baby_ultimate, 
		"baby_ability" = baby_ability, 

		"puffin_cost" = puffin_cost, 
		"puffin_count_cost" = puffin_count_cost, 
		"puffin_density_cost" = puffin_density_cost, 
		"puffin_size_cost" = puffin_size_cost, 
		"puffin_damage_cost" = puffin_damage_cost, 
		"puffin_count" = puffin_count, 
		"puffin_density" = puffin_density, 
		"puffin_size" = puffin_size, 
		"puffin_damage" = puffin_damage, 
		"puffin_density_max" = puffin_density_max, 
		"puffin_size_max" = puffin_size_max, 
		"puffin_damage_max" = puffin_damage_max, 
		"puffin_ultimate_cost" = puffin_ultimate_cost, 
		"puffin_ultimate" = puffin_ultimate, 
		"puffin_ability" = puffin_ability, 

		"nimrod_cost" = nimrod_cost, 
		"nimrod_count_cost" = nimrod_count_cost, 
		"nimrod_density_cost" = nimrod_density_cost, 
		"nimrod_size_cost" = nimrod_size_cost, 
		"nimrod_damage_cost" = nimrod_damage_cost, 
		"nimrod_count" = nimrod_count, 
		"nimrod_density" = nimrod_density, 
		"nimrod_size" = nimrod_size, 
		"nimrod_damage" = nimrod_damage, 
		"nimrod_density_max" = nimrod_density_max, 
		"nimrod_size_max" = nimrod_size_max, 
		"nimrod_damage_max" = nimrod_damage_max, 
		"nimrod_ultimate_cost" = nimrod_ultimate_cost, 
		"nimrod_ultimate" = nimrod_ultimate, 

		"emperor_cost" = emperor_cost, 
		"emperor_count_cost" = emperor_count_cost, 
		"emperor_density_cost" = emperor_density_cost, 
		"emperor_size_cost" = emperor_size_cost, 
		"emperor_damage_cost" = emperor_damage_cost, 
		"emperor_count" = emperor_count, 
		"emperor_density" = emperor_density, 
		"emperor_size" = emperor_size, 
		"emperor_damage" = emperor_damage, 
		"emperor_density_max" = emperor_density_max, 
		"emperor_size_max" = emperor_size_max, 
		"emperor_damage_max" = emperor_damage_max, 
		"emperor_ultimate_cost" = emperor_ultimate_cost, 
		"emperor_ultimate" = emperor_ultimate, 
	}

	var file = FileAccess.open("user://savegame.json", FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))
		file.close()

# Load data
func load_game():
	if not FileAccess.file_exists("user://savegame.json"):
		reset_data()
		return

	var file = FileAccess.open("user://savegame.json", FileAccess.READ)
	var text = file.get_as_text()
	var data = JSON.parse_string(text)
	file.close()

	if typeof(data) == TYPE_DICTIONARY:
		tutorial_finished = data.get("tutorial_finished", false)
		tutorial_step = data.get("tutorial_step", 0)
		current_level = data.get("current_level", 0)
		highest_level = data.get("highest_level", 1)
		levelstars = data.get("levelstars", [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
		fish = data.get("fish", 100)
		sound = data.get("sound", true)
		ramp_speed_cost = data.get("ramp_speed_cost",30) 
		ramp_speed = data.get("ramp_speed",1) 
		ramp_angle = data.get("ramp_angle",18) 
		
		basic_count_cost = data.get("basic_count_cost",100) 
		basic_density_cost = data.get("basic_density_cost",30) 
		basic_size_cost = data.get("basic_size_cost",30) 
		basic_damage_cost = data.get("basic_damage_cost",30) 
		basic_count = data.get("basic_count",1) 
		basic_density = data.get("basic_density",1) 
		basic_size = data.get("basic_size",1) 
		basic_damage = data.get("basic_damage",1) 
		basic_density_max = data.get("basic_density_max",1) 
		basic_size_max = data.get("basic_size_max",1) 
		basic_damage_max = data.get("basic_damage_max",1) 
		basic_ultimate_cost = data.get("basic_ultimate_cost",0) 
		basic_ultimate = data.get("basic_ultimate",0) 
		ouroboros = data.get("ouroboros",0) 

		rock_cost = data.get("rock_cost",150) 
		rock_count_cost = data.get("rock_count_cost",100) 
		rock_density_cost = data.get("rock_density_cost",30) 
		rock_size_cost = data.get("rock_size_cost",30) 
		rock_damage_cost = data.get("rock_damage_cost",30) 
		rock_count = data.get("rock_count",0) 
		rock_density = data.get("rock_density",1) 
		rock_size = data.get("rock_size",1) 
		rock_damage = data.get("rock_damage",1) 
		rock_density_max = data.get("rock_density_max",1) 
		rock_size_max = data.get("rock_size_max",1) 
		rock_damage_max = data.get("rock_damage_max",1) 
		rock_ultimate_cost = data.get("rock_ultimate_cost",500) 
		rock_ultimate = data.get("rock_ultimate",0) 
		rock_ability = data.get("rock_ability",0) 

		baby_cost = data.get("baby_cost",100) 
		baby_count_cost = data.get("baby_count_cost",100) 
		baby_density_cost = data.get("baby_density_cost",30) 
		baby_size_cost = data.get("baby_size_cost",30) 
		baby_damage_cost = data.get("baby_damage_cost",30) 
		baby_count = data.get("baby_count",0) 
		baby_density = data.get("baby_density",1) 
		baby_size = data.get("baby_size",1) 
		baby_damage = data.get("baby_damage",1) 
		baby_density_max = data.get("baby_density_max",1) 
		baby_size_max = data.get("baby_size_max",1) 
		baby_damage_max = data.get("baby_damage_max",1) 
		baby_ultimate_cost = data.get("baby_ultimate_cost",500) 
		baby_ultimate = data.get("baby_ultimate",0) 
		baby_ability = data.get("baby_ability",0) 

		puffin_cost = data.get("puffin_cost",200) 
		puffin_count_cost = data.get("puffin_count_cost",100) 
		puffin_density_cost = data.get("puffin_density_cost",30) 
		puffin_size_cost = data.get("puffin_size_cost",30) 
		puffin_damage_cost = data.get("puffin_damage_cost",30) 
		puffin_count = data.get("puffin_count",0) 
		puffin_density = data.get("puffin_density",1) 
		puffin_size = data.get("puffin_size",1) 
		puffin_damage = data.get("puffin_damage",1) 
		puffin_density_max = data.get("puffin_density_max",1) 
		puffin_size_max = data.get("puffin_size_max",1) 
		puffin_damage_max = data.get("puffin_damage_max",1) 
		puffin_ultimate_cost = data.get("puffin_ultimate_cost",500) 
		puffin_ultimate = data.get("puffin_ultimate",0) 
		puffin_ability = data.get("puffin_ability",0) 

		nimrod_cost = data.get("nimrod_cost",100) 
		nimrod_count_cost = data.get("nimrod_count_cost",100) 
		nimrod_density_cost = data.get("nimrod_density_cost",30) 
		nimrod_size_cost = data.get("nimrod_size_cost",30) 
		nimrod_damage_cost = data.get("nimrod_damage_cost",30) 
		nimrod_count = data.get("nimrod_count",0) 
		nimrod_density = data.get("nimrod_density",1) 
		nimrod_size = data.get("nimrod_size",1) 
		nimrod_damage = data.get("nimrod_damage",1) 
		nimrod_density_max = data.get("nimrod_density_max",1) 
		nimrod_size_max = data.get("nimrod_size_max",1) 
		nimrod_damage_max = data.get("nimrod_damage_max",1) 
		nimrod_ultimate_cost = data.get("nimrod_ultimate_cost",500) 
		nimrod_ultimate = data.get("nimrod_ultimate",0) 

		emperor_cost = data.get("emperor_cost",300) 
		emperor_count_cost = data.get("emperor_count_cost",100) 
		emperor_density_cost = data.get("emperor_density_cost",30) 
		emperor_size_cost = data.get("emperor_size_cost",30) 
		emperor_damage_cost = data.get("emperor_damage_cost",30) 
		emperor_count = data.get("emperor_count",0) 
		emperor_density = data.get("emperor_density",1) 
		emperor_size = data.get("emperor_size",1) 
		emperor_damage = data.get("emperor_damage",1) 
		emperor_density_max = data.get("emperor_density_max",1) 
		emperor_size_max = data.get("emperor_size_max",1) 
		emperor_damage_max = data.get("emperor_damage_max",1) 
		emperor_ultimate_cost = data.get("emperor_ultimate_cost",500) 
		emperor_ultimate = data.get("emperor_ultimate",0) 

func clear_data():
	if FileAccess.file_exists("user://savegame.json"):
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://savegame.json"))
		print("Save data cleared!")


# upgrades
var fish = 100
var sound = true
var star_value = 50
var golem_value = 10
var big_golem_value = 20
var ice_value = 1

var ramp_speed_cost = 30
var ramp_speed = 1
var ramp_angle = 18

var basic_count_cost = 100
var basic_density_cost = 30
var basic_size_cost = 30
var basic_damage_cost = 30
var basic_count = 1
var basic_density = 1
var basic_size = 1
var basic_damage = 1
var basic_density_max = 1
var basic_size_max = 1
var basic_damage_max = 1
var basic_ultimate_cost = 0
var basic_ultimate = 0
var ouroboros = 0

var rock_cost = 150
var rock_count_cost = 100
var rock_density_cost = 30
var rock_size_cost = 30
var rock_damage_cost = 30
var rock_count = 0
var rock_density = 1
var rock_size = 1
var rock_damage = 1
var rock_density_max = 1
var rock_size_max = 1
var rock_damage_max = 1
var rock_ultimate_cost = 500
var rock_ultimate = 0
var rock_ability = 0

var baby_cost = 100
var baby_count_cost = 100
var baby_density_cost = 30
var baby_size_cost = 30
var baby_damage_cost = 30
var baby_count = 0
var baby_density = 1
var baby_size = 1
var baby_damage = 1
var baby_density_max = 1
var baby_size_max = 1
var baby_damage_max = 1
var baby_ultimate_cost = 500
var baby_ultimate = 0
var baby_ability = 0

var puffin_cost = 200
var puffin_count_cost = 100
var puffin_density_cost = 30
var puffin_size_cost = 30
var puffin_damage_cost = 30
var puffin_count = 0
var puffin_density = 1
var puffin_size = 1
var puffin_damage = 1
var puffin_density_max = 1
var puffin_size_max = 1
var puffin_damage_max = 1
var puffin_ultimate_cost = 500
var puffin_ultimate = 0
var puffin_ability = 0

var nimrod_cost = 100
var nimrod_count_cost = 100
var nimrod_density_cost = 30
var nimrod_size_cost = 30
var nimrod_damage_cost = 30
var nimrod_count = 0
var nimrod_density = 1
var nimrod_size = 1
var nimrod_damage = 1
var nimrod_density_max = 1
var nimrod_size_max = 1
var nimrod_damage_max = 1
var nimrod_ultimate_cost = 500
var nimrod_ultimate = 0

var emperor_cost = 300
var emperor_count_cost = 100
var emperor_density_cost = 30
var emperor_size_cost = 30
var emperor_damage_cost = 30
var emperor_count = 0
var emperor_density = 1
var emperor_size = 1
var emperor_damage = 1
var emperor_density_max = 1
var emperor_size_max = 1
var emperor_damage_max = 1
var emperor_ultimate_cost = 500
var emperor_ultimate = 0

func reset_data():
	tutorial_finished = false
	tutorial_step = 0
	current_level = 0
	highest_level = 1
	levelstars = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
	fish = 100
	sound = true
	ramp_speed_cost = 30 
	ramp_speed = 1 
	ramp_angle = 18 
	
	basic_count_cost = 100 
	basic_density_cost = 30 
	basic_size_cost = 30 
	basic_damage_cost = 30 
	basic_count = 1 
	basic_density = 1 
	basic_size = 1 
	basic_damage = 1 
	basic_density_max = 1 
	basic_size_max = 1 
	basic_damage_max = 1 
	basic_ultimate_cost = 0 
	basic_ultimate = 0 
	ouroboros = 0 

	rock_cost = 150 
	rock_count_cost = 100 
	rock_density_cost = 30 
	rock_size_cost = 30 
	rock_damage_cost = 30 
	rock_count = 0 
	rock_density = 1 
	rock_size = 1 
	rock_damage = 1 
	rock_density_max = 1 
	rock_size_max = 1 
	rock_damage_max = 1 
	rock_ultimate_cost = 500 
	rock_ultimate = 0 
	rock_ability = 0 

	baby_cost = 100 
	baby_count_cost = 100 
	baby_density_cost = 30 
	baby_size_cost = 30 
	baby_damage_cost = 30 
	baby_count = 0 
	baby_density = 1 
	baby_size = 1 
	baby_damage = 1 
	baby_density_max = 1 
	baby_size_max = 1 
	baby_damage_max = 1 
	baby_ultimate_cost = 500 
	baby_ultimate = 0 
	baby_ability = 0 

	puffin_cost = 200 
	puffin_count_cost = 100 
	puffin_density_cost = 30 
	puffin_size_cost = 30 
	puffin_damage_cost = 30 
	puffin_count = 0 
	puffin_density = 1 
	puffin_size = 1 
	puffin_damage = 1 
	puffin_density_max = 1 
	puffin_size_max = 1 
	puffin_damage_max = 1 
	puffin_ultimate_cost = 500 
	puffin_ultimate = 0 
	puffin_ability = 0 

	nimrod_cost = 100 
	nimrod_count_cost = 100 
	nimrod_density_cost = 30 
	nimrod_size_cost = 30 
	nimrod_damage_cost = 30 
	nimrod_count = 0 
	nimrod_density = 1 
	nimrod_size = 1 
	nimrod_damage = 1 
	nimrod_density_max = 1 
	nimrod_size_max = 1 
	nimrod_damage_max = 1 
	nimrod_ultimate_cost = 500 
	nimrod_ultimate = 0 

	emperor_cost = 300 
	emperor_count_cost = 100 
	emperor_density_cost = 30 
	emperor_size_cost = 30 
	emperor_damage_cost = 30 
	emperor_count = 0 
	emperor_density = 1 
	emperor_size = 1 
	emperor_damage = 1 
	emperor_density_max = 1 
	emperor_size_max = 1 
	emperor_damage_max = 1 
	emperor_ultimate_cost = 500 
	emperor_ultimate = 0 
