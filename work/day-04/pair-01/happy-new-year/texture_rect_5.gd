extends TextureRect

var time

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = Color(0,0,0,0)
	time = Time.get_ticks_msec()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Time.get_ticks_msec() - time > 14000 && modulate != Color(1,1,1,1)):
		modulate = Color(1,1,1,1)
	pass
