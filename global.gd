extends Node

@onready var screen_size := get_viewport().get_visible_rect().size
@onready var screen_centre := screen_size / 2
@export var planet_height = 168
@onready var planet_centre := Vector2(screen_centre.x, planet_height)
@onready var planet_radius := 48
@export var debug = true

func load_scene(path):
	get_tree().change_scene_to_file(path)
