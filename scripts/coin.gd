extends Area3D
@onready var visual_mesh = $CollisionShape3D
@onready var collision = $CollisionShape3D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):
		
		if body.has_method("collect_coin"):
			body.collect_coin()
		

		collision.set_deferred("disabled", true)
		visual_mesh.visible = false

		
		
		

		await get_tree().create_timer(0.5).timeout
		queue_free()
