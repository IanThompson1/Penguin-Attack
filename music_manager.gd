extends Node

@onready var player = AudioStreamPlayer.new()

func _ready():
	add_child(player)
	player.stream = load("res://sounds/Penguin Game_1.wav")
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	player.volume_db = -10
	player.finished.connect(_on_finished)
	player.play()

func _on_finished():
	player.play()
