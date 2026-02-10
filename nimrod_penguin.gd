extends RigidBody2D

var damage = 1
var size = 1
var scal = 1

func _ready() -> void:
	if Gamestate.nimrod_size > 4:
		size = 2
	if Gamestate.nimrod_size > 7:
		size = 3
	$AnimatedSprite2D.play("slide")
	freeze = true
	scal = .5 + (Gamestate.nimrod_size*.1)
	$AnimatedSprite2D.scale = Vector2(scal/2, scal/2)
	$CollisionShape2D.scale = Vector2(scal, scal)
	damage = Gamestate.nimrod_damage+1
	mass = .5 + (Gamestate.nimrod_density*.5)
	
	if Gamestate.nimrod_ultimate == 1:
		physics_material_override.bounce = .3

func _on_temp_kill_timeout() -> void:
	queue_free()

func fun_spin() -> void:
	if Gamestate.nimrod_ultimate == 1:
		await get_tree().create_timer(0.05).timeout
		apply_impulse(Vector2(0, -300*scal*mass), Vector2(-20*scal,0))
		apply_impulse(Vector2(0, 300*scal*mass), Vector2(20*scal,0))

func launch_animation() -> void:
	$AnimatedSprite2D.play("fly")

func _on_check_death_timeout() -> void:
	if position.y > 650:
		queue_free()
