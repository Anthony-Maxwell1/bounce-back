extends Sprite3D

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

var platform: int = 2
var platform_split: int
var target_x: float
var split_target_x: float
var split = null
var bounces: int = -1
var running: bool = true

@onready var right_texture = load('res://assets/temp/daven-right-half.png')
@onready var left_texture = load('res://assets/temp/daven-left-half.png')
@onready var full_texture = load('res://assets/temp/daven.png')

func _ready() -> void:
	split = duplicate()
	split.set_script(null)
	split.texture = texture
	split.visible = false
	split.get_children()[0].queue_free()
	get_parent().add_child.call_deferred(split)
	target_x = position.x
	pass

func _process(delta: float) -> void:
	time_in_bounce += delta
	if time_in_bounce >= bounce_air_time and running:
		bounces += 1
		if bounces >= platform_template.level.size():
			print("win")
			running = false
			return
		if platform_template.level[bounces][platform] == 0:
			running = false
			print("lose")
		else:
			time_in_bounce -= bounce_air_time
		
		for i in platform_template.level[bounces].size():
			if platform_template.level[bounces][i] == 1:
				if not (platform == i or platform_split == i):
					print("lose")
					running = false
	position.y = starting_y + (launch_speed * sin(deg_to_rad(launch_angle)) * time_in_bounce) - (0.5 * gravity * time_in_bounce * time_in_bounce)
	position.z -= (z_step_size / bounce_air_time) * delta
	split.position.y = starting_y + (launch_speed * sin(deg_to_rad(launch_angle)) * time_in_bounce) - (0.5 * gravity * time_in_bounce * time_in_bounce)
	split.position.z -= (z_step_size / bounce_air_time) * delta

func _physics_process(delta: float) -> void:
	position.x = lerp(position.x, target_x, 1.0 - exp(-smooth_speed * delta))
	split.position.x = lerp(split.position.x, split_target_x, 1.0 - exp(-smooth_speed * delta))

func _unhandled_input(event: InputEvent) -> void:
	if not running: return
	if event.is_action_pressed("move_left") and platform > 0:
		platform -= 1
		target_x -= platform_template.x_step_size
	elif event.is_action_pressed("move_right") and platform < platform_template.platforms_per_step - 1:
		platform += 1
		target_x += platform_template.x_step_size
	if event.is_action_pressed("move_left_secondary") and platform_split > 0 and split.visible:
		platform_split -= 1
		split_target_x -= platform_template.x_step_size
	elif event.is_action_pressed("move_right_secondary") and platform_split < platform_template.platforms_per_step - 1 and split.visible:
		platform_split += 1
		split_target_x += platform_template.x_step_size
	if event.is_action_pressed("split"):
		if not split.visible:
			split_target_x = target_x
			split.position.x = position.x
			platform_split = platform
		split.visible = true
		texture = left_texture
	elif event.is_action_pressed("join"):
		split.visible = false
		platform_split = platform
		texture = full_texture
