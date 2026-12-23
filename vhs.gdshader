shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear;

uniform float uDistortion : hint_range(0.0, 1.0) = 0.12;
uniform float uTracking : hint_range(0.0, 5.0) = 1.0;
uniform float uChromaBleed : hint_range(0.0, 0.05) = 0.001;
uniform float uScanlines : hint_range(0.0, 1.0) = 0.28;
uniform float uNoise : hint_range(0.0, 1.0) = 0.11;
uniform float uVignette : hint_range(0.0, 1.0) = 0.4;

float rand(vec2 co) {
	return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}

vec2 barrelDistort(vec2 uv, float amt) {
	vec2 cc = uv - 0.5;
	float dist = dot(cc, cc);
	return uv + cc * dist * amt;
}

void fragment() {
	vec2 resolution = 1.0 / SCREEN_PIXEL_SIZE;
	vec2 uv = barrelDistort(SCREEN_UV, uDistortion);

	if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
		COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	} else {
		float wobble = sin(uv.y * 40.0 + TIME * 8.0) * 0.00007 * uTracking;
		float bandPos = fract(TIME * 0.12);
		float bandMask = smoothstep(0.05, 0.0, abs(uv.y - bandPos));
		float bandJitter = (rand(vec2(floor(uv.y * 160.0), floor(TIME * 30.0))) - 0.5) * 0.035 * bandMask * uTracking;

		float headSwitch = smoothstep(0.055, 0.0, 1.0 - uv.y);
		float tearOffset = (rand(vec2(floor(uv.y * 240.0), floor(TIME * 60.0))) - 0.5) * 0.06 * headSwitch * uTracking;

		vec2 sampleUv = vec2(clamp(uv.x + wobble + bandJitter + tearOffset, 0.0, 1.0), uv.y);
		float bleed = uChromaBleed * (1.0 + bandMask * 2.5);

		float r = texture(screen_texture, vec2(clamp(sampleUv.x + bleed, 0.0, 1.0), sampleUv.y)).r;
		float g = texture(screen_texture, sampleUv).g;
		float b = texture(screen_texture, vec2(clamp(sampleUv.x - bleed, 0.0, 1.0), sampleUv.y)).b;

		vec3 color = vec3(r, g, b);
		color = mix(color, vec3(dot(color, vec3(0.299, 0.587, 0.114))), 0.12);
		color *= vec3(1.03, 1.0, 0.96);

		float scanline = sin(uv.y * resolution.y * 1.5) * 0.5 + 0.5;
		color *= 1.0 - (1.0 - scanline) * uScanlines;

		float grain = (rand(uv * resolution + fract(TIME * 100.0)) - 0.5) * uNoise;
		float staticLine = step(0.996, rand(vec2(floor(uv.y * 220.0), floor(TIME * 45.0)))) * bandMask * 0.35;
		color += grain + staticLine;

		vec2 vigUv = uv - 0.5;
		float vig = 1.0 - dot(vigUv, vigUv) * uVignette * 2.4;
		color *= clamp(vig, 0.0, 1.0);

		COLOR = vec4(color, 1.0);
	}
}
