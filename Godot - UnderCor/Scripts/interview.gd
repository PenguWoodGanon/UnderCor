extends Control

@onready var panel = $Panel
@onready var label = $Text
@onready var continue1 = $Continue
@onready var no_button = $NoButton
@onready var yes_button = $YesButton
@onready var yes_timer = $YesTimer
@onready var no_timer = $NoTimer
@onready var ms_ewell_head_shot = $MsEwellHeadShot

var clickcount = 0

var dialogue_text: String = "Welcome Carl, I see you are here for your job interview..."

func _ready():
	panel.visible = false
	label.visible = false
	continue1.visible = false
	no_button.visible = false
	yes_button.visible = false
	ms_ewell_head_shot.visible = false
	clickcount = 0

# Makes text start 1 sec after init.
func _on_start_timer_timeout():
	panel.visible = true
	label.visible = true
	continue1.visible = true
	ms_ewell_head_shot.visible = true
	label.text = "Welcome Carl, I see you are here for your job interview..."

#Continue Code
func _on_continue_pressed():
	if clickcount == 0:
		#print("1")
		label.text = "Here are the details of the job:"
		clickcount += 1
	elif clickcount == 1:
		#print("2")
		label.text = "The pay is very high, $10,000,000 a year."
		clickcount += 1
	elif clickcount == 2:
		label.text = "There is ONE Catch though..."
		#print("3")
		clickcount += 1
	elif clickcount == 3:
		label.text = "You ABSOLUTLY cannot tell ANYONE what you do inside."
		#print("3")
		clickcount += 1
	elif clickcount == 4:
		label.text = "Do you choose to join the Self Family?"
		continue1.visible = false
		no_button.visible = true
		yes_button.visible = true
		

func _on_yes_button_pressed():
	label.text = "Amazing! We are looking forward to having you at SELF."
	no_button.visible = false
	yes_button.visible = false
	yes_timer.start()


func _on_no_button_pressed():
	label.text = "Very well. We will see you out now."
	no_button.visible = false
	yes_button.visible = false
	no_timer.start()

func _on_yes_timer_timeout():
	get_tree().change_scene_to_file("res://Scenes/jobstart.tscn")

func _on_no_timer_timeout():
	pass # Replace with function body.
