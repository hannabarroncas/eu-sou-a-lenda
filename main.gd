extends Node2D

var e_noite = false

var duracao_dia = 10
var duracao_noite = 10

onready var timer = $CicloTimer
onready var canvas_modulate = $CanvasModulate
onready var tween = $Tween

signal anoiteceu
signal amanheceu


func comecar_dia():
	e_noite = false
	timer.start(duracao_dia)

	tween.interpolate_property(
		canvas_modulate,
		"color",
		canvas_modulate.color,
		Color(1, 1, 1),
		2,
		Tween.TRANS_LINEAR,
		Tween.EASE_IN_OUT
	)
	tween.start()

	emit_signal("amanheceu")


func comecar_noite():
	e_noite = true
	timer.start(duracao_noite)

	tween.interpolate_property(
		canvas_modulate,
		"color",
		canvas_modulate.color,
		Color(0.2, 0.2, 0.5),
		2,
		Tween.TRANS_LINEAR,
		Tween.EASE_IN_OUT
	)
	tween.start()

	emit_signal("anoiteceu")


func _on_CicloTimer_timeout():
	if e_noite:
		comecar_dia()
	else:
		comecar_noite()


func _ready():
	comecar_dia()
