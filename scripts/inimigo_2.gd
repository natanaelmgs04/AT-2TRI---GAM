extends CharacterBody2D
## Inimigo voador (águia) da fase.

const SPEED: float = 70.0
const VERTICAL_AMPLITUDE: float = 12.0
const VERTICAL_SPEED: float = 2.0

@export var min_x: float = 0.0
@export var max_x: float = 1280.0
@export var min_y: float = 0.0
@export var max_y: float = 272.0

var direction: int = 1
var time_alive: float = 0.0

@onready var ray_right: RayCast2D = $RayRight
@onready var ray_left: RayCast2D = $RayLeft
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	time_alive += delta

	if direction > 0 and (ray_right.is_colliding() or position.x >= max_x):
		direction = -1
	elif direction < 0 and (ray_left.is_colliding() or position.x <= min_x):
		direction = 1

	sprite.flip_h = direction > 0
	velocity.x = direction * SPEED
	velocity.y = cos(time_alive * VERTICAL_SPEED) * VERTICAL_AMPLITUDE
	move_and_slide()

	position.x = clamp(position.x, min_x, max_x)
	position.y = clamp(position.y, min_y, max_y)


func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.reset()
		get_tree().reload_current_scene()
