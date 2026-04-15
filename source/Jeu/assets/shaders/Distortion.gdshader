shader_type canvas_item;
uniform sampler2D screen:hint_screen_texture;
uniform float force:hint_range(0.0, 1.0, 0.1);

float sin_over_time(float x, float tm){return sin(x)*sin(TIME*tm);}
// -1..1

float f(float x, float y){
	return (
	sin_over_time(10.0*x, 0.5) +
	sin_over_time(7.0*y, 0.25)
	)/4.0;
}
//-0.5..0.5

void fragment() {
	vec2 CENTRED_SCREEN_UV = SCREEN_UV-vec2(0.5); // -0.5..0.5
	float x = CENTRED_SCREEN_UV.x;
	float y = CENTRED_SCREEN_UV.y;
	vec2 v = vec2(f(x, y), f(y, x)); //-0.5..0.5
	v *= force; //-0.5*force..0.5*force
	v = CENTRED_SCREEN_UV+v; // -0.5(1+force)..0.5(1+force)
	v /= 1.0+force; // -0.5..0.5
	v += vec2(0.5); // 0..1
	float a = COLOR.a;
	COLOR = texture(screen,v);
	COLOR.a = a;
}