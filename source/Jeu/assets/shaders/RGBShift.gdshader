shader_type canvas_item;
uniform sampler2D screen:hint_screen_texture;
uniform float force:hint_range(0.0, 0.005, 0.0001);
uniform vec2 rshift=vec2(0, 3);


void fragment() {
	COLOR.r = texture(screen, SCREEN_UV+vec2(0.0, force)).r;
	COLOR.g = texture(screen, SCREEN_UV+vec2(force, 0.0)).g;
	COLOR.b = texture(screen, SCREEN_UV+vec2(-force, -force)).b;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
