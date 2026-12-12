shader_type spatial;
render_mode unshaded, blend_add, depth_draw_never, cull_disabled, shadows_disabled;

// Mum alevi: dikey eksende kameraya dönen, titreyen gerçekçi alev.
uniform float intensity = 1.0;
uniform float seed = 0.0;
uniform vec3 tint = vec3(1.0, 1.0, 1.0);

void vertex() {
	// Y ekseninde billboard
	vec3 cam_right = normalize(vec3(INV_VIEW_MATRIX[0].x, 0.0, INV_VIEW_MATRIX[0].z));
	vec3 up = vec3(0.0, 1.0, 0.0);
	vec3 fwd = normalize(cross(cam_right, up));
	mat4 bb = mat4(vec4(cam_right, 0.0), vec4(up, 0.0), vec4(fwd, 0.0), MODEL_MATRIX[3]);
	float sway = (sin(TIME * 7.0 + seed) * 0.6 + sin(TIME * 13.0 + seed * 3.1) * 0.4) * 0.012;
	VERTEX.x += sway * (UV.y < 0.5 ? 1.0 : 0.0) * (1.0 - UV.y);
	MODELVIEW_MATRIX = VIEW_MATRIX * bb;
}

void fragment() {
	float y = 1.0 - UV.y;          // 0 alt, 1 üst
	float x = (UV.x - 0.5) * 2.0;
	float t = TIME + seed;
	float flick = sin(t * 11.0) * 0.04 + sin(t * 23.0 + 1.3) * 0.025 + sin(t * 37.0) * 0.015;
	x -= flick * y * 2.2;
	float h = 0.78 + 0.08 * sin(t * 5.3) + 0.05 * sin(t * 17.0);
	float yy = y / h;
	float w = 0.42 * pow(clamp(1.0 - yy, 0.0, 1.0), 0.75) * smoothstep(0.0, 0.16, yy + 0.02);
	float d = abs(x) / max(w, 0.001);
	float body = (1.0 - smoothstep(0.35, 1.0, d)) * step(yy, 1.0) * smoothstep(0.0, 0.05, yy);
	float core = (1.0 - smoothstep(0.0, 0.55, d)) * (1.0 - smoothstep(0.15, 0.6, yy));
	vec3 outer = vec3(1.0, 0.42, 0.08);
	vec3 mid = vec3(1.0, 0.72, 0.30);
	vec3 inner = vec3(1.0, 0.95, 0.78);
	vec3 col = mix(outer, mid, smoothstep(0.0, 0.7, 1.0 - d));
	col = mix(col, inner, core);
	float blue = (1.0 - smoothstep(0.0, 0.22, yy)) * body * 0.7;
	col = mix(col, vec3(0.25, 0.4, 1.0), blue);
	float halo = 0.22 * exp(-(x * x * 2.5 + (y - 0.3) * (y - 0.3) * 6.0));
	float a = clamp(body + halo, 0.0, 1.0) * intensity;
	ALBEDO = col * tint * (1.4 + core * 1.2);
	ALPHA = a;
}
