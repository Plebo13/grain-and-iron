extends "res://tests/test_case.gd"
## Makes sure that the test runner finds and runs tests.


func test_runner_works() -> void:
	check_eq(1 + 1, 2)
