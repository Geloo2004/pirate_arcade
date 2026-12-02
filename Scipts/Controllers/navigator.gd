extends Object

class_name Navigator

# all ai_ships. Every ship uses its own navigation algorithm.
# Navigator merely provides influence of external factors like repulsion and currents
# Whenver ship dies it's 
var ships: Array[Ship]

# 
var repulsion_vectors: Array[Vector2]

# TODO: currents/trade winds

# ships notify navigator through events
# navigator controls them using ship.navigate from a separate thread or not?

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
# returns assigned index, that will be removed upon death
func add_ship(new_ship: Ship) -> void:
	print("ship heard")
	ships.append(new_ship)
	return

func remove_ship(new_ship: Ship) -> void:
	# call_deferred() delete the ship from the list 
	ships.remove_at(new_ship.navigator_index)
	return
	
func _update_repulsion_vectors() -> void:
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# 1st delete dead ships
	# 2nd update next positions
	# 3rd calculate repulsion for ai_ship[i]
	# 4th navigate the ai_ship[i]
	print('a')
	for i in ai_ships:
		ships[i].navigate(Vector2.ZERO)
	return
