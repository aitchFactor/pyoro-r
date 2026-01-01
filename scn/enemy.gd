extends Node2D

var global_node: Node2D
var local_node: Node2D
var global_tween: Tween
var local_tween: Tween
@onready var local_orbit_distance: float = 8
@onready var local_orbit_degrees: float = 0

# Move towards and through a target in a spiral motion. 

func _moveGlobal(target:Vector2, speed:float = 8):
	var distance = (target - global_node.position).length()
	print ("distance:", distance)
	var duration = distance / speed
	print ("duration:", duration)
	global_tween = create_tween()
	global_tween.tween_method(_set_global_position, global_node.position, target, duration)

func _moveLocal():
	local_tween = create_tween()
	local_tween.tween_method(_set_local_orbit, 0, 360, 1)
	local_tween.set_loops()

func _ready():
	global_node = get_node(".")
	local_node = get_node("Local Offset")
	_moveLocal()
	_moveGlobal(Vector2(240, 160), 12)

func _set_global_position(position: Vector2):
	global_node.position = Vector2(round(position.x), round(position.y))

func _set_local_orbit(rotation_degrees: float):
	var rotation_rad = deg_to_rad(rotation_degrees)
	var new_position = local_orbit_distance * Vector2(cos(rotation_rad), sin(rotation_rad))
	new_position = Vector2(round(new_position.x), round(new_position.y))
	local_node.position = new_position
