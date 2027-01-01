extends SceneTree
## Finds and runs all tests in res://tests.
## The exit code is 0 if all tests pass. The exit code is 1 if a test fails.

const TEST_DIR: String = "res://tests"
const TestCaseScript: GDScript = preload("res://tests/test_case.gd")


## Records script errors. Without this, a script error stops a test silently.
class ErrorRecorder extends Logger:
	var errors: Array[String] = []

	func _log_error(_function: String, file: String, line: int, code: String,
			rationale: String, _editor_notify: bool, error_type: int,
			_script_backtraces: Array[ScriptBacktrace]) -> void:
		if error_type == ERROR_TYPE_SCRIPT:
			var text: String = rationale if rationale != "" else code
			errors.append("Script error at %s:%d: %s" % [file, line, text])


var _recorder: ErrorRecorder = ErrorRecorder.new()
var _passed: int = 0
var _failed: int = 0


func _initialize() -> void:
	OS.add_logger(_recorder)
	for file_name: String in DirAccess.get_files_at(TEST_DIR):
		if file_name.begins_with("test_") and file_name.ends_with(".gd") \
				and file_name != "test_case.gd":
			_run_file(TEST_DIR.path_join(file_name))
	OS.remove_logger(_recorder)

	print("%d passed, %d failed" % [_passed, _failed])
	if _passed + _failed == 0:
		print("No tests found.")
	quit(0 if _failed == 0 and _passed > 0 else 1)


func _run_file(path: String) -> void:
	_recorder.errors.clear()
	var script: GDScript = load(path) as GDScript
	if script == null or not script.can_instantiate():
		_report(path, ["Cannot load the test file."] + _recorder.errors)
		return
	if script.get_base_script() != TestCaseScript:
		_report(path, ["The test file must extend TestCase."])
		return

	for method: Dictionary in script.get_script_method_list():
		var method_name: String = method["name"]
		if method_name.begins_with("test_"):
			_run_method(script, path, method_name)


func _run_method(script: GDScript, path: String, method_name: String) -> void:
	_recorder.errors.clear()
	# Each test gets a new instance. Thus tests cannot change each other.
	var test: TestCaseScript = script.new()
	test.before_each()
	test.call(method_name)

	var problems: Array = test.failures + _recorder.errors
	if test.check_count == 0 and problems.is_empty():
		problems.append("The test has no checks.")
	_report("%s :: %s" % [path.get_file(), method_name], problems)


func _report(title: String, problems: Array) -> void:
	if problems.is_empty():
		_passed += 1
		print("PASS  ", title)
		return
	_failed += 1
	print("FAIL  ", title)
	for problem: Variant in problems:
		print("      ", problem)
