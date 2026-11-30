extends GDDInit
class_name YourGDDInit

func _registering_dependencies(di: DI) -> void:
	di.provide_factory(&'your_init_test', func():
		return 'hi mom!';
	)

func _ready(di: DI) -> void:
	var first_half: String = di.inject(&'initializer_test_value')
	var second_half: String = di.inject(&'your_init_test')

	di.provide_factory(&'your_ready_test', func():
		return "%s: %s" % [first_half, second_half]
	)
