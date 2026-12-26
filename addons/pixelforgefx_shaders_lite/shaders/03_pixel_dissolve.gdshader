shader_type canvas_item;

uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform float pixel_grid : hint_range(8.0, 128.0) = 32.0;

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

void fragment() {
	vec4 c = texture(TEXTURE, UV);
	vec2 cell = floor(UV * pixel_grid);
	float n = hash21(cell);
	if (n < progress) {
		discard;
	}
	COLOR = c;
}
