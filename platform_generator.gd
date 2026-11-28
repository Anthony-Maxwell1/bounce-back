extends MeshInstance3D

#@export var level: Array[Array] = [[0,0,1,0,0],
					 #[1,0,0,0,0],
					 #[0,0,0,1,0],
					 #[0,1,0,1,0],
					 #[0,0,0,0,0]]

@export var level: Array[Dictionary] = [
	{ "beats": 7, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 2.5, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 1.5, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 0.5, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 2.0, "lanes": [0, 1, 0, 1, 0] },
	{ "beats": 2.0, "lanes": [0, 0, 0, 1, 0] },
	{ "beats": 1.0, "lanes": [0, 0, 1, 0, 1] },
	{ "beats": 1.0, "lanes": [0, 0, 0, 1, 0] },
	{ "beats": 0.5, "lanes": [0, 0, 1, 0, 0] }, 
	{ "beats": 1.0, "lanes": [0, 1, 0, 0, 0] }, 
	{ "beats": 1.0, "lanes": [0, 1, 0, 1, 0] }, 
	{ "beats": 1.5, "lanes": [0, 0, 1, 0, 0] }, 
	{ "beats": 0.5, "lanes": [0, 0, 0, 1, 0] }, 
	{ "beats": 1.0, "lanes": [0, 0, 0, 0, 1] }, 
	{ "beats": 1.0, "lanes": [0, 0, 1, 0, 1] }, 
	{ "beats": 1.5, "lanes": [0, 0, 0, 1, 0] },
	{ "beats": 0.5, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 1.0, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 1.0, "lanes": [1, 0, 1, 0, 0] },
	{ "beats": 1.5, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 0.5, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 1.0, "lanes": [0, 0, 0, 1, 0] },
	{ "beats": 0.5, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 0.5, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 1.5, "lanes": [0, 1, 0, 1, 0] },
	{ "beats": 1.0, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 1.0, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 0.5, "lanes": [1, 0, 0, 0, 0] },
	{ "beats": 0.5, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 1.0, "lanes": [0, 1, 0, 1, 0] },
	{ "beats": 1.0, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 1.0, "lanes": [0, 0, 0, 1, 0] },
	{ "beats": 2.0, "lanes": [0, 0, 1, 0, 1] },
	{ "beats": 1.0, "lanes": [0, 0, 0, 1, 0] },
	{ "beats": 0.5, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 0.5, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 1.0, "lanes": [1, 0, 1, 0, 0] },
	{ "beats": 1.0, "lanes": [0, 1, 0, 0, 0] },
	{ "beats": 0.5, "lanes": [0, 0, 1, 0, 0] },
	{ "beats": 0.5, "lanes": [0, 0, 0, 1, 0] },
	{ "beats": 1.0, "lanes": [0, 0, 0, 0, 1] },
	{ "beats": 2.0, "lanes": [0, 1, 0, 1, 0] },
]

#
#@export var platforms_per_step: float = 5
#@export var z_step_size: float = 5
#@export var x_step_size: float = 2.5

@export var bpm: float = 120.0
@export var z_speed_per_beat: float = 5.0
@export var x_step_size: float = 2.5
@export var platforms_per_step: int = 5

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

func _ready() -> void:
	var start_x = position.x
	for step in level:
		position.z -= z_speed_per_beat * step["beats"]
		position.x = start_x
		
		for platform in step["lanes"]:
			if platform == 1:
				var clone = duplicate()
				clone.visible = true
				clone.set_script(null)
				get_parent().add_child.call_deferred(clone)
			position.x += x_step_size
	visible = false

func _process(delta: float) -> void:
	pass
