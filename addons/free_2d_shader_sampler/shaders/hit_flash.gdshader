// Hit Flash (sprite)
// Flashes a sprite a solid color when it takes damage.
// Set flash_amount to 1 on hit, then fade it back to 0 (see demo/demo.gd).
shader_type canvas_item;

uniform vec4 flash_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float flash_amount : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec4 base = texture(TEXTURE, UV);
	COLOR = vec4(mix(base.rgb, flash_color.rgb, flash_amount), base.a);
}
