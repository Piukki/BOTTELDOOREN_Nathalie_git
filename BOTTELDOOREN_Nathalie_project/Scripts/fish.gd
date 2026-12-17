extends Area2D
class_name Fish
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Param
@export var speed : float = 50.0
@export var score : int = 1
@export var fish_texture : Texture2D
@export var skeleton_texture : Texture2D

func _ready() -> void:
	sprite_2d.texture = fish_texture

# signal
signal on_collision_entered(fish : Fish)
signal add_fish_points(score: int)


func _physics_process(delta: float) -> void:
	position.x += delta * speed

# collision des poissons avec le chat
# le signal quand on touche le chat qui est un CharacterBody2D et non pas un area
func _on_body_entered(_body: Node2D) -> void:
	# on emet le signal de lui même, le poisson
	on_collision_entered.emit(self)
	# ajouter des points
	add_fish_points.emit(score)
	# pour arrêter le physics process et faire quelque chose
	set_physics_process(false)
	sprite_2d.texture = skeleton_texture
	# pour jouer le son à la collision
	audio_stream_player_2d.play()
	# on attends que le son ai fini de jouer avant de passer à la suite
	await audio_stream_player_2d.finished
	queue_free()
	
