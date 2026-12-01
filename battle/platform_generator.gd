extends MeshInstance3D

#@export var level: Array[Array] = [[0,0,1,0,0],
					 #[1,0,0,0,0],
					 #[0,0,0,1,0],
					 #[0,1,0,1,0],
					 #[0,0,0,0,0]]

@onready var player: Sprite3D = $Sprite3D

@export var level: Array[Dictionary] = [
	{ "beats": 7 },
	{ "beats": 2.5 },
	{ "beats": 1.5 },
	{ "beats": 0.5 },
	{ "beats": 2.0 },
	{ "beats": 2.0 },
	{ "beats": 1.0 },
	{ "beats": 1.0 },
	{ "beats": 0.5 }, 
	{ "beats": 1.0 }, 
	{ "beats": 1.0 }, 
	{ "beats": 1.5 }, 
	{ "beats": 0.5 }, 
	{ "beats": 1.0 }, 
	{ "beats": 1.0 }, 
	{ "beats": 1.5 },
	{ "beats": 0.5 },
	{ "beats": 1.0 },
	{ "beats": 1.0 },
	{ "beats": 1.5 },
	{ "beats": 0.5 },
	{ "beats": 1.0 },
	{ "beats": 0.5 },
	{ "beats": 0.5 },
	{ "beats": 1.5 },
	{ "beats": 1.0 },
	{ "beats": 1.0 },
	{ "beats": 0.5 },
	{ "beats": 0.5 },
	{ "beats": 1.0 },
	{ "beats": 1.0 },
	{ "beats": 1.0 },
	{ "beats": 2.0 },
	{ "beats": 1.0 },
	{ "beats": 0.5 },
	{ "beats": 0.5 },
	{ "beats": 1.0 },
	{ "beats": 1.0 },
	{ "beats": 0.5 },
	{ "beats": 0.5 },
	{ "beats": 1.0 },
	{ "beats": 2.0 },
]

@export var platforms_landed: Array[Array] = [
	[]
]

#
#@export var platforms_per_step: float = 5
#@export var z_step_size: float = 5
#@export var x_step_size: float = 2.5

@export var bpm: float = 120.0
@export var z_speed_per_beat: float = 5.0
@export var x_step_size: float = 2.5
@export var platforms_per_step: int = 5
@export var length: int = 20

#func _ready() -> void:
	#for step in level:
		#for platform in step:
			#if platform == 1:
				#var clone = duplicate()
				#clone.visible = true
				#clone.set_script(null)
				#get_parent().add_child.call_deferred(clone)
			#position.x += x_step_size
		#position.z -= z_step_size
		#position.x -= x_step_size * platforms_per_step

var start_x: float
var start_z: float

func init() -> void:
	for step in level:
		position.z -= z_speed_per_beat * step["beats"]
		position.x = start_x
		
		for platform in platforms_per_step:
			#if platform == 1:
			var clone = duplicate()
			clone.visible = true
			clone.set_script(null)
			add_child.call_deferred(clone)
			position.x += x_step_size
	visible = false

func attack():
	position.x = start_x
	position.z = start_z
	for a in get_children():
		remove_child(a)
	visible = true
	init()

func defence():
	visible = true
	for step in level.size():
		position.z -= z_speed_per_beat * level[step]["beats"]
		position.x = start_x
		
		for platform in platforms_landed[step]:
			if platform == 1:
				var clone: MeshInstance3D = duplicate()
				clone.visible = true
				clone.set_script(null)
				add_child.call_deferred(clone)
				position.x += x_step_size
				var material = StandardMaterial3D.new()
				material.albedo_color = Color.RED
				clone.material_override = material
	visible = false

func _ready() -> void:
	start_x = position.x
	start_z = position.z
	init()

func _process(delta: float) -> void:
	pass
