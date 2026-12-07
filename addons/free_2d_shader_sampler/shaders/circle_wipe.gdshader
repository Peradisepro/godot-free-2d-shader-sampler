// Circle Wipe (transition)
// A classic "iris" that closes in on a point and covers the screen.
// Put it on a ColorRect that covers the screen, then animate `progress`
// from 0 (fully open) to 1 (fully covered), change scenes, and go back to 0.
shader_type canvas_item;

uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform vec4 color : source_color = vec4(0.05, 0.05, 0.09, 1.0);
// Where the circle closes to (0,0 = top-left, 1,1 = bottom-right). Try the player's position.
uniform vec2 center = vec2(0.5, 0.5);
// Edge softness, as a fraction of the screen height.
uniform float softness : hint_range(0.0, 0.2) = 0.01;
// Set to the ColorRect's size so the circle stays round.
uniform vec2 rect_size = vec2(1280.0, 720.0);

void fragment() {
	vec2 aspect = vec2(rect_size.x / rect_size.y, 1.0);
	float dist = length((UV - center) * aspect);
	// The farthest corner from the center, so the wipe always starts fully open.
	float max_dist = length(max(center, vec2(1.0) - center) * aspect);
	float radius = (1.0 - progress) * (max_dist + softness);
	float cover = smoothstep(radius - softness, radius + softness, dist);
	if (progress >= 1.0) {
		cover = 1.0;
	}
	COLOR = vec4(color.rgb, color.a * cover);
}
