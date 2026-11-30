extends GDDInit
class_name MyGDDInit

func _registering_dependencies(di: DI) -> void:
	di.provide_factory(&'initializer_test_value', func():
		return 'initialized'
	)

func _ready(di: DI) -> void:
	di.provide_factory(&'initializer_ready_value', func():
		return 'on_ready_%s' % di.inject(&'initializer_test_value')
	)
