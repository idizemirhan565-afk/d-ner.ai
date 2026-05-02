extends Node2D

var gold := 0
var income_per_sec := 1
var mine_level := 1
var shop_level := 0

@onready var gold_label: Label = $CanvasLayer/GoldLabel
@onready var income_label: Label = $CanvasLayer/IncomeLabel
@onready var mine_button: Button = $CanvasLayer/MineButton
@onready var shop_button: Button = $CanvasLayer/ShopButton
@onready var timer: Timer = $Timer

func _ready() -> void:
	mine_button.pressed.connect(_on_mine_upgrade)
	shop_button.pressed.connect(_on_shop_upgrade)
	timer.timeout.connect(_on_tick)
	_refresh_ui()

func _on_tick() -> void:
	gold += income_per_sec
	_refresh_ui()

func _on_mine_upgrade() -> void:
	var cost := 10 * mine_level
	if gold >= cost:
		gold -= cost
		mine_level += 1
		income_per_sec += 1
	_refresh_ui()

func _on_shop_upgrade() -> void:
	var cost := 30 + (shop_level * 25)
	if gold >= cost:
		gold -= cost
		shop_level += 1
		income_per_sec += 3
	_refresh_ui()

func _refresh_ui() -> void:
	gold_label.text = "Altın: %d" % gold
	income_label.text = "Saniyelik Gelir: %d" % income_per_sec
	mine_button.text = "Kazmayı Güçlendir (Maliyet: %d)" % (10 * mine_level)
	shop_button.text = "Bakkal Aç (Maliyet: %d)" % (30 + (shop_level * 25))
