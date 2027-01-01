extends Label

var alpha = 0
var time

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_theme_color_override("font_color", Color(1, 1, 0, 0))
	add_theme_color_override("font_outline_color", Color(1, 1, 1, 0))
	time = Time.get_ticks_msec()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Time.get_ticks_msec() - time > 8500):
		alpha += 0.005
		if (alpha > 1):
			alpha = 1
		add_theme_color_override("font_color", Color(1, 1, 0, alpha))
		add_theme_color_override("font_outline_color", Color(1, 1, 1, alpha))
	pass
