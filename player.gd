extends KinematicBody2D

var velocidade = 200

var itens = 0
var vida = 3


func _physics_process(delta):
	var direcao = Vector2(
		Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"),
		Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	)

	direcao = direcao.normalized()

	move_and_slide(direcao * velocidade)


func coletar():
	itens += 1


func tomar_dano(qtd):
	vida -= qtd

	if vida <= 0:
		get_tree().reload_current_scene()
