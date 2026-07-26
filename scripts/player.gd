extends RigidBody3D

@onready var cam = $"../Camera"
@onready var marker := $"../Marker"
@onready var timer: Timer = $Timer
@onready var timer_label: Label = $"../Camera/Player UI/Label"
@onready var explosion_particle := $ExplosionParticle
@onready var explosion_area := $ExplosionArea

@export var time_left := 60.0
@export var explosion_radius := 2.0
@export var explosion_strength := 3.0

const RAY_LENGTH = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start(time_left)
	explosion_area.get_child(0).shape.radius = explosion_radius

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("player-drag"):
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
			print(result["position"])
			marker.position = position - (result["position"] - position)
	else:
		cam.fov = (75 - cam.fov) * 0.1 + cam.fov
			
	if Input.is_action_just_released("player-drag"):
		Engine.set_time_scale(1)
		linear_velocity = PI * (marker.position - position) + Vector3(
			0, 2 * position.distance_to(marker.position), 0
		)
		
	timer_label.text = str(int(ceil(timer.time_left)))

	if (timer.time_left == 0) or Input.is_action_pressed("player-explode"):
		explosion_particle.reparent($"..")
		for body in explosion_area.get_overlapping_bodies():
			if body is PhysicsBody3D and body is not StaticBody3D and body != self:
				var body_dist_vec: Vector3 = body.position - position
				body.exploded = true
				match body.get_class():
					"CharacterBody3D":
						body.velocity = explosion_strength * body_dist_vec.normalized() / body_dist_vec.length()
					_:
						body.linear_velocity = explosion_strength * body_dist_vec.normalized() / body_dist_vec.length()
		queue_free()
