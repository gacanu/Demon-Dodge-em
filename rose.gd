extends Node2D


var reps_left = 6
var value = 0

func _ready():
	sprout()

func sprout():
	global_position = Root.random_location()
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play("sprout")
	await $AnimatedSprite2D.animation_finished
	fire(randi_range(5, 10))
	await done_rep
	$AnimatedSprite2D.play_backwards("sprout")
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.hide()
	$AnimatedSprite2D.stop()
	if reps_left != 0:
		reps_left -= 1
		await get_tree().create_timer(.1).timeout
		sprout()
		return
	else:
		queue_free()
		Root.finish_attack(value)

signal done_rep

func fire(times : int):
	$AnimatedSprite2D.animation = "attack"
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.frame = 0
	await get_tree().create_timer(.2).timeout
	$AnimatedSprite2D.frame = 1
	var firefrom = Vector2(0, -10) + global_position
	Root.fire_at_player(firefrom, 60)
	var new_bullet1 = Root.spawn_bullet(firefrom.x, firefrom.y)
	var new_bullet2 = Root.spawn_bullet(firefrom.x, firefrom.y)
	var oldvel = (new_bullet1.global_position - Global.player_position).normalized() * -90
	var variance = deg_to_rad(15)
	new_bullet1.velocity = oldvel.rotated(variance)
	new_bullet2.velocity = oldvel.rotated(-variance)
	await get_tree().create_timer(.2).timeout
	done_rep.emit()
