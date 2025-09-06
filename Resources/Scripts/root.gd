extends Node2D



var wave_active = false
var man_active = false
var upside_down_man = false
var current_scale = 1
var current_wave = 0
var health = 4
var hiscore := 0

func _ready():
	Transitions.init(2)
	Transitions.fade_out()
	loadhiscore()
	$RichTextLabel3.text = "Hi-Score: " + str(hiscore as int)
	await get_tree().create_timer(3).timeout
	$Sprite2D2.hide()
	Transitions.init(2)
	Transitions.fade_in()
	#Transitions.hide()

func savehiscore():
	var file = FileAccess.open("res://Resources/Saves/hiscore.dat", FileAccess.WRITE)
	file.store_var(hiscore)

func loadhiscore():
	if FileAccess.file_exists("res://Resources/Saves/hiscore.dat"):
		var file = FileAccess.open("res://Resources/Saves/hiscore.dat", FileAccess.READ)
		hiscore = file.get_var()
		return
	hiscore = 0

func viewportsize() -> Vector2i:
	return RESOLUTIONS.get(current_scale) / 2 as Vector2i

const RESOLUTIONS = {
	1: Vector2i(640, 360),
	2: Vector2i(640, 360) * 1.5 as Vector2i,
	3: Vector2i(640, 360) * 2 as Vector2i
}

func changeres():
	$RichTextLabel.position = Vector2((viewportsize().x / 2) - 107, viewportsize().y * .75)
	$RichTextLabel2.position = Vector2((viewportsize().x / 2) - 90, viewportsize().y * .75)
	$GameOver.position = Vector2((viewportsize().x / 2), (viewportsize().y / 2))
	$RichTextLabel3.position = Vector2((viewportsize().x / 2) - 49, (viewportsize().y * .75) + 20)

func increase_res():
	if current_scale != 3:
		current_scale += 1
		get_window().size = RESOLUTIONS.get(current_scale)
		get_window().content_scale_size = RESOLUTIONS.get(current_scale)
		changeres()
		get_window().position += Vector2i(-160, -90)
		get_window().position.y += 3
		await get_tree().create_timer(.1).timeout
		get_window().position.y -= 3


func decrease_res():
	if current_scale != 1:
		current_scale -= 1
		get_window().size = RESOLUTIONS.get(current_scale)
		get_window().content_scale_size = RESOLUTIONS.get(current_scale)
		changeres()
		get_window().position += Vector2i(160, 90)
		get_window().position.y += 3
		await get_tree().create_timer(.1).timeout
		get_window().position.y -= 3


func _input(event):
	if Input.is_action_just_pressed("escape"):
		if current_wave > hiscore:
			hiscore = current_wave
			savehiscore()
		get_tree().quit()
	#if Input.is_action_just_pressed("ui_up"):
		#increase_res()
	#if Input.is_action_just_pressed("ui_down"):
		#decrease_res()
	if Input.is_action_just_pressed("ui_accept") and not wave_active:
		current_wave += 1
		if current_wave <= 7 and SCRIPTED_RESCHANGES.has(current_wave):
			call(SCRIPTED_RESCHANGES.get(current_wave))
		if current_wave > 7:
			match randi_range(0, 5):
				1: increase_res()
				2: decrease_res()
				_: pass
		wave_active = true
		match current_scale:
			1: to_complete = 2
			2: to_complete = 3
			3: to_complete = 4
		#to_complete = current_scale * 2
		start_wave()
	if Input.is_action_just_pressed("ui_accept") and $Player.gameover:
		$GameOverSE.stop()
		$Player.gameover = false
		health = 4
		
		current_wave = 0
		$Player.position = Vector2(106, 85)
		$Sprite2D.show()
		$GameOver.hide()
		$RichTextLabel2.hide() #:-(
		$RichTextLabel.show()
		$RichTextLabel3.text = "Hi-Score: " + str(hiscore as int)
		$Player/Focus.show()
		$Player/Focus.play("default")
		$Player/Regular.play("default")
		$Player/Sprite2D.show()
		$Player/Focus.stop()
		$Player/Regular.stop()
		$Player/Healthbar.animation = '4'
		$Player/Healthbar.show()
		decrease_res()
		decrease_res()
		for i in $Enemies.get_children():
			i.queue_free()
		wave_active = false
	if Input.is_action_just_pressed("reset"):
		$GameOverSE.stop()
		$Player.gameover = false
		health = 4
		$Player/Sprite2D.show()
		current_wave = 0
		$Player.position = Vector2(106, 85)
		$Sprite2D.show()
		$GameOver.hide()
		$RichTextLabel2.hide() #:-(
		$RichTextLabel.show()
		$Player/Focus.show()
		$Player/Focus.play("default")
		$Player/Regular.play("default")
		$Player/Focus.stop()
		$Player/Regular.stop()
		$Player/Healthbar.animation = '4'
		$Player/Healthbar.show()
		$RichTextLabel3.text = "Hi-Score: " + str(hiscore as int)
		decrease_res()
		decrease_res()
		for i in $Enemies.get_children():
			i.queue_free()
		wave_active = false



