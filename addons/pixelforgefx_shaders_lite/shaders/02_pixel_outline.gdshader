shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(0.08, 0.06, 0.12, 1.0);
uniform float width : hint_range(0.0, 4.0) = 1.0;

void fragment() {
	vec4 c = texture(TEXTURE, UV);
	vec2 px = TEXTURE_PIXEL_SIZE * width;
	float a = max(
		max(texture(TEXTURE, UV + vec2(px.x, 0.0)).a, texture(TEXTURE, UV - vec2(px.x, 0.0)).a),
		max(texture(TEXTURE, UV + vec2(0.0, px.y)).a, texture(TEXTURE, UV - vec2(0.0, px.y)).a)
	);
	COLOR = c.a > 0.1 ? c : (a > 0.1 ? outline_color : vec4(0.0));
}
