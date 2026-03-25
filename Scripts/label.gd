extends Label

func _process(_delta):
	# Conversia variabilei numerice în String pentru a fi afișată
	text = "Cats: %s" % Global.pisici
	
