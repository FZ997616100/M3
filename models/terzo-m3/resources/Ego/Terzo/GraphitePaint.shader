shader_type spatial;
render_mode unshaded;

varying vec3 panel_normal;

void vertex() {
    panel_normal = NORMAL;
}

void fragment() {
    vec3 normal = normalize(panel_normal);
    float light = smoothstep(-0.5, 0.9, dot(normal, normalize(vec3(0.45, 1.0, 0.35))));
    vec3 paint = mix(vec3(0.17, 0.17, 0.185), vec3(0.37, 0.36, 0.37), light);
    ALBEDO = OUTPUT_IS_SRGB ? paint : pow(paint, vec3(2.2));
}
