extends Area2D

# Variabila pe care vrei să o incrementezi
static var scor_dialog = 0 

# Numele timeline-ului din Dialogic (asigură-te că există în Dialogic editor)
@export var timeline_name: String = "numele_timeline_ului_tau"

func _ready():
	# Conectăm semnalul body_entered la funcția noastră
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	# Verificăm dacă cel care a intrat este personajul jucabil
	if body is CharacterBody2D:
		# 1. Incrementăm variabila
		scor_dialog += 1
		print("Dialoguri activate: ", scor_dialog)
		
		# 2. Pornim Dialogic
		# Dialogic.start() creează automat un CanvasLayer deasupra jocului
		Global.can_move = false
		Dialogic.start(timeline_name)
		
		# 3. Opțional: Dezactivăm zona ca să nu se repete dialogul la infinit
		queue_free()
