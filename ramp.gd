extends StaticBody2D

#@onready var follower: PathFollow2D = $Path2D/PathFollow2Ds
var dot = preload("res://dot.tscn")

var moving = 0
var speed = 250
var momentum = 0
var body
var path

func _ready() -> void:
	_on_ramp_adjust_value_changed(Gamestate.ramp_angle)

func shoot(bod) -> void:
	body = bod
	if body.size == 1:
		path = $RampPath1/RampPathFollow
	elif body.size == 2:
		path = $RampPath2/RampPathFollow
	else:
		path = $RampPath3/RampPathFollow
	body.freeze = true
	body.linear_velocity = Vector2.ZERO
	body.angular_velocity = 0.0
	path.progress = 0
	path.progress_ratio = 0
	moving = 1
	momentum = 0

func _process(delta: float) -> void:
	if moving == 1:
		path.progress += speed * delta + momentum
		momentum += Gamestate.ramp_speed*.05
		body.global_position = path.global_position
		body.global_rotation = path.rotation+(PI/2)
		if path.progress_ratio >= 0.98:
			body.freeze = false
			moving = 0
			body.launch_animation()
			get_parent().air()

func _on_ramp_adjust_value_changed(value: float) -> void:
	Gamestate.ramp_angle = int(value)
	$rampAdjust.value = Gamestate.ramp_angle
	var rampimg = "res://art/ramps/ramp"+str(int(19-value))+".png"
	$ramp.texture = load(rampimg)
	get_parent().get_node("Ramp/RampPath1").curve.set_point_position(6, Vector2(300, 430-(5*value)))
	get_parent().get_node("Ramp/RampPath2").curve.set_point_position(6, Vector2(300, 430-(5*value)))
	get_parent().get_node("Ramp/RampPath3").curve.set_point_position(6, Vector2(300, 430-(5*value)))

func start_trace() -> void:
	$Tracer.start()
	$TracerDot.start()
	var dots = get_parent().get_tree().get_nodes_in_group("dots")
	for do in dots:
		do.queue_free()

func _on_tracer_timeout() -> void:
	$TracerDot.stop()

func _on_tracer_dot_timeout() -> void:
	if body != null:
		var dots = dot.instantiate()
		dots.global_position = body.global_position
		get_parent().add_child(dots)
	else:
		get_parent()._on_next_shot_timeout()
