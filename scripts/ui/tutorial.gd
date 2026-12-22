
extends Node2D
#
@export var yap_label: TypewriterLabel
@export var next_button: Button
@export var card_game: Control

var current_step : int = 0

var tutorial_data : Array = [
	{
		"text" : "We're going to show you how it works with a card game then explain how it applies to a cube!",
	},
	{
		"text" : "Try to put these cards in number order with swaps. You are limited to swapping cards with the A position.",
		"cards" : [4, 1, 0, 2, 3],
	}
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
		card_game.visible = tutorial_data[index].has("cards")
		if tutorial_data[index].has("cards"):
			card_game.get_child(0).preset_card_array = []
			card_game.get_child(0).preset_card_array = tutorial_data[index]["cards"]
			card_game.get_child(0).spawn_the_everything(false)
		yap_label.change_text(tutorial_data[index]["text"])
		await Fade.fade(0, 0.2).finished
	else:
		# just load it without tweeners
		yap_label.change_text(tutorial_data[index]["text"])
