extends Camera3D

@onready var player := $"../TNT"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += (player.position - position + Vector3(0, 0.8, 1)) * 0.6
