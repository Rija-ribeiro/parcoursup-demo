@abstract
class_name Math extends Object

static func cos_alfa(a:Vector2, b:Vector2) -> float:
	return a.dot(b)/sqrt(a.length_squared()*b.length_squared())

static func find_jump(a:Vector2, v:float, p:Vector2) -> Vector2:
	var A := a.length_squared()*0.25
	var B := -(p.x*a.x + p.y*a.y) - v*v
	var C := p.length_squared()
	var D := B*B-4.0*A*C
	if D<0: return Vector2.ZERO
	var T := -(B-sqrt(D))/(2.0*A)
	var t := sqrt(T)
	return p/t-t*0.5*a
	#14* 3+ 7- 3/ 2sqrt <

static func to_bits(n:int) -> Array[int]:
	var a:Array[int]
	for _i in 63:
		a.append(n%2)
		n = n>>1
	return a

static func snap_angle(vec:Vector2, parts:float, offset:=0.0, normalized:=true) -> Vector2:
	var angle := vec.angle()
	angle -= offset
	angle *= parts/(2*PI)
	angle = round(angle)
	angle *= 2*PI/parts
	angle += offset
	var result = Vector2.from_angle(angle)
	if not normalized:
		result *= vec.length()
	return result
