
extends Node2D
#
@export var yap_label: TypewriterLabel
@export var next_button: Button
@export var card_game: Control
@export var texture_rect_1: TextureRect
@export var texture_rect_2: TextureRect
const GODOT_EMOJI_14 = preload("res://art/godot_emoji_14.png")
const CUBE = preload("res://art/cube.png")
var CARD_PANEL : Node

var current_step : int = 0

var tutorial_data : Array = [
	{
		"text" : "We're going to show you how it works with a card game then explain how it applies to a cube!",
		"img1" : CUBE,
		"img2" : GODOT_EMOJI_14,
	},
	{
		"text" : "Try to put these cards in number order with swaps. You are limited to swapping cards with the A position. (eg. You cannot swap cards at B and D, but you can swap A and D or A and B)",
		"cards" : [4, 1, 0, 2, 3],
		"hide" : ["blind", "shuffle", "letters"],
	},
	{
		"text" : "Now try doing it in the most efficient way possible. (Hint: it takes 3 moves for this one.)",
		"cards" : [4, 1, 0, 2, 3],
	},
	{
		"text" : "Did you notice a pattern? The most efficient method is swapping with the spot that the number in the buffer is (someone rw this better pls..).",
		"cards" : [1,4, 3, 0, 2]
	}
	]


func _ready() -> void:
	CARD_PANEL = card_game.get_child(0)
	loadIndexItems(0, false)
	EventBus.Card_Finished.connect(condition_before_next_slide)

func goToNextSlide() -> void:
		# Subtracts -1 prevents OBO error
		# .size() is not zero indexed but current_step is
		
		# Can start at one since the 0 loads at ready()
		current_step += 1
		if not current_step > tutorial_data.size() - 1:
			loadIndexItems(current_step, true)


func spawn_things(index : int) -> void:
	card_game.visible = tutorial_data[index].has("cards")
	texture_rect_1.visible = tutorial_data[index].has("img1")
	texture_rect_2.visible = tutorial_data[index].has("img2")
	if tutorial_data[index].has("cards"):
		CARD_PANEL.preset_card_array = []
		CARD_PANEL.preset_card_array = tutorial_data[index]["cards"]
		CARD_PANEL.spawn_the_everything(false)
		next_button.disabled = true
	if tutorial_data[index].has("hide"):
		EventBus.Hide_Card_Items.emit(tutorial_data[index]["hide"])
	if tutorial_data[index].has("img1"):
		texture_rect_1.texture = tutorial_data[index]["img1"]
	if tutorial_data[index].has("img2"):
		texture_rect_2.texture = tutorial_data[index]["img2"]


func loadIndexItems(index: int, is_fading: bool) -> void:
	if is_fading:
		await Fade.fade(1, 0.2).finished
		#tutorial_sprite.texture = load(tutorial_data[index]["image_path"])
		load_index_items(index)
		await Fade.fade(0, 0.2).finished
	else:
		load_index_items(index)


func load_index_items(index : int) -> void:
	spawn_things(index)
	yap_label.change_text(tutorial_data[index]["text"])


func condition_before_next_slide() -> void:
	next_button.disabled = false
