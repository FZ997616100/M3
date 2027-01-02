shader_type spatial;
render_mode unshaded, cull_disabled;

uniform sampler2D weave : hint_white;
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
    vec3 normal = faceforward(normalize(NORMAL), -view, normalize(NORMAL));
    vec3 studio_normal = normalize((CAMERA_MATRIX * vec4(normal, 0.0)).xyz);
    vec3 reflected = normalize((CAMERA_MATRIX * vec4(reflect(-view, normal), 0.0)).xyz);

    float thread = smoothstep(0.112, 0.283, texture(weave, UV).r);
    float facing = clamp(dot(normal, view), 0.0, 1.0);
    float edge = pow(1.0 - facing, 3.0);
    float upper = smoothstep(-0.45, 0.90, studio_normal.y);
    vec3 fiber = mix(vec3(0.059, 0.067, 0.074), vec3(0.165, 0.171, 0.178), thread);
    vec3 softened_ray = normalize(reflected + studio_normal * 0.13);
    vec3 reflection = texture(studio_reflection, reflection_uv(softened_ray)).rgb;
    vec3 finish = fiber * mix(0.77, 1.13, upper) + reflection * mix(0.034, 0.095, edge) * mix(0.64, 1.14, thread);
    vec3 linear = mix(finish / 12.92, pow((finish + vec3(0.055)) / 1.055, vec3(2.4)),
        step(vec3(0.04045), finish));
    ALBEDO = OUTPUT_IS_SRGB ? finish : linear;
}
