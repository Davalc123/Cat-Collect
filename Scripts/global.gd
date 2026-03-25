# Global.gd
extends Node

var can_move: bool = true
var dialog_count: int = 0  # Variabila pe care voiai să o incrementezi
var pisici: int = 0

func _ready():
	# Conectăm semnalul emis de Dialogic la o funcție locală
	Dialogic.signal_event.connect(_on_dialogic_signal)

func _on_dialogic_signal(argument: String):
	# Verificăm ce argument a fost trimis din Timeline
	if argument == "creste_scor":
		pisici += 1
		print("Variabila din Singleton s-a schimbat: ", pisici)
	if argument == "deblocare_miscare":
		can_move = true
