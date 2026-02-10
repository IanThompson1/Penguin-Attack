extends RigidBody2D
# less density, three of them
var damage = 1
var size = 1

func _ready() -> void:
	if Gamestate.baby_size > 4:
		size = 2
	if Gamestate.baby_size > 7:
		size = 3
	$AnimatedSprite2D.play("slide")
	freeze = true
	var scale = .3 + (Gamestate.baby_size*.05)
	$AnimatedSprite2D.scale = Vector2(scale/2, scale/2)
	$CollisionShape2D.scale = Vector2(scale, scale)
	damage = Gamestate.baby_damage*.5 + .5
	mass = .3 + (Gamestate.baby_density*.3)

func _on_temp_kill_timeout() -> void:
	queue_free()
	
func _on_check_death_timeout() -> void:
	if position.y > 650:
		queue_free()

func launch_animation() -> void:
	$AnimatedSprite2D.play("fly")
