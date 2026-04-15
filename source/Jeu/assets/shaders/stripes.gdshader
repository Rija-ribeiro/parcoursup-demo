shader_type canvas_item;
uniform float l;

void fragment() {
	vec2 uv = screen_uv_to_sdf(UV);
	if (mod(uv.x+uv.y, l)*2.0>l) {
		COLOR = vec4(0.0);
	}
}