extends Node

#where all of the scene loading/unloading happens


func load_level_selection() -> void:
	get_tree().change_scene_to_file("res://level_selection.tscn")
	Gamestate.save_game()

func load_upgrades() -> void:
	get_tree().change_scene_to_file("res://upgrade_menu.tscn")

func load_basic_upgrades() -> void:
	get_tree().change_scene_to_file("res://BasicPenguinUpgrades.tscn")

func load_rock_upgrades() -> void:
	get_tree().change_scene_to_file("res://RockPenguinUpgrades.tscn")

func load_baby_upgrades() -> void:
	get_tree().change_scene_to_file("res://BabyPenguinUpgrades.tscn")

func load_puffin_upgrades() -> void:
	get_tree().change_scene_to_file("res://PuffinPenguinUpgrades.tscn")

func load_nimrod_upgrades() -> void:
	get_tree().change_scene_to_file("res://NimrodPenguinUpgrades.tscn")

func load_emperor_upgrades() -> void:
	get_tree().change_scene_to_file("res://EmperorPenguinUpgrades.tscn")

func load_level(level) -> void:
	Gamestate.save_game()
	if Gamestate.highest_level >= level:
		get_tree().change_scene_to_file("res://level_"+ str(level) +".tscn")
		Gamestate.current_level = level

func load_title() -> void:
	get_tree().change_scene_to_file("res://title_screen.tscn")
