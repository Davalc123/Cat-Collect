extends Area2D

@export var timeline_name: String = "nume_timeline_pisica"
var is_player_in_zone: bool = false

func _ready():
	# Conectăm semnalele pentru a ști când jucătorul e lângă NPC
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body is CharacterBody2D:
		is_player_in_zone = true
		# Opțional: Aici poți face să apară un icon mic cu "E" deasupra NPC-ului

func _on_body_exited(body):
	if body is CharacterBody2D:
		is_player_in_zone = false
		# Opțional: Ascunde iconița cu "E"

func _process(_delta):
	# Verificăm dacă jucătorul e în zonă ȘI dacă a apăsat tasta E
	# De asemenea, verificăm să nu fie deja un dialog pornit
	if is_player_in_zone and Input.is_action_just_pressed("interact"):
		if Dialogic.current_timeline == null:
			porneste_interactiunea()

func porneste_interactiunea():
	# Oprim mișcarea personajului (folosind Singleton-ul tău)
	Global.can_move = false
	
	# Pornim dialogul
	Dialogic.start(timeline_name)
	
	# Reactivăm mișcarea când se termină dialogul
	# Folosim 'one_shot' pentru a nu acumula conexiuni multiple
	Dialogic.timeline_ended.connect(func(): Global.can_move = true, CONNECT_ONE_SHOT)
