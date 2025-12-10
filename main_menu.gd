extends Control

@onready var host_btn = $VBoxContainer/HostBtn
@onready var join_btn = $VBoxContainer/JoinBtn

func _ready():
	print("Using Steam!")
	SteamManager.initialize_steam()
	print("Steam Initialized!")
	NetworkManager.active_network_type = NetworkManager.MULTIPLAYER_NETWORK_TYPE.STEAM
	

func _on_host_pressed():
	GameManager.become_host()
