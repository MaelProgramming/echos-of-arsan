extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -400.0
const GRAVITY = 900.0

# --- NOUVEAU ---
# Ajustez cette valeur ! Essayez 5.0, 10.0, 15.0...
# C'est le nombre de pixels pour corriger le décalage.
const RUN_OFFSET_X = 10.0 

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Gravité
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Saut
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Mouvement
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		velocity.x = direction * SPEED
		animated_sprite.flip_h = (direction < 0)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Gestion des animations (et du décalage)
	update_animations(direction)
	
	move_and_slide()

func update_animations(direction):
	if is_on_floor():
		if direction == 0:
			# --- IDLE ---
			animated_sprite.play("idle")
			# Important : On remet le décalage à 0
			animated_sprite.offset.x = 0
		else:
			# --- RUN ---
			animated_sprite.play("run")
			
			# --- CORRECTION DU DECALAGE ---
			if direction > 0:
				# Court vers la droite -> on pousse l'image à droite
				animated_sprite.offset.x = RUN_OFFSET_X
			elif direction < 0:
				# Court vers la gauche (image retournée) -> on pousse l'image à gauche
				animated_sprite.offset.x = -RUN_OFFSET_X
			
	else:
		# --- JUMP ---
		animated_sprite.play("jump")
		# Important : On remet le décalage à 0
		animated_sprite.offset.x = 0


func _on_kill_zone_body_entered(body: Node2D) -> void:
	
	pass # Replace with function body.
