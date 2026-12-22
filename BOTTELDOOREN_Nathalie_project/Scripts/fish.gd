extends Area2D
class_name Fish
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Param
#@export var speed : float = 10.0
@export var score : int = 1
@export var fish_texture : Texture2D
@export var skeleton_texture : Texture2D

# test
var tween : Tween

func _ready() -> void:
	#pour appliquer la nouvelle texture a mes poissons dans la scène
	sprite_2d.texture = fish_texture
	move_fish()

# signals
signal on_collision_entered(fish : Fish)
signal add_fish_points(score: int)

#func _physics_process(delta: float) -> void:
#	#position.x += delta * speed
#		pass
	
# collision des poissons avec le chat
# le signal quand on touche le chat qui est un CharacterBody2D et non pas un area
func _on_body_entered(body: Node2D) -> void:
	if body is CatCharacter:
	# on emet le signal de lui même, le poisson
		on_collision_entered.emit(self)
	# ajouter des points et envoyer le signal
		add_fish_points.emit(score)
	# pour arrêter le physics process et faire quelque chose
		set_physics_process(false)
	# change la texture de mon poisson en squelette
		sprite_2d.texture = skeleton_texture
	# pour jouer le son à la collision
		audio_stream_player_2d.play()
	# on attends que le son ai fini de jouer avant de passer à la suite
		await audio_stream_player_2d.finished
		queue_free()

func move_fish() -> void:
	#tween pour faire bouger mes poissons en continu dans un sens puis l'autre
	tween = create_tween()
	tween.set_loops()
	var original_position = sprite_2d.position
	var target_position = original_position + Vector2(25, 0)

	tween.tween_property(sprite_2d, "position", target_position, 0.5)
	# interval pour ajouter un petit délais avant qu'il ne se retourne
	tween.tween_interval(1.0)
	# le callback pour modifier ma méthode de flip à ce moment la
	tween.tween_callback(func(): sprite_2d.flip_h = true)

	tween.tween_property(sprite_2d, "position", original_position, 0.5)
	tween.tween_interval(1.0)
	tween.tween_callback(func(): sprite_2d.flip_h = false)
	
