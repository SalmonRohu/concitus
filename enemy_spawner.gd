extends Node3D

@export var enemy: PackedScene
@export var enemy2: PackedScene
var done = false
var done_new_en = false
var done_new_en2 = false
var done3 = false
var x = 0
var z = 0
var check_for_going_back = false
@export var number_of_enemies = 1000
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !done:
		for i in range(number_of_enemies):
			var clonedEnemy = enemy.instantiate()
			x = randi_range(-249, 249)
			z = randi_range(-249, 249)
			clonedEnemy.position = Vector3(x,0,z)
			#print(Vector3(x,0,z))
			add_child(clonedEnemy)
		done = true
		var clonedEnemy = null
	if Globals.destruct > 50 and !done_new_en:
		for i in range(number_of_enemies):
			var clonedEnemy = enemy.instantiate()
			x = randi_range(-249, 249)
			z = randi_range(-249, 249)
			clonedEnemy.position = Vector3(x,0,z)
			#print(Vector3(x,0,z))
			add_child(clonedEnemy)
		done_new_en = true
		var clonedEnemy = null
	if Globals.rank > 6 and !done_new_en2:
		for i in range(number_of_enemies/10):
			var clonedEnemy = enemy2.instantiate()
			x = randi_range(-249, 249)
			z = randi_range(-249, 249)
			clonedEnemy.position = Vector3(x,0,z)
			#print(Vector3(x,0,z))
			add_child(clonedEnemy)
		done_new_en2 = true
		var clonedEnemy = null
	if Globals.rank == 11:
		check_for_going_back = true
	if check_for_going_back:
		if Globals.rank < 11:
			check_for_going_back = false
			if !done3:
				for i in range(number_of_enemies):
					var clonedEnemy = enemy.instantiate()
					x = randi_range(-249, 249)
					z = randi_range(-249, 249)
					clonedEnemy.position = Vector3(x,0,z)
					#print(Vector3(x,0,z))
					add_child(clonedEnemy)
			done3 = true
			var clonedEnemy = null
		
	


func _on_timer_timeout() -> void:
	done_new_en = false
	done_new_en2 = false
	done3 = false # Replace with function body.
