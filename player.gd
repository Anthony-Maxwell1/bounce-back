extends MeshInstance3D

@export var z_step_size: float = 5
@export var launch_angle: float = 50
@export var gravity: float = 4
@export var bounce_air_time: float = 1.5
@export var smooth_speed: float = 12.0
@onready var platform_template = $"../PlatformTemplate"

# y = starting y + launch speed * sin(launch angle) * time - 1/2 * gravity * time^2
# therefore
# y - starting y = launch speed * sin(launch angle) * time - 1/2 * gravity * time^2
# (y - starting y) / time = launch speed * sin(launch angle) - 1/2 * gravity * time
# (0 - 0) / 0 = ...
# launch speed * sin(launch angle) - 1/2 * gravity * time = 0
# launch speed = (1/2 * gravity * time) / sin(launch angle)
var launch_speed: float = gravity * bounce_air_time / 2 / sin(deg_to_rad(launch_angle))

var time_in_bounce: float = 0.0
var starting_y: float = 0.0

var platform: int
var target_x: float

func _ready() -> void:
	target_x = position.x
	platform = floor(platform_template.platforms_per_step / 2) # todo make work with even numbers
	pass

func _process(delta: float) -> void:
	time_in_bounce += delta
	if time_in_bounce >= bounce_air_time:
		time_in_bounce -= bounce_air_time
	position.y = starting_y + (launch_speed * sin(deg_to_rad(launch_angle)) * time_in_bounce) - (0.5 * gravity * time_in_bounce * time_in_bounce)
	position.z -= (z_step_size / bounce_air_time) * delta

func _physics_process(delta: float) -> void:
	position.x = lerp(position.x, target_x, 1.0 - exp(-smooth_speed * delta))

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("move_left") and platform > 0:
		platform -= 1
		target_x -= platform_template.x_step_size
	elif event.is_action_pressed("move_right") and platform < platform_template.platforms_per_step:
		platform += 1
		target_x += platform_template.x_step_size
