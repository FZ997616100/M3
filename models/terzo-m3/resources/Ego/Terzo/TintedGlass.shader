shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_alpha_prepass;

void fragment() {
    vec3 view = normalize(VIEW);
    vec3 normal = faceforward(normalize(NORMAL), -view, normalize(NORMAL));
    vec3 reflected = normalize((CAMERA_MATRIX * vec4(reflect(-view, normal), 0.0)).xyz);
    float grazing = pow(1.0 - clamp(dot(normal, view), 0.0, 1.0), 3.0);
    float sky = smoothstep(-0.1, 0.9, reflected.y);
    vec3 tint = mix(vec3(0.097, 0.105, 0.114), vec3(0.16, 0.17, 0.185), grazing);
    tint += sky * vec3(0.040, 0.042, 0.047);
    vec3 linear = pow((tint + vec3(0.055)) / 1.055, vec3(2.4));
    ALBEDO = OUTPUT_IS_SRGB ? tint : linear;
    ALPHA = 0.80;
}
