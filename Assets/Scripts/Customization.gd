extends Node2D

@onready var PlayerCam = $Player/Camera2D
@onready var pickers := {
	"Head": $VBoxContainer/Head/HeadPicker,
	"Body": $VBoxContainer/Body/BodyPicker,
	"Scarf": $VBoxContainer/Scarf/ScarfPicker,
	"Eyes": $VBoxContainer/Eyes/EyesPicker,
	"Outline": $VBoxContainer/Outline/OutlinePicker
}
@onready var Character := $Player/Character

func _ready():
	PlayerCam.enabled = false
	GameManager.PlayerBody.set_physics_process(false)
	GameManager.Customization = self
	load_customization()

func _on_head_picker_color_changed(color):
	Character.set_color("Head", color)

func _on_body_picker_color_changed(color):
	Character.set_color("Body", color)

func _on_scarf_picker_color_changed(color):
	Character.set_color("Scarf", color)

func _on_eyes_picker_color_changed(color):
	Character.set_color("Eyes", color)

func _on_outline_picker_color_changed(color):
	Character.set_color("Outline", color)

func _on_save_button_pressed():
	ButtonSound.play()
	save_customization()

func save_customization():
	var config_file := ConfigFile.new()
	for part in pickers.keys():
		config_file.set_value("Customization", part, pickers[part].color)
	
	var error := config_file.save(GameManager.save_path)
	if error != OK:
		print("Save customization error: ", error)
	else:
		print("Customization saved successfully!")

func load_customization():
	var config_file := ConfigFile.new()
	var error := config_file.load(GameManager.save_path)

	if error != OK:
		print("Load customization error: ", error)
		# fallback to white
		for part in pickers.keys():
			pickers[part].color = Color.WHITE
			Character.set_color(part, Color.WHITE)
		return

	for part in pickers.keys():
		var color: Color = config_file.get_value("Customization", part, Color.WHITE)
		pickers[part].color = color
		Character.set_color(part, color)

func _on_continue_button_pressed():
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/Levels/Level 0.tscn")
	TimeCounter.visible = true
	GameManager.StopWatch.Running = true
	Potato_Counter.visible = true
	Health_Counter.visible = true
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	
	var BackgroundSound = BgMusic
	BackgroundSound.stream = preload("res://Assets/Sounds/a-little-quirky-167769.mp3")
	BackgroundSound.volume_db = db
	BgMusic.play()
	BgMusic.stream.loop = true
	var DeathSound = DyingSoundEffect
	DeathSound.stream = preload("res://Assets/Sounds/roblox-death-sound-effect.mp3")
	DeathSound.volume_db = db + 30

func _on_back_pressed():
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/StartMenu.tscn")
