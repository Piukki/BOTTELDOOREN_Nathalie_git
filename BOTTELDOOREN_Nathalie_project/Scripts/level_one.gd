extends Node2D

@onready var player_cat: CatCharacter = $player_cat
@onready var hud: HUD = $HUD

var points : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# boucle pour récupérer chaque poisson de ma scène
	for child in get_children():
		if child is Fish:
			child.on_collision_entered.connect(on_character_collided)
			child.add_fish_points.connect(add_points)
	
	# Mettre a jour le hud
	update_hud()
	
func on_character_collided(touched_fish : Fish):
	print("j'ai touche le ", touched_fish.name)

func add_points(points_to_add: int):
	points += points_to_add
	update_hud()

func update_hud():
	hud.update_points(points)
	
