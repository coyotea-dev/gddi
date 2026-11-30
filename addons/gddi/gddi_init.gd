## Abstract initialization hook for registering dependencies at startup.
@abstract
class_name GDDInit
extends RefCounted

## Register startup dependencies.
func _registering_dependencies(di: DI) -> void: pass

## Post initialization callback, after each startup dependency was registered.
func _ready(di: DI) -> void: pass