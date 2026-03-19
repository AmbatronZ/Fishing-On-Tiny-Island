extends CharacterBody2D

const SPEED = 300
const JUMP_VELOCITY = -400

var is_fishing = false
var fish_count = 0

@onready var animated_sprite = $AnimatedSprite2D
@onready var fishing_line = $FishingLine
@onready var fishing_text = $FishingText

func _physics_process(delta):
	#gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	#jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	#player movement 
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		animated_sprite.play("walk")
		animated_sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		animated_sprite.play("idle")

	move_and_slide()

#event func input
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			if not is_fishing:
				cast_line()

		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_fishing:
				reel_line()

#system memancing    
func cast_line():
	is_fishing = true
	print("Memancing...")

	fishing_text.text = "Memancing..."
	fishing_text.visible = true

	show_fishing_line()

	var wait_time = randf_range(3.0, 5.0)
	await get_tree().create_timer(wait_time).timeout

	if is_fishing:
		fish_bite()

func fish_bite():
	print("Ikan menggigit!")


#visual
func reel_line():
	is_fishing = false
	fish_count += 1

	print("Dapat ikan! Total:", fish_count)

	fishing_text.visible = false
	hide_fishing_line()

func show_fishing_line():
	fishing_line.clear_points()
	fishing_line.add_point(Vector2.ZERO)
	fishing_line.add_point(Vector2(0, 100))
	fishing_line.visible = true

func hide_fishing_line():
	fishing_line.visible = false
