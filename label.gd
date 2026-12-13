extends Label

var initStartTime = Time.get_unix_time_from_system()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.text = "1" # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.text = str(Globals.rank)
	#self.scale = Vector2(0.3 * sin(3 * (initStartTime - Time.get_unix_time_from_system())) + 2.0, 0.3 * sin(3 * (initStartTime - Time.get_unix_time_from_system())) + 2.0)/2
