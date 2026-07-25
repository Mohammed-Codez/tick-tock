extends Camera3D

@onready var player := $"../Player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		position += (player.position - position + Vector3(0, 1.6, 2)) * 0.6
