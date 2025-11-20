extends Node2D
@onready var origin: Vector2

@onready var pointer 	:= $Pointer
@export var pointer_distance = 40

@onready var beak 		:= $Beak
@onready var beakRayCast := $Beak/RayCast
@onready var beakTimer := $Beak/VisibleTimer
var beakTween: Tween
var beakScale: Vector2


func _ready():
	origin = get_global_transform().get_origin()
	beakScale = beak.scale
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	



func _input(event):
	if event is InputEventMouseMotion:
		var mousePos = get_global_mouse_position()
		var originToMouse = mousePos - origin
		_setPointer(originToMouse)
		#_debugSetPointer(mousePos - origin)
	elif event.is_action_pressed("Pause"):
		print ("pause not implemented")
	elif event.is_action_pressed("Snap"):
		_snap()


func _setPointer(inputVector: Vector2):
	var angle = inputVector.angle()
	var pointerPosition = pointer_distance * inputVector.normalized()
	pointer.position = pointerPosition
	pointer.rotation = angle
	
	# beak moves with mouse even when not visible
	# TODO: when beak is positioned properly, make sure the pointer still aligns with it
	beak.rotation = angle

func _debugSetPointer(inputPosition: Vector2):
	pointer.position = inputPosition

func _snap():
	# TODO: make beak the same object as pointer, as it is in the original
	if beakTween:
		beakTween.kill()
	beakTween = create_tween()
	
	var activeTime = 1.0/60.0
	var outroTime = 8.0/60.0
	
	pointer.visible = false
	beakRayCast.enabled = true
	beak.scale = beakScale
	beak.visible = true
	
	# Disable hitbox
	beakTween.tween_callback(func(): beakRayCast.enabled = false).set_delay(activeTime)
	# Shrink beak
	beakTween.tween_property(beak, "scale:x", beakScale.x/8.0, outroTime).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	# Finish up
	beakTween.tween_callback(func(): 
		beak.visible = false
		pointer.visible = true
		# TODO: send signal
		)
