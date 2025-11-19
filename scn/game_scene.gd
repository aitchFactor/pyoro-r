extends Node2D
var game_over = false


func _process(delta):
	if game_over:
		if Input.is_anything_pressed():
			_on_game_end()
 
func _on_game_end():
	# This is for when the player has pressed a button following the "GAME OVER" text appearing.
	Global.LoadScene("res://scn/title.tscn")
