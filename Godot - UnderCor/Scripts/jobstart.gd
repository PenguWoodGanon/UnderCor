extends Control

@onready var continue_button = $Modules/Modules1/Continue
@onready var modules_1 = $Modules/Modules1
@onready var modules_2 = $Modules/Modules2
@onready var num_1 = $Modules/Modules2/num1
@onready var num_2 = $Modules/Modules2/num2
@onready var num_3 = $Modules/Modules2/num3
@onready var modules_3 = $Modules/Modules3
@onready var modules_4 = $Modules/Modules4
@onready var modules_5 = $Modules/Modules5
@onready var modules_6 = $Modules/Modules6


func _ready():
	continue_button.visible = true
	modules_1.visible = true
	modules_2.visible = false
	num_1.visible = false
	num_2.visible = false
	num_3.visible = false
	modules_3.visible = false
	modules_4.visible = false
	modules_5.visible = false
	modules_6.visible = false

func _on_continue_pressed():
	continue_button.visible = false
	modules_1.visible = false
	modules_2.visible = true
	num_1.visible = true
	num_2.visible = true
	num_3.visible = true


func _on_num_pressed():
	modules_2.visible = false
	num_1.visible = false
	num_2.visible = false
	num_3.visible = false
	modules_3.visible = true


func _on_button_pressed():
	modules_3.visible = false
	modules_4.visible = true


func _on_button_2_pressed():
	modules_4.visible = false
	modules_5.visible = true


func _on_button_3_pressed():
	modules_5.visible = false
	modules_6.visible = true

func _on_close_pressed():
	modules_6.visible = false
	#get_tree().change_scene_to_file(enter here)
