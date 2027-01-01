class_name TestCase
extends RefCounted
## Base class for all tests.
## Put tests in files with the name test_*.gd.
## Start the name of each test method with test_.

var failures: Array[String] = []
var check_count: int = 0


## Runs before each test method.
func before_each() -> void:
	pass


func check_true(condition: bool, message: String = "Expected true.") -> void:
	check_count += 1
	if not condition:
		failures.append(message)


func check_false(condition: bool, message: String = "Expected false.") -> void:
	check_true(not condition, message)


func check_eq(actual: Variant, expected: Variant, message: String = "") -> void:
	var is_equal: bool = typeof(actual) == typeof(expected) and actual == expected
	var details: String = "Expected %s. Got %s." % [var_to_str(expected), var_to_str(actual)]
	check_true(is_equal, (message + " " + details).strip_edges())
