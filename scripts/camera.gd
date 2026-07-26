extends Camera3D

@onready var player := $"../Player"
@onready var player_position: Vector3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		player_position = player.position
		position += (player_position - position + Vector3(0, 0.8, 1)) * 0.6
