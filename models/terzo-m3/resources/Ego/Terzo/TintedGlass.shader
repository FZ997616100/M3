shader_type spatial;
// A depth prepass masks the cabin behind the overlapping canopy panels in GLES2.
render_mode unshaded, cull_back, depth_draw_never;

void fragment() {
    vec3 view = normalize(VIEW);
    vec3 normal = normalize(NORMAL);
    vec3 reflected = normalize((CAMERA_MATRIX * vec4(reflect(-view, normal), 0.0)).xyz);
    float incidence = clamp(dot(normal, view), 0.0, 1.0);
    float fresnel = pow(1.0 - incidence, 4.0);
    float roof_reflection = pow(max(dot(reflected, normalize(vec3(0.412, 0.788, 0.458))), 0.0), 19.0);
    float sky = smoothstep(-0.10, 0.94, reflected.y);
    vec3 tint = mix(vec3(0.059, 0.065, 0.073), vec3(0.14, 0.155, 0.172), sky);
    tint += roof_reflection * vec3(0.105, 0.104, 0.098);
    vec3 linear = pow((tint + vec3(0.055)) / 1.055, vec3(2.4));
    ALBEDO = OUTPUT_IS_SRGB ? tint : linear;
    ALPHA = mix(0.29, 0.65, fresnel) + 0.10 * roof_reflection;
}
