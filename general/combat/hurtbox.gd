class_name Hurtbox
extends Area2D

signal hurt(hitbox: Hitbox)

@export var iframe_duration: float = 0.5
@export var is_invincible: bool = false
@export var iframe_timer: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	monitorable = true
	monitoring = false
	
	collision_mask = 0

func _physics_process(delta: float) -> void:
	if iframe_timer > 0.0:
		iframe_timer -= delta
		if iframe_timer <= 0.0:
			is_invincible = false
			set_deferred("monitorable", true)

func receive_hit(hit: Hitbox) -> void:
	if is_invincible == true:
		return
	print("hit!") #temp
	hurt.emit(hit)
	be_invincible(iframe_duration)
	
func be_invincible(duration: float) -> void:
	is_invincible = true
	print("iframe start")
	iframe_timer = duration
	set_deferred("monitorable", false)
