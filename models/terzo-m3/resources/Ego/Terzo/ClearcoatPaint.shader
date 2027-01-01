shader_type spatial;
render_mode unshaded, cull_disabled;

float softbox(vec3 ray, vec3 direction, vec2 half_size) {
    vec3 axis = normalize(cross(direction, vec3(0.0, 0.0, 1.0)));
    vec3 length_axis = cross(axis, direction);
    vec2 offset = abs(vec2(dot(ray, axis), dot(ray, length_axis)));
    vec2 inside = vec2(1.0) - smoothstep(half_size * 0.45, half_size, offset);
    return inside.x * inside.y * smoothstep(0.3, 0.8, dot(ray, direction));
}

void fragment() {
    vec3 view = normalize(VIEW);
    vec3 normal = faceforward(normalize(NORMAL), -view, normalize(NORMAL));
    vec3 reflected = normalize((CAMERA_MATRIX * vec4(reflect(-view, normal), 0.0)).xyz);
    float overhead = smoothstep(-0.22, 0.95, reflected.y);
    float grazing = pow(1.0 - clamp(dot(normal, view), 0.0, 1.0), 3.0);

    // Keep the car's paint reflections separate from the scene lights.
    float key = softbox(reflected, normalize(vec3(0.58, 0.74, 0.33)), vec2(0.19, 0.83));
    float fill = softbox(reflected, normalize(vec3(-0.72, 0.58, -0.36)), vec2(0.23, 0.75));
    vec3 base = mix(vec3(0.037, 0.041, 0.050), vec3(0.084, 0.083, 0.090), overhead);
    vec3 reflection = key * vec3(0.31, 0.28, 0.25) + fill * vec3(0.20, 0.22, 0.27);
    vec3 coat = base + reflection * (0.72 + 0.28 * grazing) + grazing * vec3(0.044, 0.047, 0.052);
    vec3 finish = min(coat, vec3(0.43));
    vec3 linear = mix(finish / 12.92, pow((finish + vec3(0.055)) / 1.055, vec3(2.4)),
        step(vec3(0.04045), finish));
    ALBEDO = OUTPUT_IS_SRGB ? finish : linear;
}
