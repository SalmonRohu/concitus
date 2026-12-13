extends TextureRect

# 820 42
# 1122 42
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = (1185.0 - Globals.rank * (1455.0 - 1185.0)/11) # Replace with function body.
	position.y = 42


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta) -> void:
	position.x = (1185.0 - (1455.0 - 1185.0)/11) + (Globals.rank * (1455.0 - 1185.0)/11)
	#print(position.x)
