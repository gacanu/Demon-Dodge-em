extends Node2D


func _ready():
	flash(5)

func flash(x : int):
	$AnimatedSprite2D.frame = 1
	await get_tree().create_timer((.1 * x)).timeout
	$AnimatedSprite2D.frame = 0
	await get_tree().create_timer((.1 * x)).timeout
	if x != 0:
		flash(x - 1)
	else:
		wave()
		queue_free()

func wave():
	Root.spawn_bullet(position.x, position.y).velocity = Vector2(120, 0)
	Root.spawn_bullet(position.x, position.y).velocity = Vector2(-120, 0)
	Root.spawn_bullet(position.x, position.y).velocity = Vector2(0, 120)
	Root.spawn_bullet(position.x, position.y).velocity = Vector2(0, -120)
