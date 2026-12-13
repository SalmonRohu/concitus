extends Node3D

@export var enemy: PackedScene
var done = false
var x = 0
var z = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !done:
		for i in range(500):
			var clonedEnemy = enemy.instantiate()
			x = randi_range(-249, 249)
			z = randi_range(-249, 249)
			clonedEnemy.position = Vector3(x,0,z)
			#print(Vector3(x,0,z))
			add_child(clonedEnemy)
		var clonedEnemy = enemy.instantiate()
		clonedEnemy.position = Vector3(119.0, 0.0, -43.0)
		add_child(clonedEnemy)
		done = true
