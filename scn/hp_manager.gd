extends Node
var flowers: Array
@export var flower: PackedScene
signal all_flowers_died
#@onready var flowerPath := NodePath("res://scn/flower.gd")

func _ready():
	var new_flower
	for i in range(4):
		print (i)
		new_flower = flower.instantiate()
		new_flower.initialise_position(-30 + -i * 40)
		new_flower.flower_died.connect(_on_flower_died) 
		add_child(new_flower)
		flowers.append(new_flower)
	print (flowers)


func _input(event):
	pass
func _on_flower_died(id):
	flowers.erase(id)
	print (flowers)
	
	if len(flowers) == 0:
		emit_signal("all_flowers_died")
	
