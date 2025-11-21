extends Node2D

@onready var flower_material := load("res://scn/flower.gdshader")
var flower_tween: Tween
var speed := 0.5
var alive := true

func _ready():
	_init(30.0)
	run_dead()

func _init(position_degrees: float = 40.0):
	var position_radians = rad_to_deg(position_degrees)
	var unit_vector = Vector2(cos(position_radians), sin(position_radians))
	position = unit_vector * Global.planet_radius + Global.planet_centre
	print (position)
	# TODO: set flower graphic

func run_alive():
	# TODO: make flowers start on different phases.
	flower_tween = create_tween()
	flower_tween.set_ease(Tween.EASE_IN_OUT).set_loops().set_trans(Tween.TRANS_SINE)
	flower_tween.tween_property(self, "rotation_degrees", 90, speed)
	flower_tween.tween_property(self, "rotation_degrees", 0, speed)

func run_dead():
	# TODO: change shader to greyscale
	# TODO: play death scribbles
	if flower_tween:
		flower_tween.kill()
	
	flower_tween = create_tween()
	flower_tween.set_loops().set_trans(Tween.TRANS_LINEAR)
	flower_tween.tween_property(self, "rotation_degrees", 0, 0)
	flower_tween.tween_property(self, "rotation_degrees", 360.0, speed * 4)
