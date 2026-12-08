class_name Hitbox
extends Area2D

@export var damage: float = 10.0
@export var knockback: float = 200.0
@export var starts_active: bool = true

var source_node: Node2D = null
var hit_targets: Array[Hurtbox] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	monitorable = false
	collision_layer = 0
	
	if source_node == null:
		if owner == null:
			source_node = get_parent()
		if owner is CharacterBody2D:
			source_node = owner
		else: 
			source_node = self
		
	monitoring = starts_active
	
	area_entered.connect(on_area_entered)
	area_exited.connect(on_area_exited)
	
func on_area_entered(area: Area2D) -> void:
	var hurtbox: Hurtbox = area as Hurtbox
	if not hurtbox or hit_targets.has(hurtbox):
		return
	hit_targets.append(hurtbox)
	hurtbox.receive_hit(self)
	
func on_area_exited(area: Area2D) -> void:
	var hurtbox: Hurtbox = area as Hurtbox
	if not hurtbox or hit_targets.has(hurtbox):
		return
	hit_targets.erase(hurtbox)
	
func activate() -> void:
	hit_targets = []
	set_deferred("monitoring", false)
	await get_tree().physics_frame
	
	for targets in hit_targets:
		get_overlapping_areas()
		on_area_entered(targets)
		
func deactivate() -> void:
	set_deferred("monitoring", false)
	hit_targets = []
