extends CharacterBody2D

var SPEED = 120
var slowmod = 1
var gameover = false

func _ready():
	$Healthbar.animation = "4"
	$Tail.all_hide()
	$Tail.right()
	$Focus.play("default")
	$Regular.play("default")

func heal():
	if Root.health != 4:
		Root.health += 1
	$Healthbar.play(str(Root.health as int))


func _physics_process(delta):
	Global.player_position = global_position
	if Input.is_action_pressed("shift") and not gameover:
		slowmod = .5
		$Regular.speed_scale = .5
		$Focus.speed_scale = .5
		$Regular.hide()
	else: 
		slowmod = 1
		$Regular.speed_scale = 1
		$Focus.speed_scale = 1
		$Regular.show()
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var input_dir_normal = Vector2(round (input_dir.x), round (input_dir.y))
	velocity = (input_dir_normal * SPEED) * slowmod
	if !gameover:
		move_and_slide()
	#if Input.is_action_just_pressed("ui_right"):
		#$Tail.right()
	#if Input.is_action_just_pressed("ui_left"):
		#$Tail.left()
	#if Input.is_action_just_pressed("ui_down"):
		#$Tail.down()
	#if Input.is_action_just_pressed("ui_up"):
		#$Tail.up()
	if input_dir_normal.x == 1 and not gameover:
		$Regular.flip_h = true
		$Focus.flip_h = true
	if input_dir_normal.x == -1 and not gameover:
		$Regular.flip_h = false
		$Focus.flip_h = false
	if input_dir != Vector2.ZERO and not gameover:
		$Regular.play()
		$Focus.play()
	else:
		$Regular.pause()
		$Focus.pause()


func _on_collision_area_entered(area: Area2D) -> void:
	if area.name == "BulletArea" and not $Regular.animation == "hit" and not gameover:
		if Root.health == 1:
			$ImHit.play()
			$Healthbar.hide()
			$Focus.hide()
			$Regular.show()
			$Regular.animation = "death"
			$Regular.stop()
			$Regular.frame = 1
			gameover = true
			await get_tree().create_timer(1).timeout
			$Regular.frame = 0
			$Sprite2D.hide()
			var tween = create_tween()
			tween.tween_property(self, "position", Vector2(position.x, Root.viewportsize().y + 30), 1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
			await get_tree().create_timer(.5).timeout
			Root.game_over()
		else:
			Root.health -= 1
			$Ouch.play()
			if Root.health == 1:
				$LowHealth.play()
			$Healthbar.play(str(Root.health as int))
			$Focus.play("hit")
			$Regular.play("hit")
			await get_tree().create_timer(2).timeout
			$Focus.play("default")
			$Regular.play("default")
