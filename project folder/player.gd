extends CharacterBody2D
var direction: Vector2 = Vector2(1,0)
var speed : int =300

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left","right","up","down")
	velocity = direction * speed
	animation()
	move_and_slide()
	
func animation():
	if direction:
		if direction.x > 0 :
			$AnimatedSprite2D.flip_h = true
		else : 
			$AnimatedSprite2D.flip_h = false
		
		pass
	else:
		$AnimatedSprite2D.frame = 0
