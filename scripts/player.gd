extends RigidBody3D

@onready var camera: Camera3D = $"../Camera"
@onready var timer: Timer = $Timer
@onready var timer_label: Label = $"../Camera/Player UI/Label"
@onready var explosion_particle := $ExplosionParticle
@onready var explosion_area := $ExplosionArea

@export var spawn_position: Vector3

@export_category("Player Stats")
@export var score: int = 0
@export var won: bool = false

enum Level {
	BFD,
	PAPARAZZI
}

@onready var levels = [
	"babys-first-dynamite",
	"paparazzi"
]

@export var level: Level

@export_category("Throwing")
@export var speed: float = 4
@export var time_scale: float = 1.0

@export_category("Explosion")
@export var time_left := 60.0
@export var explosion_radius := 2.0
@export var explosion_strength := 3.0

@onready var mouse_drag_origin_screen: Vector2
@onready var mouse_drag_origin: Vector3
@onready var mouse_drag_position: Vector3

const RAY_LENGTH = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start(time_left)
	explosion_area.get_child(0).shape.radius = explosion_radius

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	 ## supposed to be player velocity
	
	if Input.is_action_just_pressed("player-drag"):
		mouse_drag_origin_screen = get_viewport().get_mouse_position()
		mouse_drag_origin = camera.project_ray_origin(mouse_drag_origin_screen)
		mouse_drag_origin += camera.project_ray_normal(mouse_drag_origin_screen) * camera.player_offset.length()
		
	if Input.is_action_pressed("player-drag"):
		Engine.set_time_scale(time_scale)
		camera.fov = (60 - camera.fov) * 0.1 + camera.fov
		
		#var space_state = get_world_3d().direct_space_state
		#var mousepos = get_viewport().get_mouse_position()
#
		#var origin = camera.project_ray_origin(mousepos)
		#var end = origin + camera.project_ray_normal(mousepos) * RAY_LENGTH
		#var query = PhysicsRayQueryParameters3D.create(origin, end)
		#query.collide_with_areas = true
#
		#var result = space_state.intersect_ray(query)
		#
		#if result:
			#print(result["position"])
			#marker.position = position - (result["position"] - position)
			
		var mouse_drag_position_screen = get_viewport().get_mouse_position()
		mouse_drag_position = camera.project_ray_origin(mouse_drag_position_screen)
		mouse_drag_position += camera.project_ray_normal(mouse_drag_position_screen) * camera.player_offset.length()
		
		mouse_drag_position = mouse_drag_position - mouse_drag_origin + position
		mouse_drag_position.y = position.y
	else:
		camera.fov = (75 - camera.fov) * 0.1 + camera.fov
			
	if Input.is_action_just_released("player-drag"):
		Engine.set_time_scale(1)
		linear_velocity = speed * -(mouse_drag_position - position + Vector3(
			0, (mouse_drag_position - position).length() / 10, 0
		))
		angular_velocity = Vector3(
			randf_range(-PI, PI),
			randf_range(-PI, PI),
			randf_range(-PI, PI)
		)
		
	timer_label.text = str(int(ceil(timer.time_left)))

	if (timer.time_left == 0) or Input.is_action_pressed("player-explode"):
		for body in explosion_area.get_overlapping_bodies():
			if body is PhysicsBody3D and body is not StaticBody3D and body is not PhysicalBone3D and body != self:
				var body_dist_vec: Vector3 = body.position - position
				body.exploded = true
				match body.get_class():
					"CharacterBody3D":
						#body.velocity = explosion_strength * body_dist_vec.normalized() / body_dist_vec.length()
						pass
					_:
						body.linear_velocity = explosion_strength * body_dist_vec.normalized() / body_dist_vec.length()
		
		linear_velocity = Vector3()
		angular_velocity = Vector3()
		rotation = Vector3()
		position = spawn_position + Vector3(0, 1, 0)
		
	if position.y <= -5:
		linear_velocity = Vector3()
		angular_velocity = Vector3()
		rotation = Vector3()
		position = spawn_position + Vector3(0, 1, 0)
