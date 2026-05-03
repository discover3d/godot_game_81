extends Node2D

@export_group("Reference nodes")
@export var question_label : RichTextLabel
@export var question_counter : RichTextLabel
@export var http_request : HTTPRequest
@export var answer_buttons : Array[Button]

@export_group("API settings")
@export var api_url = 'http://127.0.0.1:5000/'
@export var questions_endpoint = 'quiz/questions'

var questions = []
var quiz_round = null

func _ready():
	# Connect signals from buttons.
	for button in answer_buttons:
		button.correct_answer_selected.connect(_on_correct_answer)
	# Fetch question data from API.
	http_request.timeout = 10
	http_request.request_completed.connect(_parse_question_data)
	http_request.request(api_url + questions_endpoint)
	
func _parse_question_data(_result, response_code, _headers, body):
	if response_code == 200:
		var json = JSON.parse_string(body.get_string_from_utf8())
		questions = json['questions']
		# Start the game.
		quiz_round = 0
		_set_question()
	elif response_code == 408:
		print('Request to server timed out')
	else:
		print('Request to server failed with error code: ' + str(response_code))
		
func _set_question():
	# Enable all answer buttons.
	for answer in answer_buttons:
		answer.disabled = false
	# Update question counter.
	question_counter.clear()
	question_counter.add_text(str(quiz_round + 1) + '/' + str(questions.size()))
	# Set question text.
	var question = questions[quiz_round]
	question_label.clear()
	question_label.add_text(question['q'])
	# Set 4 answers.
	for i in range(question['a'].size()):
		var is_correct = false
		if i == int(question['k']):
			is_correct = true
		answer_buttons[i].set_answer_data(question['a'][i], is_correct)

func _on_correct_answer():
	if quiz_round == (questions.size() - 1):
		print('Chicken winner!')
	else:
		quiz_round = quiz_round + 1
		_set_question()
		
	

func _on_button_power_50_50() -> void:
	var correct_index = int(questions[quiz_round]['k'])
	var wrong_indices = []
	for i in range(questions[quiz_round]['a'].size()):
		if i == correct_index:
			continue
		else:
			wrong_indices.append(i)
	var random_wrong_index = wrong_indices[randi() % wrong_indices.size()]
	for i in range(answer_buttons.size()):
		if i != correct_index && i != random_wrong_index:
			answer_buttons[i].disabled = true
