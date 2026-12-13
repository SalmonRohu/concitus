extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Boost.hide()
	Globals.speedBoost.connect(start)
	$Wind/TextureRect.hide()
	$Wind/Label.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.dashes > 0:
		$Wind/TextureRect.show()
		$Wind/Label.show()
		$Wind/Label.text = str(Globals.dashes)
	else:
		$Wind/TextureRect.hide()
		$Wind/Label.hide()
func start():
	$Boost.show()
	for i in range(8):
		$Boost/Label3.text = str(8-i)
		await get_tree().create_timer(1).timeout
	$Boost.hide()
