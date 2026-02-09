shader_type canvas_item;

const vec4 sentinel_1 = vec4(1.0, 0.0, 0.0, 1.0);
const vec4 sentinel_2 = vec4(0.0, 1.0, 0.0, 1.0);

uniform sampler2D outline_texture_1: repeat_disable, source_color;
uniform sampler2D outline_texture_2: repeat_disable, source_color;
uniform int radius: hint_range(1, 10, 1);
uniform vec4 outline_colour: source_color;
uniform float outline_resolution_scale = 1.0;

void fragment() {
	if (texture(outline_texture_1, SCREEN_UV) != sentinel_1 || texture(outline_texture_2, SCREEN_UV) != sentinel_2) {
		bool outlined = false;
		for (int xo = -radius; xo <= radius; xo++) {
			for (int yo = -radius; yo <= radius; yo++) {
				vec2 sample_pos = SCREEN_UV + outline_resolution_scale * SCREEN_PIXEL_SIZE * vec2(ivec2(xo, yo));
				vec4 sample_1 = texture(outline_texture_1, sample_pos);
				vec4 sample_2 = texture(outline_texture_2, sample_pos);
				if (sample_1 == sentinel_1 && sample_2 == sentinel_2) {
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