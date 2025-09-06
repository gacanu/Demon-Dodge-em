extends Node2D

func set_difficulty(i : int):
	diff = i
	match i:
		1: 
			timer = 2.5
			repetitions = 10
		2:
			timer = 1.5
			repetitions = 20


var diff = 1
var flipped = false
var timer = 1.5
var repetitions = 20

func _ready():
	loop()

func loop():
	if repetitions > 0:
		var new_man
		if !flipped:
			new_man = load("res://Resources/Scenes/man.tscn").instantiate()
			Root.lower_gap = 50
		else: 
			new_man = load("res://Resources/Scenes/flipped_man.tscn").instantiate()
			Root.upper_gap = 50
		Root.get_child(0).add_child(new_man)
		repetitions -= 1
		await get_tree().create_timer(timer).timeout
		loop()
	else:
		get_tree().create_timer(1.5 * 10).timeout
		Root.lower_gap = 0
		Root.finish_attack(diff)
		queue_free()
