// Snow (overlay)
// Three layers of drifting snowflakes that sway as they fall.
// Put it on a ColorRect over the area. No textures needed.
shader_type canvas_item;

uniform vec4 snow_color : source_color = vec4(1.0, 1.0, 1.0, 0.95);
// Flakes per screen height (bigger = more, smaller flakes).
uniform float density : hint_range(2.0, 60.0) = 12.0;
uniform float speed : hint_range(0.0, 2.0) = 0.25;
uniform float sway : hint_range(0.0, 1.0) = 0.35;
// Wind pushes flakes sideways. Negative blows left.
uniform float wind : hint_range(-1.0, 1.0) = 0.1;
uniform float flake_size : hint_range(0.05, 0.45) = 0.22;
// Set to the ColorRect's size so flakes stay round.
uniform vec2 rect_size = vec2(1280.0, 720.0);

vec2 hash2(vec2 p) {
	p = vec2(dot(p, vec2(127.1, 311.7)), dot(p, vec2(269.5, 183.3)));
	return fract(sin(p) * 43758.5453);
}

void fragment() {
	float aspect = rect_size.x / rect_size.y;
	float snow = 0.0;
	for (int i = 0; i < 3; i++) {
		float layer = float(i);
		float cells = density * (1.0 + layer * 0.8);
		float depth = 1.0 - layer * 0.3;
		vec2 p = vec2(UV.x * aspect, UV.y) * cells;
		p.y -= TIME * speed * cells * (1.0 - layer * 0.25);
		p.x -= TIME * wind * cells * 0.5;
		p.x += sin(TIME * 1.3 + p.y * 0.35 + layer * 2.0) * sway;
		vec2 cell = floor(p) + vec2(layer * 37.0);
		vec2 rnd = hash2(cell);
		vec2 f = fract(p) - 0.5 - (rnd - 0.5) * 0.6;
		float r = flake_size * (0.55 + rnd.x * 0.45) * (1.0 - layer * 0.2);
		float flake = smoothstep(r, r * 0.35, length(f));
		float present = step(0.35, hash2(cell + 17.0).y);
		snow = max(snow, flake * present * depth);
	}
	COLOR = vec4(snow_color.rgb, snow * snow_color.a);
}
