shader_type canvas_item;

varying float time;
varying float rnd;

uniform float w;

void vertex() {
	// Called for every vertex the material is visible on.
}

// https://godotshaders.com/snippet/random-value/
float random(vec2 uv) {
	vec3 p3 = fract(vec3(uv.xyx) * 0.1031 * TIME);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

void fragment() {
	rnd = step(0.5, sin(random(floor((UV) * w))));
	COLOR = vec4(rnd, rnd, rnd, COLOR.a);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
