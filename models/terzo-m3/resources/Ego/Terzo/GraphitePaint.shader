shader_type spatial;
render_mode unshaded, cull_disabled;

uniform vec3 shadow_color = vec3(0.115, 0.115, 0.126);
uniform vec3 light_color = vec3(0.242, 0.231, 0.237);
varying vec3 panel_normal;

void vertex() {
    panel_normal = NORMAL;
}

void fragment() {
    vec3 normal = normalize(panel_normal);
    float light = smoothstep(-0.5, 0.9, dot(normal, normalize(vec3(0.45, 1.0, 0.35))));
    vec3 finish = mix(shadow_color, light_color, light);
    ALBEDO = OUTPUT_IS_SRGB ? finish : pow(finish, vec3(2.2));
}
