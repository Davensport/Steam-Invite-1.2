extends Control

@onready var lobby_id_label = $VBoxContainer/LobbyIDLabel
@onready var invite_btn = $VBoxContainer/InviteBtn
@onready var player_list = $VBoxContainer/PlayerList
@onready var start_btn = $VBoxContainer/StartBtn

func _ready():
	print("LobbyMenu: Ready.")
	
	start_btn.visible = multiplayer.is_server()
	#_connect_to_network()

func _connect_to_network():
	var net = NetworkManager.active_network
	if net:
		if net._hosted_lobby_id != 0:
			_update_lobby_id(net._hosted_lobby_id)
		
		if not net.players.is_empty():
			_update_player_list(net.players)
			
		if not net.lobby_code_generated.is_connected(_update_lobby_id):
			net.lobby_code_generated.connect(_update_lobby_id)
		if not net.player_list_changed.is_connected(_update_player_list):
			net.player_list_changed.connect(_update_player_list)

func _update_lobby_id(id):
	lobby_id_label.text = "Lobby ID: %s" % str(id)

func _update_player_list(players_dict):
	for child in player_list.get_children():
		child.queue_free()
	
	for id in players_dict:
		var label = Label.new()
		label.text = players_dict[id]
		player_list.add_child(label)

func _on_invite_pressed():
	print("DEBUG: Invite button pressed! Opening Overlay...")
	Steam.activateGameOverlay("LobbyInvite")
