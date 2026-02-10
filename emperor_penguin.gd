extends RigidBody2D

var damage = 1
var size = 1

func _ready() -> void:
	if Gamestate.emperor_size > 4:
		size = 2
	if Gamestate.emperor_size > 7:
		size = 3
	$AnimatedSprite2D.play("slide")
	freeze = true
	var scale = .5 + (Gamestate.emperor_size*.15)
	$AnimatedSprite2D.scale = Vector2(scale/2, scale/2)
	$CollisionShape2D.scale = Vector2(scale, scale)
	damage = (Gamestate.emperor_damage+1) * ((Gamestate.emperor_ultimate*2)+1)
	mass = (.5 + (Gamestate.emperor_density*.5)) * ((Gamestate.emperor_ultimate*2)+1)

func _on_temp_kill_timeout() -> void:
	queue_free()

func launch_animation() -> void:
	$AnimatedSprite2D.play("fly")


func _on_check_death_timeout() -> void:
	if position.y > 650:
		queue_free()
