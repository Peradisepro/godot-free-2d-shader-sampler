// Outline (sprite)
// Draws a colored outline around any sprite with transparency.
// Leave a few pixels of empty space around your sprite so the outline fits.
shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(1.0, 0.85, 0.2, 1.0);
uniform float width : hint_range(0.0, 16.0) = 3.0;
// 8 = fast, 16 = smoother outline on round shapes.
uniform int samples : hint_range(4, 32) = 16;

void fragment() {
	vec4 base = texture(TEXTURE, UV);
	float edge = 0.0;
	for (int i = 0; i < samples; i++) {
		float ang = 6.28318531 * float(i) / float(samples);
		vec2 off = vec2(cos(ang), sin(ang)) * width * TEXTURE_PIXEL_SIZE;
		edge = max(edge, texture(TEXTURE, UV + off).a);
	}
	vec4 outline = vec4(outline_color.rgb, outline_color.a * edge);
	COLOR = mix(outline, base, base.a);
}
