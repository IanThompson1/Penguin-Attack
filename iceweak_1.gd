extends RigidBody2D

var maxHealth = 600
var health
var start = 0
var fish = Gamestate.ice_value
var damage = 1
var sound = 0

func _ready() -> void:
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
				$Sprite.texture = load("res://art/ice/weakIce2.png")
			elif health > maxHealth/4:
				$Sprite.texture = load("res://art/ice/weakIce3.png")
			if health <= 0:
				Gamestate.fish += fish
				get_parent().play_sound("ice")
				queue_free()


func _on_timer_timeout() -> void:
	start = 1
