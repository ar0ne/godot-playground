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

## Basic velocity calculation

vx = cos(θ) * speed
vy = sin(θ) * speed

where

- Angle θ is in radians
- 0 radians points to the right (positive X)
- Positive rotation is counter-clockwise (standard math convention)

### 0° points upward (common in top-down games)

#### If 0° means up, then:

vx = sin(θ) * s
vy = -cos(θ) * s

#### Y-axis goes downward (screen coordinates)

Most 2D engines have Y increasing downward:

vx = cos(θ) * s
vy = sin(θ) * s   <- may need a minus sign


#### Angel in degrees

radians = degrees * (π / 180)

