extends Node2D

var meteor_scene :PackedScene = load("res://scenes/meteor.tscn")
var laser_scene :PackedScene = load("res://scenes/laser.tscn")
func _on_meteor_timer_timeout():
	var meteor = meteor_scene.instantiate()
	$meteors.add_child(meteor)


func _on_player_laser(pos):
	print('shoot laser')
	print(pos)
	var laser = laser_scene.instantiate()
	$lasers.add_child(laser)
	laser.position = pos + Vector2(0, -66)
