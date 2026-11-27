extends MeshInstance3D

@export var level: Array[Array] = [[0,0,1,0,0],
					 [1,0,0,0,0],
					 [0,0,0,1,0],
					 [0,1,0,0,0]]

@export var platforms_per_step: float = 5
@export var z_step_size: float = 5
@export var x_step_size: float = 2.5

func _ready() -> void:
	for step in level:
		for platform in step:
			if platform == 1:
				var clone = duplicate()
				clone.visible = true
				clone.set_script(null)
				get_parent().add_child.call_deferred(clone)
			position.x += x_step_size
		position.z -= z_step_size
		position.x -= x_step_size * platforms_per_step

func _process(delta: float) -> void:
	pass
