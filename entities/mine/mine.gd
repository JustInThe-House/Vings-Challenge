extends Area3D
# if collide with player, remove self, create explosion, and knockback player
# has a roaming mode, where if you are nearby it but it is not on screen, it will move towards you 
# roaming mode happens after a certain point (maybe after collecting 25% the plushies)
# should be a split second before explosion, so that it knocks back player more

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
