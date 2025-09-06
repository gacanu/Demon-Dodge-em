extends CharacterBody2D

func _ready():
	await get_tree().create_timer(30).timeout
	queue_free()

func go(v : Vector2):
	velocity = v

func _physics_process(delta):
	move_and_slide()
