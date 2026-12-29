shader_type canvas_item;
// PixelForgeFX - FREE New Year 2027 Gold Shimmer Shader (Godot 4)
uniform float speed : hint_range(0.2, 5.0) = 1.6;
uniform float band_width : hint_range(0.05, 0.5) = 0.16;
uniform vec4 shimmer_color : source_color = vec4(1.0, 0.86, 0.35, 1.0);
uniform float intensity : hint_range(0.0, 1.5) = 0.65;

void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    float diag = UV.x * 0.7 + UV.y * 0.3;
    float wave = fract(TIME * speed * 0.45);
    float band = smoothstep(band_width, 0.0, abs(diag - wave));
    vec3 col = mix(tex.rgb, shimmer_color.rgb, band * intensity);
    COLOR = vec4(col, tex.a);
}
