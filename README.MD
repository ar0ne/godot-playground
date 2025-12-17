# Cheatsheet

## How to update position to a target point in 2D

Vector2 position = {x, y}
Vector2 target   = {tx, ty}
	
Vector2 direction = (tx − x, ty − y)
	
length = sqrt(dx² + dy²)
normalized = (dx / length, dy / length)
lenght > 0
	
velocity = (nx × speed, ny × speed)
position += velocity × delta
