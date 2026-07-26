extends Camera3D

@onready var player := $"../Player"
@onready var player_position: Vector3
@onready var player_offset: Vector3= Vector3(0, 6, 8)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		player_position = player.position
		position += (player_position - position + player_offset) * 0.6
