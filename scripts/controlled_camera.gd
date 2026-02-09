class_name ControlledCamera extends Camera3D

@export var speed := 4.5
@export var sensitivity := 0.007

var pitch := 0.0
var yaw := 0.0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _process(delta: float) -> void:
	var velocity := basis * Vector3(
		Input.get_axis("left", "right"), 
		Input.get_axis("down", "up"), 
		Input.get_axis("forward", "back")
	).normalized() * speed
	if velocity.length_squared() > 0.0:
		position += velocity * delta
	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			yaw += event.relative.x * sensitivity
			pitch = clampf(pitch + event.relative.y * sensitivity, -PI/2, PI/2)
			quaternion = Quaternion(Vector3.UP, -yaw) * Quaternion(Vector3.LEFT, pitch)
	elif event is InputEventMouseButton:
		if event.is_pressed():
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			
