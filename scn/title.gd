extends Control

var screen_size
var title_bg
var fade_bg
var in_timer
var out_timer
var in_tween
var out_tween
var fade_in_length
var fade_out_length
var isReady = 0

func _ready():
	screen_size = get_viewport_rect().size
	title_bg = get_node("Title")
	fade_bg = get_node("Black")
	in_timer = get_node("Fadein")
	out_timer = get_node("Fadeout")
	fade_in_length = in_timer.wait_time
	fade_out_length = out_timer.wait_time
	out_tween = create_tween()
	out_tween.tween_property(fade_bg, "color:a", 1, fade_out_length)
	out_tween.set_trans(Tween.TRANS_LINEAR)
	out_tween.pause()
	
	in_timer.start()
	in_tween = create_tween()
	in_tween.set_trans(Tween.TRANS_LINEAR)
	in_tween.tween_property(fade_bg, "color:a", 0, fade_in_length)

func _process(delta):
	if !Input.is_anything_pressed() and isReady == 1:
		isReady = 2

	if Input.is_anything_pressed() and isReady == 2:
		if !(Input.is_action_pressed("TTE_Exit")):
			out_timer.start()
			out_tween.play()
			




func _on_fadeout_timeout():
	Global.load_scene("res://scn/game_scene.tscn")




func _on_fadein_timeout():
	isReady = 1
