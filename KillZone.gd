extends Area2D

# Cette fonction est appelée automatiquement par le signal
func _on_body_entered(body: Node2D) -> void:
	print("Quelque chose est tombé dans la zone !")
	
	# C'est ICI qu'on fait le lien : on demande "Est-ce que le corps qui est entré est le Joueur ?"
	if body is CharacterBody2D:
		print("C'est le joueur ! Au revoir.")
		
		# On demande à l'arbre global de recharger la scène
		get_tree().reload_current_scene()
