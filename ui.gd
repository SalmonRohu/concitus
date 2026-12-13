extends Control

var done = false
var final_score = 0
var disable = false
var shown_tutorial = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Hints/hintsText.hide()
	$Hints/hintsContainer.hide()
	$Score.hide()
	Globals.showScore.connect(score)
	Globals.dash_tutorial.connect(dash)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !shown_tutorial:
		$Hints/hintsText.show()
		$Hints/hintsContainer.show()
		$Hints/hintsText.text = "USE WASD to move. Press SPACE to jump. LEFT CLICK to shoot. RIGHT CLICK to zoom. Q to punch. Avoid rays and giant orange blobs if you seem them!"
		await get_tree().create_timer(6).timeout
		$Hints/hintsText.hide()
		$Hints/hintsContainer.hide()
	shown_tutorial = true
	if Globals.rank >= 5 and !disable and !shown_tutorial:
		$Hints/hintsText.show()
		$Hints/hintsContainer.show()
		$Hints/hintsText.text = "You've gone crazy. Punch to reduce your chaos and see through new powers, continue shooting if you want to see what happens!"
		await get_tree().create_timer(8).timeout
		$Hints/hintsText.set_modulate( Color(1,1,1,0))
		$Hints/hintsContainer.set_modulate( Color(1,1,1,0))
		$Hints/hintsText.hide()
		$Hints/hintsContainer.hide()
		disable = true
func score():
	$Score.show()
	final_score = Globals.destruct
	$Score/Label.text = "Score: " + str(final_score)
func dash():
	$Hints/hintsText.show()
	$Hints/hintsContainer.show()
	$Hints/hintsText.set_modulate(Color(1,1,1,1))
	$Hints/hintsContainer.set_modulate(Color(0.063, 0.078, 0.098, 1))
	$Hints/hintsText.text = "Press SHIFT to use Dash"
	$Hints/twinkle.play()
	Engine.set_time_scale(0.1)
	await get_tree().create_timer(0.4).timeout
	Engine.set_time_scale(1)
	$Hints/hintsText.set_modulate(Color(1,1,1,0))
	$Hints/hintsContainer.set_modulate(Color(1,1,1,0))
	$Hints/hintsText.hide()
	$Hints/hintsContainer.hide()
