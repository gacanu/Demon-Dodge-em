extends Node2D

func set_difficulty(i : int):
	petals = i * 4
	diff = i

func _ready():
	Root.buddha_active = true
	position = Vector2(Root.viewportsize().x / 2, -60)
	var tween = get_tree().create_tween()
	var target = (Root.viewportsize() / 2 as Vector2)
	target.y -= 30
	tween.tween_property(self, "global_position", target, 3)
	await tween.finished
	lotus()

var reps = 6
var reversed = false
var petals = 4
var diff = 0

func lotus():
	for i in petals:
		var new_bullet = load("res://Resources/Scenes/orbitingbullet.tscn").instantiate()
		new_bullet.reversed = reversed
		add_child(new_bullet)
		new_bullet.D = 45 * i
	await get_tree().create_timer(3).timeout
	if reps > 0:
		reps -= 1
		reversed = !reversed
		lotus()
	else:
		await get_tree().create_timer(3).timeout
		var tween = get_tree().create_tween()
		tween.tween_property(self, "global_position", Vector2(Root.viewportsize().x / 2, -60), 3)
		await tween.finished
		Root.buddha_active = false
		Root.finish_attack(diff)
		queue_free()
		
