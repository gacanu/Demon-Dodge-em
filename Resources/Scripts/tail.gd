extends Node2D

func all_hide():
	$Down.hide()
	$Right.hide()
	$Left.hide()
	$Up.hide()


func up():
	all_hide()
	$Up.show()

func down():
	all_hide()
	$Down.show()

func right():
	all_hide()
	$Right.show()

func left():
	all_hide()
	$Left.show()
