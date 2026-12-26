shader_type canvas_item;

uniform float speed : hint_range(0.5, 10.0) = 3.0;
uniform float amplitude : hint_range(0.0, 0.03) = 0.006;
uniform float frequency : hint_range(5.0, 60.0) = 24.0;

void fragment() {
	vec2 uv = UV;
	uv.x += sin(uv.y * frequency + TIME * speed) * amplitude;
	COLOR = texture(TEXTURE, uv);
}
