extends RigidBody3D

@onready var ray := $RayCast3D
@onready var cam = $"../Camera"
@onready var marker := $"../Marker"

const RAY_LENGTH = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("tnt-drag"):
		Engine.set_time_scale(0.1)
		cam.fov = (60 - cam.fov) * 0.1 + cam.fov
		
		var space_state = get_world_3d().direct_space_state
		var mousepos = get_viewport().get_mouse_position()

		var origin = cam.project_ray_origin(mousepos)
		var end = origin + cam.project_ray_normal(mousepos) * RAY_LENGTH
		var query = PhysicsRayQueryParameters3D.create(origin, end)
		query.collide_with_areas = true

		var result = space_state.intersect_ray(query)
		
		if result:
			marker.position = position - (result["position"] - position)
	else:
		cam.fov = (75 - cam.fov) * 0.1 + cam.fov
			
	if Input.is_action_just_released("tnt-drag"):
		Engine.set_time_scale(1)
		linear_velocity = PI * (marker.position - position) + Vector3(
			0, 2 * position.distance_to(marker.position), 0
		)
		
