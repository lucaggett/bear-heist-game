extends Camera3D


@export var speed = 3
var velocity: Vector2

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed

func _physics_process(delta):
	get_input()
	position += delta * Vector3(velocity.x, 0, velocity.y)
