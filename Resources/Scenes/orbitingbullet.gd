extends CharacterBody2D

func _ready():
	await get_tree().create_timer(30).timeout
	queue_free()
	var tween = get_tree().create_tween()
	#tween.tween_property(self, "radius", 500, 1)

func go(v : Vector2):
	velocity = v

@export var D = 0.0
var radius = .1
var speed = 1.5
var R = 0.0
var new_D = 0
var reversed = true

func _physics_process(delta):
	if new_D != 0:
		D = new_D
		new_D = 0
	else: 
		if reversed:
			D = D - speed
		else: D = D + speed
	R = deg_to_rad(int(D) % 360)
	if (int(D) % 360) < 90 or (int(D) % 360) > 270:
		z_index = 1
	else: z_index = -1
	position = Vector2(sin(R) * radius,  (cos(R) * radius))
	radius += (delta * 15) * (1 + (radius / 100))
