extends Area2D
class_name Fish
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

# à voir comment changer la texture
#@export var texture : Texture2D

@export var speed : float = 50.0
@export var score : int = 1

# signal
signal on_collision_entered(instanceID : int)


func _physics_process(delta: float) -> void:
	position.x += delta * speed

# collision des poissons avec le chat
# le signal quand on touche le chat qui est un CharacterBody2D
func _on_body_entered(body: Node2D) -> void:
	on_collision_entered.emit(self)
	audio_stream_player_2d.play()
	print("poisson touché")
	
