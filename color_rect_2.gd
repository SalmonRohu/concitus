extends ColorRect

var correct = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.set_modulate(Color(1,1,1,0))
	Globals.flash.connect(connected)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func connected():
	$break.play()
	self.set_modulate(Color(1.0, 0.306, 0.0, 0.05))
	await get_tree().create_timer(1).timeout
	self.set_modulate(Color(1,1,1,0))