const SCRIPTED_RESCHANGES = {
	3: "increase_res",
	5: "increase_res",
	7: "decrease_res"
}

signal hide_label

func game_over():
	if current_wave > hiscore:
		hiscore = current_wave
		$RichTextLabel3.text = "Hi-Score: " + str(hiscore as int) + " (NEW!)"
		$HiScore.play()
		savehiscore()
	$RichTextLabel3.show()
	$GameOver.show()
	$GameOverSE.play()
	$RichTextLabel2.show()

func start_wave():
	$RichTextLabel3.hide()
	$RichTextLabel.hide()
	$Sprite2D.hide()
	var new_array = patterns.duplicate(true)
	new_array.shuffle()
	diivy(to_complete, new_array)

var patterns : Array[String] = ["men", "rose", "flippedmen", "buddha"]

func diivy(i : int, a : Array[String]):
	var current_difficulty
	if i >= 2:
		current_difficulty = randi_range(1, 2)
	else: current_difficulty = 1
	var new_pattern := a.pop_front() as String
	call(new_pattern, current_difficulty)
	if i - current_difficulty > 0:
		diivy(i - current_difficulty, a)



func spawn_bullet(x, y) -> CharacterBody2D:
	var new_bullet = load("res://Resources/Scenes/bullet.tscn").instantiate()
	new_bullet.position = Vector2(x, y)
	$Enemies.add_child(new_bullet)
	return new_bullet

func buddha(diff : int = 1):
	var new_god = load("res://Resources/Scenes/buddha.tscn").instantiate()
	new_god.set_difficulty(diff)
	$Enemies.add_child(new_god)

var firstrose = true
func rose(c : int = 1):
	var count = c + 1
	for i in count:
		var new_rose = load("res://Resources/Scenes/rose.tscn").instantiate()
		if firstrose:
			new_rose.value = c
			firstrose = false
		$Enemies.add_child(new_rose)
	firstrose = true

func flippedmen(diff : int = 1):
	var new_bullet = load("res://Resources/Scenes/men.tscn").instantiate()
	new_bullet.set_difficulty(diff)
	new_bullet.flipped = true
	$Enemies.add_child(new_bullet)
	return new_bullet

func men(diff : int = 1):
	var new_bullet = load("res://Resources/Scenes/men.tscn").instantiate()
	new_bullet.set_difficulty(diff)
	$Enemies.add_child(new_bullet)
	return new_bullet

func reticle():
	var new_reticle = load("res://Resources/Scenes/reticle.tscn").instantiate()
	$Enemies.add_child(new_reticle)
	new_reticle.position = Vector2(randf_range(0, viewportsize().x), randf_range(0, viewportsize().y))
	await get_tree().create_timer(.1).timeout

func fire_at_player(v : Vector2, vel : int):
	var new_bullet = spawn_bullet(v.x, v.y)
	new_bullet.velocity = (new_bullet.global_position - Global.player_position).normalized() * -vel


var lower_gap = 0
var upper_gap = 0
var buddha_active = false
const BUDDHA_AREA = Rect2(120, 30, 110, 90)
var to_complete = 2
var delay = true

func finish_attack(i : int):
	if delay:
		to_complete -= i
		if to_complete <= 0 and not $Player.gameover:
			delay = false
			await get_tree().create_timer(1).timeout
			wave_active = false
			$RichTextLabel.show()
			$Player.heal()
			$Wavedone.play()
			await get_tree().create_timer(5).timeout
			delay = true



signal wavedone

func random_location() -> Vector2:
	var new_loc = Vector2(randf_range(0, viewportsize().x), randf_range(upper_gap, viewportsize().y - lower_gap))
	if buddha and BUDDHA_AREA.has_point(new_loc):
		return random_location()
	return new_loc
