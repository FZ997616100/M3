shader_type spatial;
render_mode unshaded, cull_disabled;

float reflection_lobe(vec3 ray, vec3 direction, float falloff) {
    return pow(max(0.0, dot(ray, direction)), falloff);
}

void fragment() {
    vec3 view = normalize(VIEW);
    vec3 normal = faceforward(normalize(NORMAL), -view, normalize(NORMAL));
    vec3 reflected = normalize((CAMERA_MATRIX * vec4(reflect(-view, normal), 0.0)).xyz);
    float overhead = smoothstep(-0.24, 0.94, reflected.y);
    float grazing = pow(1.0 - clamp(dot(normal, view), 0.0, 1.0), 3.0);

    // Approximate the preview's studio reflections on the paint alone.
    float key = reflection_lobe(reflected, normalize(vec3(0.412, 0.788, 0.458)), 13.0);
    float fill = reflection_lobe(reflected, normalize(vec3(-0.596, 0.375, -0.710)), 8.0);
    float rim = reflection_lobe(reflected, normalize(vec3(0.071, 0.574, -0.816)), 18.0);
    float front_fill = reflection_lobe(reflected, normalize(vec3(0.0, 0.90, -0.44)), 5.0);
    vec3 base = mix(vec3(0.044, 0.047, 0.054), vec3(0.102, 0.102, 0.109), overhead);
    vec3 reflected_light = key * vec3(0.207, 0.198, 0.190)
        + fill * vec3(0.098, 0.107, 0.120) + rim * vec3(0.072, 0.074, 0.080)
        + front_fill * vec3(0.076, 0.066, 0.055);
    vec3 highlight = reflected_light / (vec3(1.0) + 1.2 * reflected_light);
    vec3 finish = base + highlight + grazing * vec3(0.021, 0.024, 0.028);
    vec3 linear = mix(finish / 12.92, pow((finish + vec3(0.055)) / 1.055, vec3(2.4)),
        step(vec3(0.04045), finish));
    ALBEDO = OUTPUT_IS_SRGB ? finish : linear;
}
