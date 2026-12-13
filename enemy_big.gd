extends CharacterBody3D


const SPEED = 0.8
const JUMP_VELOCITY = 4.5
var health = 10
var alreadyhit = false
func _ready() -> void:
	add_to_group("enemy")
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	velocity = (Globals.player_pos - self.position) * SPEED
	
	move_and_slide()
	
	if abs(Globals.player_pos.distance_to(self.position)) < 3.0:
		Globals.health -= 1

func lose_health(damage):
	
	if Globals.rank < 5:
		health -= damage
		if health > 1:
			$squash.play()
			$tin.restart()
		else:
			if !alreadyhit:
				#Died
				alreadyhit = true
				Globals.rank += 2
				$MeshInstance3D.hide()
				$squash.play()
				$GPUParticles3D.restart()
				Globals.destruct += 5
	else:
		if Globals.lastHit == "punch":
			if !alreadyhit:
				#Died & Give powers
				Globals.emit_signal("givePowers")
				alreadyhit = true
				Globals.rank -= 3
				$MeshInstance3D.hide()
				$squash.play()
				$GPUParticles3D.restart()
				Globals.destruct += 5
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
					$MeshInstance3D.hide()
					$squash.play()
					$GPUParticles3D.restart()
					Globals.destruct += 5
				
	


func _on_gpu_particles_3d_finished() -> void:
	queue_free()
