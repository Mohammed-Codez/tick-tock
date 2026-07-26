extends Area3D

@onready var player: RigidBody3D = $"../Player"
@export var visited: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player and overlaps_body(player) and not visited:
		player.spawn_position = position
		visited = true
