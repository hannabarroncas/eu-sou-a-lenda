extends KinematicBody2D

var velocidade = 200


func _physics_process(delta):
	var direcao = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)

	direcao = direcao.normalized()

	move_and_slide(direcao * velocidade)
