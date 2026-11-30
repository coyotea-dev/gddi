extends Node

var on_enter_initialized: Variant
var on_ready_initialized: Variant

func _enter_tree() -> void:
	on_enter_initialized = GDDI.inject(&'your_ready_test')

func _ready() -> void:
	on_ready_initialized = GDDI.inject(&'your_ready_test')
