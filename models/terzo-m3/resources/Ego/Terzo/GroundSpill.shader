shader_type spatial;
render_mode unshaded, blend_mix, depth_draw_never, cull_disabled;

uniform vec4 tint : hint_color = vec4(0.78, 0.91, 1.0, 1.0);
uniform float strength = 0.48;
uniform float travel = 1.0;
uniform float opening = 0.36;
uniform float spread = 0.92;
uniform float divergence = 0.0;

void fragment() {
    float distance = 0.5 + (UV.x - 0.5) * travel;
    float lateral = UV.y * 2.0 - 1.0 - divergence * distance;
    float width = mix(opening, spread, smoothstep(0.02, 0.94, distance));
    float cross_beam = abs(lateral) / width;
    float shoulder = 1.0 - smoothstep(0.10, 1.0, cross_beam);
    float core = 1.0 - smoothstep(0.0, 0.57, cross_beam);
    float range_fade = smoothstep(0.015, 0.22, distance)
        * (1.0 - smoothstep(0.30, 1.0, distance));
    ALBEDO = mix(tint.rgb, vec3(1.0), 0.12 * core);
    ALPHA = strength * range_fade * mix(shoulder, core, 0.32);
}
