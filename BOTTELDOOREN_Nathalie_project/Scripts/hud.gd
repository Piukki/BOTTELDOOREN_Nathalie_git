extends CanvasLayer
class_name HUD

## scene elements
@onready var label_points: Label = $LabelPoints
@onready var lives_container: HBoxContainer = $LivesContainer
@onready var game_over: ColorRect = %GameOver
@onready var rejouer: Button = $GameOver/VBoxContainer/Rejouer
@onready var level_finished: ColorRect = $LevelFinished


func update_points(new_points : int) -> void:
	label_points.text = "Points : %d" %new_points

func update_lives(new_life : int) -> void:
	for i in lives_container.get_child_count():
		lives_container.get_child(i).visible = i < new_life

func show_game_over() -> void:
	game_over.show()
	
func _on_rejouer_pressed() -> void:
	get_tree().reload_current_scene()

func show_level_finished() -> void:
	level_finished.show()
