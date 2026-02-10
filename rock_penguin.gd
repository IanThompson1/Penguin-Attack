extends RigidBody2D

var damage = 1
var size = 1

func _ready() -> void:
	if Gamestate.rock_size > 4:
		size = 2
	if Gamestate.rock_size > 7:
		size = 3
	$AnimatedSprite2D.play("slide")
	freeze = true
	var scale = .5 + (Gamestate.rock_size*.1)
	$AnimatedSprite2D.scale = Vector2(scale/2, scale/2)
	$CollisionShape2D.scale = Vector2(scale, scale)
	#constant_force.x = 500*Gamestate.rock_ultimate
	damage = Gamestate.rock_damage+1
	mass = .5 + (Gamestate.rock_density*.5)

func _on_temp_kill_timeout() -> void:
	queue_free()

func launch_animation() -> void:
	$AnimatedSprite2D.play("fly")

func _on_check_death_timeout() -> void:
	if position.y > 650:
		queue_free()
