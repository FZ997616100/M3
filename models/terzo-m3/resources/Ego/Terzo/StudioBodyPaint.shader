shader_type spatial;
render_mode unshaded, cull_disabled;

float panel_reflection(vec3 ray, vec3 direction, float falloff) {
    return pow(max(dot(ray, direction), 0.0), falloff);
}

void fragment() {
    vec3 view_space = normalize(VIEW);
    vec3 normal_space = faceforward(normalize(NORMAL), -view_space, normalize(NORMAL));
    vec3 normal = normalize((CAMERA_MATRIX * vec4(normal_space, 0.0)).xyz);
    vec3 view = normalize((CAMERA_MATRIX * vec4(view_space, 0.0)).xyz);
    vec3 reflected = reflect(-view, normal);
    float overhead = smoothstep(-0.30, 0.95, normal.y);
    float grazing = pow(1.0 - clamp(dot(normal, view), 0.0, 1.0), 3.0);

    // Calibrated against the upstream orbit frames, using only the car's painted panels.
    vec3 base = vec3(0.06164, 0.06424, 0.07832) + overhead * vec3(0.04989, 0.04637, 0.03604);
    base += max(dot(normal, vec3(0.41191, 0.78782, 0.45790)), 0.0) * vec3(0.01964, 0.02122, 0.03256);
    base += max(dot(normal, vec3(-0.59602, 0.37501, -0.71002)), 0.0) * vec3(0.02977, 0.03125, 0.03876);
    base += max(dot(normal, vec3(0.07099, 0.57389, -0.81585)), 0.0) * vec3(0.01949, 0.01841, 0.00781);

    vec3 reflections = vec3(0.0);
    reflections += panel_reflection(reflected, vec3(0.55226, 0.66913, -0.49726), 25.0) * vec3(0.40428, 0.38959, 0.34928);
    reflections += panel_reflection(reflected, vec3(-0.86128, 0.50000, 0.09052), 11.0) * vec3(0.22056, 0.22275, 0.22758);
    reflections += panel_reflection(reflected, vec3(0.23907, 0.91355, -0.32906), 25.0) * vec3(0.28004, 0.26653, 0.23282);
    reflections += panel_reflection(reflected, vec3(0.73907, 0.10453, -0.66547), 11.0) * vec3(0.14879, 0.14023, 0.12070);
    reflections += panel_reflection(reflected, vec3(-0.64358, 0.50000, 0.57948), 58.0) * vec3(0.15839, 0.19093, 0.26157);
    vec3 paint = base + reflections * (0.78 + 0.22 * grazing);
    // A smooth shoulder leaves room for bright reflections without a clipped plateau.
    vec3 above_shoulder = max(paint - vec3(0.34), vec3(0.0));
    paint -= above_shoulder * above_shoulder / (above_shoulder + vec3(0.14));
    vec3 linear = mix(paint / 12.92, pow((paint + vec3(0.055)) / 1.055, vec3(2.4)),
        step(vec3(0.04045), paint));
    ALBEDO = OUTPUT_IS_SRGB ? paint : linear;
}
