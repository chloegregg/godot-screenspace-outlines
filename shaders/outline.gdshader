shader_type spatial;
render_mode unshaded;

const vec3 sentinel_1 = vec3(1.0, 0.0, 0.0);
const vec3 sentinel_2 = vec3(0.0, 1.0, 0.0);

void fragment() {
	if ((CAMERA_VISIBLE_LAYERS & 2u) != 0u) {
		ALBEDO = sentinel_1;
	} else if ((CAMERA_VISIBLE_LAYERS & 4u) != 0u) {
		ALBEDO = sentinel_2;
	} else {
		ALPHA = 0.0;
	}
}