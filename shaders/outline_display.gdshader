shader_type canvas_item;

const vec4 sentinel = vec4(1.0, 0.0, 0.0, 1.0);

uniform sampler2D outline_texture: repeat_disable, source_color, filter_linear;
uniform int radius: hint_range(1, 10, 1);
uniform vec4 outline_colour: source_color;
uniform float outline_resolution_scale = 1.0;

void fragment() {
	if (texture(outline_texture, SCREEN_UV) != sentinel) {
		bool outlined = false;
		for (int xo = -radius; xo <= radius; xo++) {
			for (int yo = -radius; yo <= radius; yo++) {
				vec4 sample = texture(outline_texture, SCREEN_UV + outline_resolution_scale * SCREEN_PIXEL_SIZE * vec2(ivec2(xo, yo)));
				if (sample == sentinel) {
					COLOR = outline_colour;
					outlined = true;
					break;
				}
			}
			if (outlined) {
				break;
			}
		}
	}
}