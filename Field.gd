extends Node2D

onready var score_label = $Control/Label 

var score_p1 = 0
var score_p2 = 0

func _ready():
	update_score_display()

func add_score(player_num):
	if player_num == 1:
		score_p1 += 1
	else:
		score_p2 += 1
	update_score_display()

func update_score_display():
	score_label.text = str(score_p1) + " - " + str(score_p2)
