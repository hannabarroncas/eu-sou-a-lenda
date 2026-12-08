extends KinematicBody2D

var velocidade = 80
var alvo


func _ready():
	alvo = get_tree().get_nodes_in_group("player")[0]
	add_to_group("vampiros")


func _physics_process(delta):
	var direcao = (alvo.global_position - global_position).normalized()

	move_and_slide(direcao * velocidade)


func _on_AreaDano_body_entered(body):
	if body.is_in_group("player"):
		body.tomar_dano(1)
		queue_free()
