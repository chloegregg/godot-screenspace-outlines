shader_type spatial;
render_mode unshaded;

void fragment() {
	if ((CAMERA_VISIBLE_LAYERS & 2u) != 0u) {
		ALBEDO = vec3(1.0, 0.0, 0.0);
	} else {
		ALPHA = 0.0;
	}
}