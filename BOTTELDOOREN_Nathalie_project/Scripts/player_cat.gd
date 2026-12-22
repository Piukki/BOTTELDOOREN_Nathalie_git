extends CharacterBody2D
class_name CatCharacter
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# Parameters
@export var speed: float = 300.0
@export var margin: float = 23.0
var start_position: Vector2
var lives : int = 3
const JUMP_VELOCITY = -550.0

signal on_cat_death

# j'initialise ici ma variable start_position sinon elle vaut 0,0
func _ready() -> void:
	start_position = position

func _physics_process(delta: float) -> void:
	# ajout de la gravité si pas au sol
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# gestion du saut
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	# récupérer les input pour aller dans la direction voulue +1, -1 ou 0 si on bouge pas
	var direction := Input.get_axis("move_left", "move_right")
	
	if direction:
		velocity.x = direction * speed
		animated_sprite_2d.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	move_and_slide()
	cat_animations(direction)
	# gestion du débordement, pour que le chat ne dépasse pas l'écran à gauche et à droite
	# On récupère le rectangle de jeu, le viewport
	var screen : Rect2 = get_viewport_rect()
	# on force la position x du chat à rester entre le bord gauche + margin et droite - margin de l'écran
	position.x = clampf(position.x, screen.position.x + margin, screen.end.x - margin)
	
	# Ici j'ajoute les animations avec des conditions
func cat_animations(direction : float) -> void:
	# si il est pas sur le sol, on met l'animation saut
	if not is_on_floor():
		animated_sprite_2d.play("Jump")
	# si il va dans une direction -> animation de marche
	elif direction:
		animated_sprite_2d.play("Walk")
	# sinon il est juste idle
	else:
		animated_sprite_2d.play("Idle")
		
func return_to_start_position() -> void:
	position = start_position
	velocity = Vector2.ZERO

func remove_life() -> void:
	lives -= 1
	if lives <= 0:
		# j'envoie un signal, la vie est à 0
		on_cat_death.emit()
		animated_sprite_2d.hide()
		set_physics_process(false)
		print("vie a 0")
