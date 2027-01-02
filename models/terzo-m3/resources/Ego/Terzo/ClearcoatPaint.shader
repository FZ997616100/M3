shader_type spatial;
render_mode unshaded, cull_disabled;

uniform vec3 base_tint = vec3(0.108, 0.107, 0.111);
uniform sampler2D source_albedo : hint_white;
uniform bool has_albedo_map = false;
uniform float roughness = 0.49;
uniform float metalness = 0.48;
uniform float clearcoat = 0.40;

vec3 to_linear(vec3 color) {
    return mix(color / 12.92, pow((color + vec3(0.055)) / 1.055, vec3(2.4)), step(vec3(0.04045), color));
}

vec3 to_srgb(vec3 color) {
    return mix(12.92 * color, 1.055 * pow(color, vec3(1.0 / 2.4)) - vec3(0.055),
        step(vec3(0.0031308), color));
}

vec3 studio_light(vec3 normal, vec3 view, vec3 direction, vec3 radiance, vec3 diffuse, vec3 reflectance) {
    float facing_light = max(dot(normal, direction), 0.0);
    float facing_view = max(dot(normal, view), 0.001);
    vec3 halfway = normalize(direction + view);
    float facing_halfway = max(dot(normal, halfway), 0.0);
    float alpha = roughness * roughness;
    float alpha_squared = alpha * alpha;
    float denominator = 1.0 + facing_halfway * facing_halfway * (alpha_squared - 1.0);
    float distribution = alpha_squared / (3.141593 * denominator * denominator);
    float visibility = 0.5 / max(facing_light * mix(facing_view, 1.0, alpha)
        + facing_view * mix(facing_light, 1.0, alpha), 0.008);
    float angle = 1.0 - clamp(dot(halfway, view), 0.0, 1.0);
    vec3 fresnel = reflectance + (vec3(1.0) - reflectance) * pow(angle, 5.0);
    float coat = clearcoat * 0.022 * pow(facing_halfway, 74.0);
    vec3 specular = distribution * visibility * fresnel + vec3(coat);
    // Compress direct highlights without clipping them to a flat spot.
    specular = specular / (vec3(1.0) + 7.0 * specular);
    return (diffuse + specular) * facing_light * radiance;
}

void fragment() {
    vec3 view_space = normalize(VIEW);
    vec3 normal_space = faceforward(normalize(NORMAL), -view_space, normalize(NORMAL));
    vec3 normal = normalize((CAMERA_MATRIX * vec4(normal_space, 0.0)).xyz);
    vec3 view = normalize((CAMERA_MATRIX * vec4(view_space, 0.0)).xyz);
    vec3 source_color = base_tint;
    if (has_albedo_map) {
        source_color *= texture(source_albedo, UV).rgb;
    }
    vec3 albedo = to_linear(source_color);
    vec3 reflectance = mix(vec3(0.035), max(albedo, vec3(0.032)), metalness);
    vec3 diffuse = albedo * (1.0 - metalness) * 0.46;
    float upper_surface = smoothstep(-0.50, 0.92, normal.y);
    vec3 studio = albedo * mix(0.30, 0.77, upper_surface) * vec3(0.89, 0.95, 1.0);

    // Use the upstream studio directions only on the model's own materials.
    studio += studio_light(normal, view, normalize(vec3(0.412, 0.788, 0.458)),
        vec3(1.08, 1.03, 0.94), diffuse, reflectance);
    studio += studio_light(normal, view, normalize(vec3(-0.596, 0.375, -0.710)),
        vec3(0.32, 0.38, 0.47), diffuse, reflectance);
    studio += studio_light(normal, view, normalize(vec3(0.071, 0.574, -0.816)),
        vec3(0.48, 0.49, 0.50), diffuse, reflectance);
    float front_reflection = max(dot(reflect(-view, normal), vec3(0.0, 0.92, -0.392)), 0.0);
    studio += clearcoat * pow(front_reflection, 3.0) * vec3(0.054, 0.045, 0.035);
    ALBEDO = OUTPUT_IS_SRGB ? to_srgb(studio) : studio;
}
