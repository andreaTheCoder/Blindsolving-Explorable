extends TextureRect

@export var papers : Array[Texture]= []
@export var timer: Timer
var current_photo_index : int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture = papers[current_photo_index]
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	current_photo_index+=1
	current_photo_index %= len(papers)
	texture = papers[current_photo_index]
	
