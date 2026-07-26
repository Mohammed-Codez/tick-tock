extends CharacterBody3D

@export var exploded: bool = false

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@onready var player_notice_area: Area3D = $PlayerNoticeArea
@onready var player_kick_area: Area3D = $PlayerKickArea
@onready var player: RigidBody3D = $"../Player"
@onready var animation_player := $person/AnimationPlayer

func _ready() -> void:
	animation_player.stop()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if not exploded:
		if player:
			if player_notice_area.overlaps_body(player):
				if player_kick_area.overlaps_body(player):
					velocity = Vector3(0, 0, 0)
					animation_player.play("kick")
					player.linear_velocity = 10 * PI * (player.position - position)
				else:
					look_at(player.position)
					velocity = player.position - position
					animation_player.play("run")
			else:
				velocity = Vector3(0, 0, 0)
				animation_player.play("kick")
	else:
		animation_player.stop()
		$person/Armature/Skeleton3D/PhysicalBoneSimulator3D.active = true
			
	move_and_slide()
