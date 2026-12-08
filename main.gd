extends Node2D

var esta_de_noite = false

var duracao_do_dia = 10
var duracao_da_noite = 10

var cena_vampiro = preload("res://vampiro.tscn")

onready var temporizador_ciclo = $CicloTimer
onready var modulador_de_luz = $CanvasModulate
onready var transicao_de_cor = $Tween


signal anoiteceu
signal amanheceu


func comecar_dia():
	esta_de_noite = false
	temporizador_ciclo.start(duracao_do_dia)

	transicao_de_cor.interpolate_property(
		modulador_de_luz,
		"color",
		modulador_de_luz.color,
		Color(1, 1, 1),
		2,
		Tween.TRANS_LINEAR,
		Tween.EASE_IN_OUT
	)

	transicao_de_cor.start()

	emit_signal("amanheceu")


func comecar_noite():
	esta_de_noite = true
	temporizador_ciclo.start(duracao_da_noite)

	transicao_de_cor.interpolate_property(
		modulador_de_luz,
		"color",
		modulador_de_luz.color,
		Color(0.2, 0.2, 0.5),
		2,
		Tween.TRANS_LINEAR,
		Tween.EASE_IN_OUT
	)

	transicao_de_cor.start()

	emit_signal("anoiteceu")


func _on_CicloTimer_timeout():
	if esta_de_noite:
		comecar_dia()
	else:
		comecar_noite()


func _ao_anoitecer():
	$SpawnTimer.start()


func _ao_amanhecer():
	$SpawnTimer.stop()
	get_tree().call_group("vampiros", "queue_free")


func _on_SpawnTimer_timeout():
	var novo_vampiro = cena_vampiro.instance()

	var jogador = get_tree().get_nodes_in_group("player")[0]

	var angulo = randf() * PI * 2
	var distancia = 500

	var posicao = jogador.global_position + Vector2(
		cos(angulo),
		sin(angulo)
	) * distancia

	add_child(novo_vampiro)

	novo_vampiro.global_position = posicao


func _ready():
	randomize()

	connect("anoiteceu", self, "_ao_anoitecer")
	connect("amanheceu", self, "_ao_amanhecer")

	comecar_dia()

func _process(delta):
	$CanvasLayer/LabelItens.text = "Itens: " + str($Player.itens)

	$CanvasLayer/LabelVida.text = "Vida: " + str($Player.vida)
