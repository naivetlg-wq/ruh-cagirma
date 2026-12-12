shader_type canvas_item;

// Sinematik karartma kenarları + film greni + korku anlarında renk tonu.
uniform float vignette = 0.7;
uniform float grain = 0.06;
uniform float pulse = 0.0;
uniform vec4 tint : source_color = vec4(0.0, 0.0, 0.0, 0.0);

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec2 uv = UV;
	vec2 c = (uv - 0.5) * vec2(1.0, 1.35);
	float d = length(c);
	float v = smoothstep(0.28, 0.95, d) * vignette + pulse * smoothstep(0.1, 0.75, d);
	float n = hash(floor(uv * vec2(540.0, 960.0)) + floor(TIME * 24.0) * 1.7);
	float g = (n - 0.5) * grain;
	vec3 base = tint.rgb;
	float a = clamp(v + tint.a * 0.55, 0.0, 1.0);
	vec3 col = mix(vec3(0.0), base, tint.a / max(a, 0.001) * 0.55);
	COLOR = vec4(col + vec3(max(g, 0.0)) * 1.5, clamp(a + abs(g), 0.0, 1.0));
}
