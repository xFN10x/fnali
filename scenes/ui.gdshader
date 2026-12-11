shader_type canvas_item;

// If you intend to read from mipmaps with `textureLod()` LOD values greater than `0.0`,
// use `filter_nearest_mipmap` instead. This shader doesn't require it.
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform float static_factor = 100.0;
uniform float g = 100.0;

// https://godotshaders.com/snippet/random-value/
float random(vec2 uv) {
	vec3 p3 = fract(vec3(uv.xyx) * 0.1031 * TIME);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

void fragment() {
	vec2 screen_coords = SCREEN_UV / SCREEN_PIXEL_SIZE;
	vec2 snapped_coords = floor(screen_coords / g) * g;
	COLOR = texture(screen_texture, SCREEN_UV + (SCREEN_PIXEL_SIZE * -vec2((random(snapped_coords) - 0.5 ) * static_factor,0))) ;
}
