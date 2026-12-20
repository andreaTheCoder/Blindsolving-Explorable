extends GridContainer

@export var number_of_cards : int = 5
@export var move_count_label: Label
@export var is_do_max_cycle : bool = true

var card : PackedScene = preload("res://scenes/card.tscn")
var card_array : Array
var default_card_number_array : Array
var card_number_array : Array
var selected_card_position : int
var number_of_moves : int = 0
var solved : bool = false


func _ready() -> void:
	columns = number_of_cards
	spawn_cards()
	spawn_labels()
	EventBus.Card_Switch.connect(change_card_selection)


func spawn_cards() -> void:
	move_count_label.text = ""
	number_of_moves = 0
	card_array = []
	selected_card_position = number_of_cards
	
	while true:
		default_card_number_array = []
		var random_card_num : Array
		for i in number_of_cards:
			random_card_num.append(i+1)
		for i in number_of_cards:
			var random_number : int = randi_range(0, random_card_num.size()-1)
			default_card_number_array.append(random_card_num[random_number])
			random_card_num.pop_at(random_number)
		if is_do_max_cycle:
			if check_if_max_cycle(1) == number_of_cards:
				break
		else:
			break
	
	
	for i in number_of_cards:
		var new_card : Node = card.instantiate()
		new_card.name = str(i)
		new_card.self_position = i
		card_array.append(new_card)
		add_child(card_array[i])
		card_number_array.append(default_card_number_array[i])
	set_card_numbers()


func check_if_max_cycle(number_to_check : int) -> int:
	var old_number : int = default_card_number_array[number_to_check - 1]
	var new_number : int = default_card_number_array[default_card_number_array[number_to_check - 1] - 1]
	if new_number == 1:
		if old_number == 1:
			return 1
		else:
			return 2
	else:
		return check_if_max_cycle(new_number) + 1


func check_if_cycle_break(array : Array) -> void:
	var cycle_break_check_card_number_array : Array


func spawn_labels() -> void:
	for i in number_of_cards:
		var new_label : Label = Label.new()
		new_label.text = char(65 + i)
		new_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		new_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER


func change_card_selection(card_position : int) -> void:
	if not solved:
		if card_position == selected_card_position:
			var card_zero : int = card_number_array[0]
			card_number_array[0] = card_number_array[card_position]
			card_number_array[card_position] = card_zero
			set_card_numbers()
			card_array[selected_card_position].color_rect.color = Color.WHITE
			selected_card_position = number_of_cards
			number_of_moves += 1
			finish_check()
		else:
			if not selected_card_position == number_of_cards:
				card_array[selected_card_position].color_rect.color = Color.WHITE
			card_array[card_position].color_rect.color = Color.CHARTREUSE
			selected_card_position = card_position


func set_card_numbers() -> void:
	for i in number_of_cards:
		card_array[i].label.text = str(card_number_array[i])


func _reset_button() -> void:
	for i in number_of_cards:
		card_number_array[i] = default_card_number_array[i]
	move_count_label.text = ""
	solved = false
	number_of_moves = 0
	set_card_numbers()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("reset"):
		_reset_button()


func finish_check() -> void:
	for i in number_of_cards:
		if not card_number_array[i] == i + 1:
			return
	move_count_label.text = "You solve it in " + str(number_of_moves) + " moves!"
	if is_do_max_cycle and number_of_moves > number_of_cards - 1:
		move_count_label.text += "\n You could have solved it in " + str(number_of_cards - 1) + " moves"
	solved = true
