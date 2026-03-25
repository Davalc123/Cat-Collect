extends CharacterBody2D

const SPEED = 150
@onready var animations = $AnimatedSprite2D

func _physics_process(_delta):
	# Accesăm variabila din scriptul Global
	if not Global.can_move:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
		animations.play("idle")
		move_and_slide()
		return

	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		actualizeaza_animatie(direction)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
		animations.play("idle")

	move_and_slide()

func actualizeaza_animatie(dir):
	# Verificăm prioritatea animațiilor
	# Dacă se mișcă pe orizontală (stânga/dreapta)
	if abs(dir.x) > abs(dir.y):
		animations.play("walk_side")
		animations.flip_h = dir.x < 0 # Oglindește sprite-ul pentru stânga
	# Dacă se mișcă pe verticală (sus/jos)
	else:
		if dir.y > 0:
			animations.play("walk_down")
		else:
			animations.play("walk_up")
