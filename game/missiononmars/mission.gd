extends Node3D

@onready var mission_label: Label = $CanvasLayer/MissionLabel

var current_mission: int = 1
@onready var mission_2: Area3D = $Mission2
@onready var mission_3: Area3D = $Mission3
@onready var mission_1: Area3D = $Mission1

@onready var player: CharacterBody3D = $player


var missions: Array[String] = [
	"Mission 1/3: Ride the buggy",
	"Mission 2/3: Collect the glowing Mars rock sample",
	"Mission 3/3: Return home",
	"All Missions Complete! Mars Base Operational."
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_ui()
	mission_1.body_entered.connect(_on_mission_1_entered)
	mission_2.body_entered.connect(_on_mission_2_entered)
	mission_3.body_entered.connect(_on_mission_3_entered)

func update_ui() -> void:
	mission_label.text = missions[current_mission - 1]
	mission_1.visible = (current_mission == 1)
	mission_2.visible = (current_mission == 2)
	mission_3.visible = (current_mission == 3)

func _on_mission_1_entered(body: Node3D) -> void:
	if current_mission == 1 and body is CharacterBody3D:
		player.speed = 30
		current_mission = 2
		update_ui()

func _on_mission_2_entered(body: Node3D) -> void:
	if current_mission == 2 and body is CharacterBody3D:
		current_mission = 3
		update_ui()

func _on_mission_3_entered(body: Node3D) -> void:
	if current_mission == 3 and body is CharacterBody3D:
		current_mission = 4
		update_ui()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
