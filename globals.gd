extends Node

var health = 100
var rank = 1
var player_pos = Vector3.ZERO
var destruct = 0
signal flash
signal givePowers
signal speedBoost
signal showScore
signal dash_tutorial
var dashes = 0
var lastHit = "gun"
var SENSITIVITY = 0.005
signal restart
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
