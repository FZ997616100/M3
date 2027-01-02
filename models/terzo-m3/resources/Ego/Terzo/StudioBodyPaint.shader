shader_type spatial;
render_mode unshaded, cull_disabled;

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

vec3 linear_rgb(vec3 color) {
    return mix(color / 12.92, pow((color + vec3(0.055)) / 1.055, vec3(2.4)),
        step(vec3(0.04045), color));
}

vec3 display_rgb(vec3 color) {
    return mix(color * 12.92, 1.055 * pow(color, vec3(1.0 / 2.4)) - 0.055,
        step(vec3(0.0031308), color));
}

void fragment() {
    vec3 view_space = normalize(VIEW);
    vec3 normal_space = faceforward(normalize(NORMAL), -view_space, normalize(NORMAL));
    vec3 normal = normalize((CAMERA_MATRIX * vec4(normal_space, 0.0)).xyz);
    vec3 view = normalize((CAMERA_MATRIX * vec4(view_space, 0.0)).xyz);
    vec3 ray = reflect(-view, normal);
    vec2 uv = reflection_uv(ray);
    vec3 direct = texture(direct_reflection, uv).rgb;
    vec3 soft = texture(soft_reflection, uv).rgb;
    direct = 8.0 * direct * direct;
    soft = 8.0 * soft * soft;

    float overhead = smoothstep(-0.33, 0.93, normal.y);
    float side = smoothstep(-0.28, 0.86, normal.y + 0.34 * abs(normal.x));
    vec3 pigment = vec3(0.097, 0.105, 0.120) + overhead * vec3(0.050, 0.047, 0.038);
    pigment += side * vec3(0.025, 0.028, 0.030);
    pigment += max(dot(normal, vec3(-0.59602, 0.37501, -0.71002)), 0.0) * vec3(0.029, 0.030, 0.032);

    float edge = pow(1.0 - clamp(dot(normal, view), 0.0, 1.0), 4.0);
    vec3 broad = pow(max(dot(ray, vec3(0.55226, 0.66913, -0.49726)), 0.0), 16.0)
        * vec3(0.042, 0.038, 0.032);
    broad += pow(max(dot(ray, vec3(-0.86128, 0.50000, 0.09052)), 0.0), 12.0)
        * vec3(0.034, 0.037, 0.042);
    broad += pow(max(dot(ray, vec3(0.23907, 0.91355, -0.32906)), 0.0), 15.0)
        * vec3(0.041, 0.043, 0.043);
    broad += pow(max(dot(ray, vec3(-0.64358, 0.50000, 0.57948)), 0.0), 21.0)
        * vec3(0.024, 0.029, 0.036);
    vec3 base = linear_rgb(pigment) + broad + soft * (0.023 + 0.014 * edge);
    // Low, near-vertical panels get a weaker coat response than the shoulders.
    float coat_weight = mix(0.62, 0.87, side);
    vec3 coat = mix(direct, soft, 0.18) * (0.084 + 0.20 * edge) * coat_weight;
    vec3 linear = base + coat;
    vec3 shoulder = max(linear - vec3(0.27), vec3(0.0));
    linear = min(linear, vec3(0.27)) + shoulder / (vec3(1.0) + shoulder / 0.27);
    ALBEDO = OUTPUT_IS_SRGB ? display_rgb(linear) : linear;
}
