extends Node

var score = 0
@onready var score_label = %ScoreLabel

func add_point():
	score += 1
	# Met à jour le texte à l'écran
	score_label.text = "Coins : " + str(score)
