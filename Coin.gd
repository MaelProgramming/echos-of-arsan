extends Area2D

# Le mot "func" doit toucher le bord gauche
func _on_body_entered(body: Node2D) -> void:
	# Par contre, ici il FAUT une indentation (tabulation)
	if body.name == "Player":
		# On cherche le GameManager dans la scène principale pour ajouter un point
		# "/root/Main/GameManager" est l'adresse absolue du nœud
		get_node("/root/Main/GameManager").add_point()
		queue_free()
