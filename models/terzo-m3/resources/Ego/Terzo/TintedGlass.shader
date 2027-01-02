shader_type spatial;
// Leave the cabin visible through the tinted surface in GLES2.
render_mode unshaded, cull_back, depth_draw_never;

uniform sampler2D studio_reflection : hint_black;

vec2 reflection_uv(vec3 ray) {
    vec3 octant = ray / dot(abs(ray), vec3(1.0));
    vec2 uv = octant.xz;
    if (octant.y < 0.0) {
        uv = (1.0 - abs(uv.yx)) * mix(vec2(-1.0), vec2(1.0), step(vec2(0.0), uv));
    }
    return uv * 0.5 + 0.5;
}

void fragment() {
    vec3 view = normalize(VIEW);
    vec3 normal = normalize(NORMAL);
    vec3 reflected = normalize((CAMERA_MATRIX * vec4(reflect(-view, normal), 0.0)).xyz);
    float incidence = clamp(dot(normal, view), 0.0, 1.0);
    float fresnel = pow(1.0 - incidence, 4.0);
    float roof_reflection = pow(max(dot(reflected, normalize(vec3(0.412, 0.788, 0.458))), 0.0), 19.0);
    float sky = smoothstep(-0.10, 0.94, reflected.y);
    vec3 tint = mix(vec3(0.059, 0.065, 0.073), vec3(0.14, 0.155, 0.172), sky);
    vec3 softbox = texture(studio_reflection, reflection_uv(reflected)).rgb;
    tint += roof_reflection * vec3(0.076, 0.075, 0.071);
    tint += softbox * (0.055 + 0.29 * fresnel);
    vec3 linear = pow((tint + vec3(0.055)) / 1.055, vec3(2.4));
    ALBEDO = OUTPUT_IS_SRGB ? tint : linear;
    ALPHA = mix(0.29, 0.65, fresnel) + 0.075 * roof_reflection + 0.13 * fresnel * softbox.g;
}
