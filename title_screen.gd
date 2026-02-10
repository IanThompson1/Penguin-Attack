extends Node2D


func _on_button_pressed() -> void:
	Gamestate.load_game()
	if !Gamestate.tutorial_finished and Gamestate.tutorial_step == 0:
		Loader.load_level(1)
	else:
		Loader.load_level_selection()

func _ready() -> void:
	$Message.hide()
	if Gamestate.sound:
		$Sound.text = "Mute"
	else:
		$Sound.text = "Unmute"

func _on_clear_pressed() -> void:
	$Message.show()

func _on_no_pressed() -> void:
	$Message.hide()

func _on_yes_pressed() -> void:
	$Message.hide()
	Gamestate.clear_data()

func _on_sound_pressed() -> void:
	if Gamestate.sound:
		Gamestate.sound = false
	else:
		Gamestate.sound = true
		
	if Gamestate.sound:
		$Sound.text = "Mute"
		#$AudioStreamPlayer2D.stream_paused = false
		MusicManager.player.volume_db = -10
	else:
		$Sound.text = "Unmute"
		#$AudioStreamPlayer2D.stream_paused = true
		MusicManager.player.volume_db = -100
	Gamestate.save_game()
