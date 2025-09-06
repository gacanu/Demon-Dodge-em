extends CharacterBody2D

func _ready():
	global_position = Vector2(Root.viewportsize().x + 30, Root.viewportsize().y)
	velocity = Vector2(-30, 0)
	await get_tree().create_timer(1).timeout
	fire()

var man_timer = .8

func fire():
	var tween = get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, .8), .5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	await tween.finished
	await get_tree().create_timer(.1).timeout
	tween = get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(.8, 1.2), .1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	await tween.finished
	var new_bullet = Root.spawn_bullet(global_position.x + 2, global_position.y - 47)
	new_bullet.velocity = Vector2(-30, -180)
	tween = get_tree().create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), .1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	await tween.finished
	await get_tree().create_timer(man_timer).timeout
	fire()


func _physics_process(delta):
	move_and_slide()
	if global_position.x <= -22:
		queue_free()
