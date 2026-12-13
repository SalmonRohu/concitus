extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var aggrivated = true
var overlaps = null
var newTarget = null
var oldTarget = null
var health = 2
var alreadyhit = false
func _ready() -> void:
	add_to_group("enemy")
	oldTarget = self.global_rotation.y
	newTarget = randi_range(0, 360) * PI/180
func lose_health(damage):
	
	if Globals.rank < 5:
		health -= damage
		if health == 1:
			$squash.play()
			$tin.restart()
		else:
			if !alreadyhit:
				#Died
				alreadyhit = true
				Globals.rank += 2
				$Vision.set_deferred("monitorable", false)
				$Vision.set_deferred("monitoring", false)
				$MeshInstance3D.hide()
				$eye1.hide()
				$eye2.hide()
				$Head.hide()
				$Vision/visionmeshmakeinvislater.hide()
				$squash.play()
				$GPUParticles3D.restart()
				Globals.destruct += 1
	else:
		if Globals.lastHit == "punch":
			if !alreadyhit:
				#Died & Give powers
				Globals.emit_signal("givePowers")
				alreadyhit = true
				Globals.rank -= 3
				$Vision.set_deferred("monitorable", false)
				$Vision.set_deferred("monitoring", false)
				$MeshInstance3D.hide()
				$eye1.hide()
				$eye2.hide()
				$Head.hide()
				$Vision/visionmeshmakeinvislater.hide()
				$squash.play()
				$GPUParticles3D.restart()
				Globals.destruct += 1
		else:
			health -= damage
			if health == 1:
				$squash.play()
				$tin.restart()
			else:
				if !alreadyhit:
				#Died/
					alreadyhit = true
					Globals.rank += 1
					$Vision.set_deferred("monitorable", false)
					$Vision.set_deferred("monitoring", false)
					$MeshInstance3D.hide()
					$eye1.hide()
					$eye2.hide()
					$Head.hide()
					$Vision/visionmeshmakeinvislater.hide()
					$squash.play()
					$GPUParticles3D.restart()
					Globals.destruct += 1
				

func _physics_process(delta: float) -> void:
	if Globals.rank == 11:
		queue_free()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Globals.player_pos.distance_to(self.position) < 100:
		self.rotate_y((lerp(oldTarget, newTarget, 0.1) * delta))
	#$Head.look_at(Vector3(x,y,z), Vector3.FORWARD)
	#var current_dir = $Head.global_rotation
	
	
	# When aggrivated look at player and cause damage, when not looking at player, not aggrivated and looks around randomly. Run away to not die
	move_and_slide()
	#print(Globals.health)

func _on_timer_timeout() -> void:
	if Globals.player_pos.distance_to(self.position) < 100:
		oldTarget = self.global_rotation.y
		newTarget = randi_range(0, 360) * PI/180


func _on_vision_body_entered(body: Node3D) -> void:
	if body.name == "CharacterBody3D":
		Globals.health -= 15
		Globals.flash.emit()


func _on_gpu_particles_3d_finished() -> void:
	queue_free()
