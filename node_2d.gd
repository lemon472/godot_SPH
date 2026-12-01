extends Node2D
var tempv:Vector2

var gravity := 100.0
var rid := 3.0
var velocity : Vector2
var posis : Array
var velocitys : Array
var 阻尼 := 0.54
var smoothraidius := 1
var boxsize := Vector2(500,500)
func makeabox() -> void:
	var halfbox := boxsize/2
	for i in posis.size():
		if(abs(posis[i].x)>halfbox.x):
			posis[i].x = halfbox.x * sign(posis[i].x)
			velocitys[i].x *= -1 *阻尼
		if(abs(posis[i].y)>halfbox.y):
			posis[i].y = halfbox.y * sign(posis[i].y)
			velocitys[i].y *= -1 *阻尼
func _draw() -> void:
	for pos in posis:
		draw_circle(pos,rid,Color.BLUE)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	insert()
	pass # Replace with function body.

func insert() -> void:
	for i in range(0, 250, 20):
		for j in range(0, 250, 20):
			posis.append( Vector2( i, j))
		
	for i in posis.size():
		velocitys.append(Vector2(0,0))
func mainloop(delta) ->void:
	tempv = Vector2.DOWN * gravity * delta
	for i in posis.size():
		velocitys[i] += tempv
	for i in posis.size():
		posis[i] += velocitys[i] * delta
func smooth(raid,dis):
	var value = max(0,raid*raid - dis*dis)
	return value*value*value
func density(samplepoint:Vector2):
	var density := 0.0
	var mas := 1
	for dot in posis:
		var dis = (dot - samplepoint).length()
		var influence = smooth(smoothraidius, dis)
		density += influence * mas
	return density 
func _process(delta: float) -> void:
	mainloop(delta)
	print(density(Vector2(0,0)))
	makeabox()
	queue_redraw()
	pass
