extends MultiMeshInstance3D

var x = 0
var z = 0
# Called when the node enters the scene tree for the first time.
#Figure out bounds --TODO DONE --TODO Add foliage DONE
func _ready() -> void:
	for i in range(1500):
		x = randi_range(-249, 249)
		z = randi_range(-249, 249)
		var ro = randi_range(0, 360)
		self.rotate_y((ro * PI) / 180)
		multimesh.set_instance_transform(i, Transform3D(basis, Vector3(x,0,z)))
	
			


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
