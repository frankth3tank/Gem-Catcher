extends Node2D

class_name Game

const GEM = preload("res://Scenes/Gem/Gem.tscn")
const MARGIN = 55.0
const EXPLODE_SOUND = preload("res://Assets/explode.wav")

@onready var spawn_timer: Timer = $SpawnTimer
@onready var paddle: Area2D = $Paddle
@onready var score_sound: AudioStreamPlayer2D = $ScoreSound
@onready var sound: AudioStreamPlayer = $Sound
@onready var score_label: Label = $ScoreLabel

var _score: int = 0

static var _vpr: Rect2

static func get_vpr() -> Rect2:
	return _vpr

func _ready() -> void:
	_score = 0
	update_vpr()
	get_viewport().size_changed.connect(update_vpr)
	update_score_label()
	spawn_gem()

func update_vpr() -> void:
	_vpr = get_viewport_rect()

func spawn_gem() -> void:
	var new_gem: Gem = GEM.instantiate()
	var x_pos: float = randf_range(
		get_vpr().position.x + MARGIN,
		get_vpr().end.x - MARGIN
	)
	new_gem.position = Vector2(x_pos, -50.0)
	new_gem.gem_off_screen.connect(_on_gem_off_screen)
	add_child(new_gem)

func stop_all() -> void:
	sound.stop()
	sound.stream = EXPLODE_SOUND
	sound.play()
	spawn_timer.stop()

	for child in get_children():
		if child is Gem or child is Paddle:
			child.set_process(false)

func update_score_label() -> void:
	score_label.text = str(_score).pad_zeros(3)

func _on_paddle_area_entered(area:Area2D) -> void:
	if not score_sound.playing:
		score_sound.position = area.position
		score_sound.play()
	
	_score += 1
	update_score_label()

func _on_gem_off_screen() -> void:
	stop_all()

func _on_timer_timeout() -> void:
	spawn_gem()
