extends RichTextLabel

func _ready():
	Root.connect("wavedone", show)
