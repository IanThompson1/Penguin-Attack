extends RigidBody2D

var damage = 1
var size = 1
var dot = preload("res://dot.tscn")

func _ready() -> void:
	if Gamestate.basic_size > 4:
		size = 2
	if Gamestate.basic_size > 7:
		size = 3
	$AnimatedSprite2D.play("slide")
	freeze = true
	var scale = .5 + (Gamestate.basic_size*.1)
	$AnimatedSprite2D.scale = Vector2(scale/2, scale/2)
	$CollisionShape2D.scale = Vector2(scale, scale)
	damage = Gamestate.basic_damage + 1
	mass = .5 + (Gamestate.basic_density*.5)

func _on_temp_kill_timeout() -> void:
	queue_free()

func _on_check_death_timeout() -> void:
	if position.y > 650:
		queue_free()

func launch_animation() -> void:
	$AnimatedSprite2D.play("fly")

func _on_tracer_timeout() -> void:
	$TracerDot.stop()

func _on_tracer_dot_timeout() -> void:
	var dots = dot.instantiate()
	dots.global_position = $CollisionShape2D.global_position
	get_parent().add_child(dots)
