extends GridContainer

@export var number_of_cards : int = 5
@export var move_count_label: Label
@export_enum("none", "max cycle", "cycle break", "no cycle break",) var cycle_type : int
@export var swap_button: Button
@export var settings: CanvasLayer

var card : PackedScene = preload("res://scenes/card.tscn")
var card_array : Array
var default_card_number_array : Array
var card_number_array : Array
var selected_card_position : int
var number_of_moves : int = 0
var solved : bool = false


func _ready() -> void:
	swap_button.disabled = true
	columns = number_of_cards
	spawn_the_everything(true)
	change_swap_type()
	EventBus.Card_Switch.connect(change_card_selection)
	EventBus.Swap_Type_Changed.connect(change_swap_type)


func spawn_the_everything(spawn_items : bool) -> void:
	solved = false
	move_count_label.text = ""
	selected_card_position = number_of_cards
	
	while true:
		number_of_moves = 0
		card_number_array = []
		default_card_number_array = []
		var random_card_num : Array
		for i in number_of_cards:
			random_card_num.append(i+1)
		for i in number_of_cards:
			var random_number : int = randi_range(0, random_card_num.size()-1)
			default_card_number_array.append(random_card_num[random_number])
			random_card_num.pop_at(random_number)
			print(default_card_number_array)
		for i in number_of_cards:
			card_number_array.append(default_card_number_array[i])
		if check_cycle_type() == cycle_type or cycle_type == 0:
			break
	number_of_moves = 0
	card_number_array = []
	for i in number_of_cards:
		card_number_array.append(default_card_number_array[i])
	if spawn_items:
		spawn_cards()
		spawn_labels()
	set_card_numbers()


func check_cycle_type() -> int:
	if card_number_array[0] == 1:
		return -1
	var card_zero : int = card_number_array[0] - 1
	var changing_card : int = card_number_array[card_zero]
	card_number_array.pop_at(0)
	card_number_array.insert(0, changing_card)
	card_number_array.pop_at(card_zero)
	card_number_array.insert(card_zero, card_zero + 1)
	number_of_moves += 1
	if finish_check(false):
		if number_of_moves == number_of_cards - 1:
			return 1
		else:
			return 3
	elif card_number_array[0] == 1:
		return 2
	else:
		return check_cycle_type()


func spawn_cards() -> void:
	for i in number_of_cards:
		var new_card : Node = card.instantiate()
		new_card.name = str(i)
		new_card.self_position = i
		card_array.append(new_card)
		add_child(card_array[i])


func spawn_labels() -> void:
	for i in number_of_cards:
		var new_label : Label = Label.new()
		new_label.text = char(65 + i)
		new_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		new_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		add_child(new_label)

func change_card_selection(card_position : int) -> void:
	if not solved:
		if Global.card_swap_type == 2:
			if card_position == selected_card_position:
				swap()
			else:
				if not selected_card_position == number_of_cards:
					card_array[selected_card_position].color_rect.color = Color.WHITE
				card_array[card_position].color_rect.color = Color.CHARTREUSE
				selected_card_position = card_position
				swap_button.disabled = false
		elif Global.card_swap_type == 1:
			selected_card_position = card_position
			swap()
		else:
			if not selected_card_position == number_of_cards:
				card_array[selected_card_position].color_rect.color = Color.WHITE
			card_array[card_position].color_rect.color = Color.CHARTREUSE
			selected_card_position = card_position
			swap_button.disabled = false


func set_card_numbers() -> void:
	for i in number_of_cards:
		card_array[i].label.text = str(card_number_array[i])





func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("reset"):
		_on_button_pressed("Reset")
	elif event.is_action_pressed("swap") and not swap_button.disabled:
		_on_button_pressed("Swap")


func finish_check(is_text : bool) -> bool:
	for i in number_of_cards:
		if not card_number_array[i] == i + 1:
			return false
	if is_text:
		move_count_label.text = "You solve it in " + str(number_of_moves) + " moves!"
		#if is_do_max_cycle and number_of_moves > number_of_cards - 1:
		#	move_count_label.text += "\n You could have solved it in " + str(number_of_cards - 1) + " moves"
		solved = true
	return true


func _on_button_pressed(button_str : String) -> void:
	if button_str == "Shuffle":
		spawn_the_everything(false)
	elif button_str == "Reset":
		for i in number_of_cards:
			card_number_array[i] = default_card_number_array[i]
		move_count_label.text = ""
		solved = false
		number_of_moves = 0
		set_card_numbers()
	elif button_str == "Swap":
		swap()


func swap() -> void:
	var card_zero : int = card_number_array[0]
	card_number_array[0] = card_number_array[selected_card_position]
	card_number_array[selected_card_position] = card_zero
	set_card_numbers()
	card_array[selected_card_position].color_rect.color = Color.WHITE
	selected_card_position = number_of_cards
	number_of_moves += 1
	finish_check(true)
	swap_button.disabled = true


func change_swap_type() -> void:
	match Global.card_swap_type:
		0:
			swap_button.show()
		1, 2:
			swap_button.hide()


func _on_settings_button_pressed() -> void:
	if settings.visible: settings.hide()
	else: settings.show()
