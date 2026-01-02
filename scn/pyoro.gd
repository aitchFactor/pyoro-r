extends Node2D
@onready var origin: Vector2

@onready var pointer 	:= $Pointer
@export var pointer_distance = 40

@onready var beak 		:= $"Beak Parent"
@onready var beak_raycast: Area2D = $"Beak Parent/Hitbox"
@onready var beak_timer := $"Beak Parent/Beak/VisibleTimer"
var beak_tween: Tween
var beak_scale: Vector2
var beak_offset: float


func _ready():
	beak_scale = beak.scale
	beak_offset = beak.position.y
	if Global.debug == false:
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	position = Global.planet_centre - Vector2(0, Global.planet_radius)
	origin = get_global_transform().get_origin()
	print (beak_offset)



func _input(event):
	if event is InputEventMouseMotion:
		var mouse_pos = get_global_mouse_position()
		var origin_to_mouse = mouse_pos - origin
		_set_pointer(origin_to_mouse)
		#_debug_set_pointer(mouse_pos - origin)
	elif event.is_action_pressed("Pause"):
		print ("pause not implemented")
	elif event.is_action_pressed("Snap"):
		_snap()


func _set_pointer(input_vector: Vector2):
	var angle = input_vector.angle()
	var pointer_position = (pointer_distance * input_vector.normalized() 
							+ Vector2(0, beak_offset))
	pointer.position = pointer_position
	pointer.rotation = angle
	
	# beak moves with mouse even when not visible
	# TODO: when beak is positioned properly, make sure the pointer still aligns with it
	beak.rotation = angle

func _debug_set_pointer(inputPosition: Vector2):
	pointer.position = inputPosition

func _snap():
	# TODO: make beak the same object as pointer, as it is in the original
	if beak_tween:
		beak_tween.kill()
	beak_tween = create_tween()
	
	var active_time = 1.0/60.0
	var outro_time = 8.0/60.0
	
	pointer.visible = false
	beak_raycast.monitorable = true
	beak.scale = beak_scale
	beak.visible = true
	
	# Disable hitbox
	beak_tween.tween_callback(func(): beak_raycast.monitorable = false).set_delay(active_time)
	# Shrink beak
	beak_tween.tween_property(beak, "scale:x", beak_scale.x/8.0, outro_time).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	# Finish up
	beak_tween.tween_callback(func(): 
		beak.visible = false
		pointer.visible = true
		# TODO: send signal
		)
