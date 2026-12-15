shader_type canvas_item;

/**
 * Intensidad del zoom / perspectiva (valores recomendados: 50 a 150)
 */
uniform int zoom = 75;

/**
 * Activa o desactiva el suavizado del efecto (stepping / pixelado)
 */
uniform bool smoothed = true;

/**
 * (1, 0) para horizontal, (0, 1) para vertical
 */
uniform vec2 direction = vec2(1.0, 0.0);

/**
 * 0: Se repite (Repeats)
 * 1: Se ajusta (Clamps)
 * 2: Se recorta (Clips)
 */
uniform int wrapping_mode = 0;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

void fragment() {
    const float steps = 230.0;
    
    vec2 uv = SCREEN_UV;
    vec2 ndir = normalize(direction);
    
    // Fórmula exacta del segundo shader adaptada
    float fB = 1.0 - (float(zoom) * 0.0015);
    float fC = 1.0;
    vec2 posTex = uv;

    if (abs(ndir.x) >= abs(ndir.y)) {
        fC = max(0.02, 1.0 + (fB - 1.0) * 4.0 * pow((uv.x - 0.5), 2.0));
        if (!smoothed) {
            fC = floor(fC * steps) / steps;
        }
        posTex = uv * vec2(1.0, fC) + vec2(0.0, (1.0 - fC) * 0.5);
    } else {
        fC = max(0.02, 1.0 + (fB - 1.0) * 4.0 * pow((uv.y - 0.5), 2.0));
        if (!smoothed) {
            fC = floor(fC * steps) / steps;
        }
        posTex = uv * vec2(fC, 1.0) + vec2((1.0 - fC) * 0.5, 0.0);
    }

    switch (wrapping_mode) {
        case 2:
            if (0.0 > posTex.x || posTex.x > 1.0 || 0.0 > posTex.y || posTex.y > 1.0) {
                COLOR = vec4(0.0);
                break;
            }
        case 0:
            posTex = fract(posTex);
            // fall-through
        case 1:
            posTex = clamp(posTex, vec2(0.0), vec2(1.0));
            COLOR = textureLod(SCREEN_TEXTURE, posTex, 0.0);
            break;
    }
}