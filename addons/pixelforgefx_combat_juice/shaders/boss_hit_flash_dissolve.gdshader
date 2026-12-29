shader_type canvas_item;
// PixelForgeFX - 2D Boss Hit-Flash, Aura & Pixel Dissolve Shader (Godot 4)
uniform vec4 flash_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float flash_amount : hint_range(0.0, 1.0) = 0.0;
uniform float dissolve_amount : hint_range(0.0, 1.0) = 0.0;
uniform vec4 edge_color : source_color = vec4(1.0, 0.55, 0.15, 1.0);
uniform float pixel_grid = 64.0;

float hash21(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

void fragment() {
    vec4 col = texture(TEXTURE, UV);
    float n = hash21(floor(UV * pixel_grid));
    if (n < dissolve_amount) {
        discard;
    }
    float edge = step(n, dissolve_amount + 0.08) * step(0.01, dissolve_amount);
    col.rgb = mix(col.rgb, edge_color.rgb, edge);
    col.rgb = mix(col.rgb, flash_color.rgb, flash_amount);
    COLOR = col;
}
