extends RigidBody2D

var maxHealth = 1200
var health
var start = 0
var fish = Gamestate.big_golem_value
var damage = 1

func _ready() -> void:
	$AnimatedSprite2D.play("sit")
	health = maxHealth

func _on_body_entered(body: Node) -> void:
	if start == 0:
		return
	if is_instance_valid(body):
		if body is RigidBody2D or body is StaticBody2D:
			var hurt = 0
			if body is RigidBody2D:
				hurt = body.linear_velocity.length()
				damage = body.damage
			if body is StaticBody2D:
				hurt = linear_velocity.length()
				damage = 1
			#print(damage)
			health -= hurt*damage
			if health > maxHealth/2:
				$AnimatedSprite2D.play("hurt")
			elif health > maxHealth/4:
				$AnimatedSprite2D.play("hurt2")
			if health <= 0:
				if get_tree().get_nodes_in_group("basic").size() > 0 and Gamestate.basic_ultimate == 1:
					Gamestate.ouroboros = 1
				Gamestate.fish += fish
				queue_free()


func _on_timer_timeout() -> void:
	start = 1


func _on_check_death_timeout() -> void:
	if position.y > 650:
		if get_tree().get_nodes_in_group("basic").size() > 0 and Gamestate.basic_ultimate == 1:
			Gamestate.ouroboros = 1
		Gamestate.fish += fish
		queue_free()
