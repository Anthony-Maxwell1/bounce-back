extends AudioStreamPlayer

@export var die_sfx = AudioStreamMP3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(3).timeout
	play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func die() -> void:
	stream = die_sfx
	play()
