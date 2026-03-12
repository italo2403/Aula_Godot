extends CharacterBody2D

@export var velocidade: float = 200.0

func _physics_process(delta):
	var direcao := Vector2.ZERO
	
	direcao.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direcao.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	direcao = direcao.normalized()
	velocity = direcao * velocidade
	
	move_and_slide()
