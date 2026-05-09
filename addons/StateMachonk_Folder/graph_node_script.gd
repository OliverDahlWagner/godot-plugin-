extends GraphNode

func _ready():
	call_deferred("_setup_slots")


func _setup_slots():
	var i = 0

	for child in get_children():
		if child is Label:
			set_slot(i, true, 0, Color.WHITE, true, 0, Color.WHITE)
			i += 1
