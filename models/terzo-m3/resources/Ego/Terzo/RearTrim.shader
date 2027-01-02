shader_type spatial;
render_mode unshaded, cull_disabled;

varying vec3 part_vertex;
varying vec3 part_normal;

void vertex() {
    part_vertex = VERTEX;
    part_normal = NORMAL;
}

void fragment() {
    vec3 normal = normalize(part_normal);
    float light = smoothstep(-0.5, 0.9, dot(normal, normalize(vec3(0.45, 1.0, 0.35))));
    vec3 graphite = mix(vec3(0.11, 0.11, 0.116), vec3(0.26, 0.248, 0.25), light);

    // The rear bar shares a mesh with dark panels elsewhere on the car.
    float rear_face = smoothstep(6.40, 6.59, part_vertex.z);
    float bar_height = smoothstep(0.46, 0.56, part_vertex.y) * (1.0 - smoothstep(1.04, 1.18, part_vertex.y));
    float upper = smoothstep(-0.37, 0.72, normal.y);
    vec3 silver = mix(vec3(0.222, 0.232, 0.252), vec3(0.358, 0.373, 0.401), upper);
    vec3 normal_view = faceforward(normalize(NORMAL), -normalize(VIEW), normalize(NORMAL));
    float edge = pow(1.0 - clamp(dot(normal_view, normalize(VIEW)), 0.0, 1.0), 3.0);
    silver += edge * vec3(0.019, 0.022, 0.028);
    vec3 finish = mix(graphite, silver, rear_face * bar_height);
    ALBEDO = OUTPUT_IS_SRGB ? finish : pow(finish, vec3(2.2));
}
