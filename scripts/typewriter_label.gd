extends RichTextLabel

class_name TypewriterLabel

@export var bloop: AudioStreamPlayer
@onready var timer: Timer = $Timer


func change_text(new_text : String)->void:
	text = new_text
	visible_characters = 0
	timer.start()
	
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("click") or Input.is_action_just_pressed("spacebar"):
		visible_characters = text.length()
		timer.stop()

func _on_timer_timeout() -> void:
	visible_characters += 1
	if not visible_characters == text.length():
		timer.start()
