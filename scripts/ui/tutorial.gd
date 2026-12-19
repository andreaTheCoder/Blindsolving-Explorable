
extends Node2D

@onready var yap_label: Label = $CanvasLayer/Control/YapLabel
@onready var next_button: Button = $CanvasLayer/Control/NextButton

var current_step : int = 0

var tutorial_data : Array = [
	{
		"text":"you are an avid nature photographer",
	},
	{
		"text":"too bad you are BROKE!!!",
	},
	{
		"text":"are we broke or is the broke broking us",
	},
]
func _ready() -> void:
	loadIndexItems(0, false)

func goToNextSlide() -> void:
		# Subtracts -1 prevents OBO error
		# .size() is not zero indexed but current_step is
		
		# Can start at one since the 0 loads at ready()
		current_step += 1
		if not current_step > tutorial_data.size() - 1:
			loadIndexItems(current_step, true)



func loadIndexItems(index: int, is_fading: bool) -> void:
	if is_fading:
		await Fade.fade(1, 0.2).finished
		#tutorial_sprite.texture = load(tutorial_data[index]["image_path"])
		yap_label.text = tutorial_data[index]["text"]
		await Fade.fade(0, 0.2).finished
	else:
		# just load it without tweeners
		yap_label.text = tutorial_data[index]["text"]
