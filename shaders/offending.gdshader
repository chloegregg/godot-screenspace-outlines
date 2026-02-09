shader_type spatial;
render_mode unshaded;

void fragment() {
	if (UV.x < 0.5) {
		ALBEDO = vec3(1.0, 0.0, 0.0);
	} else {
		ALBEDO = vec3(0.0, 1.0, 0.0);
	}
}