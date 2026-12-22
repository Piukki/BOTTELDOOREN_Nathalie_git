extends Node2D

@onready var player_cat: CatCharacter = $player_cat
@onready var hud: HUD = $HUD
@onready var audio_death_zone: AudioStreamPlayer2D = $DeathZone/AudioDeathZone
@onready var audio_finish: AudioStreamPlayer2D = $Finish/AudioFinish
@onready var death_sound: AudioStreamPlayer2D = $DeathZone/DeathSound


var points : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# boucle pour récupérer chaque enfant de ma scène
	for child in get_children():
		# si l'enfant est un poisson
		if child is Fish:
			child.on_collision_entered.connect(on_character_collided)
			child.add_fish_points.connect(add_points)
	# connecter le signal de mon chat
	player_cat.on_cat_death.connect(if_cat_death)
	# Mettre a jour le hud
	update_hud()
	
func on_character_collided(touched_fish : Fish):
	print("j'ai touche le ", touched_fish.name)

func add_points(points_to_add: int):
	points += points_to_add
	update_hud()

func update_hud():
	hud.update_points(points)
	hud.update_lives(player_cat.lives)
	
func _on_death_zone_body_entered(body: Node2D) -> void:
	if body is CatCharacter:
		audio_death_zone.play()
		await audio_death_zone.finished
		player_cat.remove_life()
		player_cat.return_to_start_position()
		update_hud()

func _on_level_finished_body_entered(body: Node2D) -> void:
	if body is CatCharacter:
		audio_finish.play()
		await audio_finish.finished
		hud.show_level_finished()

# si le chat est mort, on affiche le game over du hud
func if_cat_death() -> void:
		death_sound.play()
		hud.show_game_over()
