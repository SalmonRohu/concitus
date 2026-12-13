extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(0)
	$Button.pressed.connect(pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Globals.SENSITIVITY = $HSlider.value
	$Label.text = "Sensitivity: " + str($HSlider.value * 200)
func pressed():
	get_tree().change_scene_to_file("res://scene.tscn")
