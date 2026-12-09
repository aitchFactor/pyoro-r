extends Node2D

var global_node: Node2D
var local_node: Node2D
var global_tween: Tween
var local_tween: Tween
var target: Vector2
var hitbox: Area2D
var hurtbox: Area2D
signal enemy_died(id: Node)
signal killed_flower(id: Node)
@export var local_orbit_distance: float = 16
@export var local_orbit_degrees: float = 0
@onready var kill_zone = 192
# Move towards and through a target in a spiral motion. 

# All enemies have a target, a score payout, a starting location, and die to the same killbox at the bottom of the screen.

func _process(_delta):

	if local_node.global_position.y >= kill_zone:
		die()
		# TODO: don't add to score/spawn particles

func _ready():
	global_node = get_node(".")
	local_node = get_node("Local Offset")
	hitbox = get_node("Local Offset/Hitbox")
	hurtbox = get_node("Local Offset/Hurtbox")

func initialise(input_target: Vector2):
	# extrapolate target to horizon line
	_ready()
	target = (input_target - position).normalized() * 500.0 + position
	move_local()
	move_global(target, 16)
	 

func move_global(target:Vector2, speed:float = 8):
	var distance = (target - global_node.position).length()
	var duration = distance / speed
	global_tween = create_tween()
	global_tween.tween_method(_set_global_position, global_node.position, target, duration)

func move_local():
	local_tween = create_tween()
	local_tween.tween_method(_set_local_orbit, local_orbit_degrees, local_orbit_degrees + 360, 2)
	local_tween.set_loops()



func _set_global_position(position: Vector2):
	global_node.position = Vector2(round(position.x), round(position.y))

func _set_local_orbit(rotation_degrees: float):
	var rotation_rad = deg_to_rad(rotation_degrees)
	var new_position = local_orbit_distance * Vector2(cos(rotation_rad), sin(rotation_rad))
	new_position = Vector2(round(new_position.x), round(new_position.y))
	local_node.position = new_position

func die():
	queue_free()
	# TODO: emit particles/extra enemies 

# TODO: I forgot how this works, but it seems anything that triggers this kills this enemy.
func _on_hurtbox_area_entered(area):
	if area == hitbox:
		return
	die()
	
func _on_hitbox_area_entered(area):
	if area == hurtbox:
		return
		
	var owner = area.owner
	print ("owner ", owner)
	# https://www.gdquest.com/library/hitbox_hurtbox_godot4/
	if area != null and owner.has_method("die"):
		print ("kill", owner)
		owner.die()
