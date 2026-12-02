extends Node2D
var car_sc : PackedScene = preload("res://gc.tscn")
func _on_timer_timeout() -> void:
	pass # Replace with function body.
var score : int


func _on_area_2d_body_entered(body:Node2D) -> void :
	call_deferred("change_scene()")
func change_scene():
	get_tree().change_scene_to_file("res://Title.tscn")

func _on_cartimer_timeout() -> void:
	var car = car_sc.instantiate() as Area2D 
	add_child(car)
	var pos_marker = $startcar.get_children().pick_random() as Marker2D
	car.position = pos_marker.position
	car.connect("body_entered", go_to_title)
	
func go_to_title(_body):
	call_deferred("change_scene")

func _on_score_timer_timeout()->void:
	score+=1
	$CanvasLayer/Label.text = str(score)
	
