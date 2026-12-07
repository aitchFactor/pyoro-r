extends Node2D

@onready var flower_material := load("res://scn/flower.gdshader")
var flower_petals: Sprite2D
var flower_tween: Tween
var speed := 0.5
var alive := true
var bool_touching_mouse := false
signal flower_died(id: Node)

func _ready():
	flower_petals = get_node("Petals")
	run_alive()

func initialise_position(position_degrees: float = 40.0):
	print (position_degrees)
	var position_radians = deg_to_rad(position_degrees)
	var unit_vector = Vector2(cos(position_radians), sin(position_radians))
	position = unit_vector * Global.planet_radius + Global.planet_centre
	position = round(position)
	print (position)
	
	# TODO: set flower graphic

func run_alive():
	# TODO: make flowers start on different phases.
	flower_tween = create_tween()
	flower_tween.set_ease(Tween.EASE_IN_OUT).set_loops().set_trans(Tween.TRANS_SINE)
	flower_tween.tween_property(flower_petals, "rotation_degrees", 90, speed)
	flower_tween.tween_property(flower_petals, "rotation_degrees", 0, speed)

func run_dead():
	# TODO: change shader to greyscale
	# TODO: play death scribbles
	if flower_tween:
		flower_tween.kill()
	
	flower_tween = create_tween()
	flower_tween.set_loops().set_trans(Tween.TRANS_LINEAR)
	flower_tween.tween_property(flower_petals, "rotation_degrees", 0, 0)
	flower_tween.tween_property(flower_petals, "rotation_degrees", 360.0, speed * 4)
	
func die():
	if not alive:
		return
	alive = false
	print (position, "has died")
	emit_signal("flower_died", self)
	run_dead()

func _unhandled_input(event):
	if event.is_action_pressed("Debug_KillAtPointer") and Global.debug:
		if bool_touching_mouse:
			die()

func _on_area_2d_mouse_entered():
	bool_touching_mouse = true


func _on_area_2d_mouse_exited():
	bool_touching_mouse = false	
