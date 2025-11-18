extends Node2D

@export var pointer_distance = 60
var pointer: Node2D
var origin: Vector2

func _ready():
	pass
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	pointer = get_node("Pointer")
	origin = get_global_transform().get_origin()
	print (origin)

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

func _debugSetPointer(inputPosition: Vector2):
	pointer.position = inputPosition

func _snap():
	pass
