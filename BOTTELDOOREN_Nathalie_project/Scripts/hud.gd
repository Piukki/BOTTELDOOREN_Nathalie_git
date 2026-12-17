extends CanvasLayer
class_name HUD

## scene elements
@onready var label_points: Label = $LabelPoints
@onready var label_lives: Label = $LabelLives

func update_points(new_points : int):
	label_points.text = "Points : %d" %new_points
