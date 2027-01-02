shader_type spatial;
render_mode unshaded, cull_back, depth_draw_never;

uniform sampler2D direct_reflection : hint_black;
uniform sampler2D soft_reflection : hint_black;

vec2 reflection_uv(vec3 ray) {
    vec3 octant = ray / dot(abs(ray), vec3(1.0));
    vec2 uv = octant.xz;
    if (octant.y < 0.0) {
        uv = (1.0 - abs(uv.yx)) * mix(vec2(-1.0), vec2(1.0), step(vec2(0.0), uv));
    }
    return uv * 0.5 + 0.5;
}

vec3 display_rgb(vec3 color) {
    return mix(color * 12.92, 1.055 * pow(color, vec3(1.0 / 2.4)) - 0.055,
        step(vec3(0.0031308), color));
}

void fragment() {
    vec3 view_space = normalize(VIEW);
    vec3 normal_space = normalize(NORMAL);
    vec3 normal = normalize((CAMERA_MATRIX * vec4(normal_space, 0.0)).xyz);
    vec3 ray = normalize((CAMERA_MATRIX * vec4(reflect(-view_space, normal_space), 0.0)).xyz);
    vec2 uv = reflection_uv(ray);
    vec3 direct = texture(direct_reflection, uv).rgb;
    vec3 soft = texture(soft_reflection, uv).rgb;
    direct = 8.0 * direct * direct;
    soft = 8.0 * soft * soft;

    float facing = clamp(dot(normal_space, view_space), 0.0, 1.0);
    float edge = pow(1.0 - facing, 4.5);
    float roof = smoothstep(0.68, 0.98, normal.y);
    float lamp = max(direct.r, max(direct.g, direct.b));
    // Cover the transmitted cabin only in proportion to the reflected light.
    float lamp_weight = mix(0.095, 0.235, smoothstep(0.10, 0.75, 1.0 - facing));
    float reflection_alpha = clamp(0.037 + 0.57 * edge + lamp_weight * smoothstep(0.15, 3.2, lamp), 0.03, 0.84);
    float tint_alpha = (0.15 + 0.085 * roof + 0.065 * (1.0 - facing)) * (1.0 - reflection_alpha);
    vec3 tint = vec3(0.012, 0.018, 0.027);
    vec3 mirrored = vec3(0.044, 0.061, 0.088) + direct * 0.17 + soft * 0.12;
    mirrored /= vec3(1.0) + 0.61 * mirrored;
    if (OUTPUT_IS_SRGB) {
        tint = display_rgb(tint);
        mirrored = display_rgb(mirrored);
    }
    float opacity = tint_alpha + reflection_alpha;
    ALBEDO = (tint * tint_alpha + mirrored * reflection_alpha) / max(opacity, 0.001);
    ALPHA = opacity;
}
