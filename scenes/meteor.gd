extends Area2D

func _ready() -> void:
	var rng :=RandomNumberGenerator.new()
	var path :String = "res://assets/kenney_space-shooter-redux/PNG/Meteors/meteorBrown_big" + str(rng.randi_range(1,4)) + ".png"
	$Sprite2D.texture = load(path)
	
	var width = get_viewport().get_visible_rect().size[0]
	var random_x = rng.randi_range(0, width)
	var random_y = rng.randi_range(-150,-50)
	position = Vector2(random_x, random_y)

var rng :=RandomNumberGenerator.new()
var random_x = rng.randf_range(-0.5, 0.5)
var random_y = rng.randf_range(0.5, 1)
var rot_speed = rng.randi_range(40,60)

func _process(delta: float) -> void:
	position += Vector2(random_x,1) * 400 * delta
	rotation_degrees += rot_speed * delta
	
func _on_body_entered(body: Node2D) -> void:
	print('body entered')
	#print(body)
	pass
