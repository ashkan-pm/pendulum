extends Control
## Phase 1 input and rendering smoke test; no gameplay behavior.

@onready var status_label: Label = $Center/Content/Status


func _on_test_button_toggled(toggled_on: bool) -> void:
	status_label.text = "Input received — ready" if toggled_on else "Tap or click to test input"
