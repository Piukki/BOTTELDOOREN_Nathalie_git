extends Node2D

@onready var player_cat: CatCharacter = $player_cat

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# boucle pour récupérer chaque poisson de ma scène
	for child in get_children():
		if child is Fish:
			child.on_collision_entered.connect(on_character_collided)
	
func on_character_collided(touched_fish : Fish):
	print("j'ai touche le ", touched_fish.name)
