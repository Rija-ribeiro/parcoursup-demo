shader_type canvas_item;
uniform sampler2D noise;
uniform float force:hint_range(0.0, 0.3, 0.001);

void fragment() {
	if (texture(noise, UV).r >= force){
		COLOR = vec4(0);
	}
	else{
		COLOR = vec4(0, 0, 0, 0.75);
		if (abs(texture(noise, UV).r-force)<0.01){
			int number = int(mod(texture(noise, UV).r*100000.0, 30.0));
			if (number<3){
				COLOR[number] = 1.0;
			}
		}
	}
}
