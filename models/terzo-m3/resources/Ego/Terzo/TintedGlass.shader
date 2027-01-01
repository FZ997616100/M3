shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_alpha_prepass;

void fragment() {
    float edge = pow(1.0 - abs(dot(normalize(NORMAL), normalize(VIEW))), 3.0);
    vec3 tint = mix(vec3(0.075, 0.083, 0.094), vec3(0.18, 0.19, 0.20), edge);
    ALBEDO = OUTPUT_IS_SRGB ? tint : pow(tint, vec3(2.2));
    ALPHA = 0.80;
}
