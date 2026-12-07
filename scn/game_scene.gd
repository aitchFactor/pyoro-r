extends Node2D
var game_over = 0

@onready var pyoro := $"Pyoro"

func _process(delta):
	if game_over == 1:
		# input gate; wait for any pressed buttons to be unpressed
		if !Input.is_anything_pressed():
			game_over = 2

	if game_over == 2:
		if Input.is_anything_pressed():
			_on_game_end()
 
func _on_game_end():
	# This is for when the player has pressed a button following the "GAME OVER" text appearing.
	Global.load_scene("res://scn/title.tscn")



func execute_game_over():
	print ("game scene: game over!")
	if game_over:
		return
	game_over = 1
	pyoro.die()
	
func _on_hp_manager_all_flowers_died():
	execute_game_over()	
