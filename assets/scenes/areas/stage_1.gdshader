
shader_type canvas_item;

uniform float scroll_amount = 0.0;

void fragment() {
    vec2 uv = UV;
    uv.x += scroll_amount;
    COLOR = texture(TEXTURE, fract(uv));
}
