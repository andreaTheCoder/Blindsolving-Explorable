extends GridContainer
@export var number_of_cards : int = 5
var card : PackedScene = preload("res://scenes/card.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	columns = number_of_cards
	var random_card_num : Array
	for i in number_of_cards:
		random_card_num.append(i+1)
	var first_card_number : int
	for i in number_of_cards:
		var new_card : Node = card.instantiate()
		new_card.current_position = i
		var random_number : int = randi_range(0, random_card_num.size()-1)
		new_card.self_number = random_card_num[random_number]
		if i == 0:
			first_card_number = random_card_num[random_number]
		random_card_num.pop_at(random_number)
		new_card.position_one = first_card_number
		add_child(new_card)
	for i in number_of_cards:
		var new_label : Label = Label.new()
		new_label.text = char(65 + i)
		new_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		new_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		add_child(new_label)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
