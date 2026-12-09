extends Node
@export var blue: PackedScene
@export var green: PackedScene
@export var lilac: PackedScene
@export var orange: PackedScene
@export var red: PackedScene
@export var honeypot: PackedScene
var enemy_manager_tween: Tween

func _ready():
	enemy_manager_tween = create_tween().set_loops()
	enemy_manager_tween.tween_callback(spawn.bind(blue)).set_delay(0.2)
	
func spawn(type: PackedScene):
	var new_enemy = type.instantiate()
	var new_position = Vector2(randf_range(0, 240), -16)
	new_enemy.position = new_position
	new_enemy.local_orbit_degrees = randf_range(0, 360)
	# TODO: target living flowers, then pyoro if there are none left
	new_enemy.initialise(Vector2(randf_range(64, 240-64), 160))
	add_child(new_enemy)
	#if Global.debug:
		#print ("spawn at", new_position)
