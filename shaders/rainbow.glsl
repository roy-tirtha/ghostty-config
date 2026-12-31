// A moving spectrum across the width of the cursor.
void mainImage(out vec4 color, in vec2 pixel) {
    color = texture(iChannel0, pixel / iResolution.xy);
    vec2 start = iPreviousCursor.xy + vec2(0.5, -0.5) * iPreviousCursor.zw;
    vec2 endPos = iCurrentCursor.xy + vec2(0.5, -0.5) * iCurrentCursor.zw;
    vec2 travel = endPos - start;
    float distancePx = length(travel);
    float age = clamp((iTime - iTimeCursorChange) / 0.31, 0.0, 1.0);
    if (age >= 1.0 || distancePx < 1.0) return;

    vec2 direction = travel / distancePx;
    float along = dot(pixel - start, direction) / distancePx;
    float side = dot(pixel - start, vec2(direction.y, -direction.x));
    float fraction = side / max(1.0, iCurrentCursor.w);
    float band = 1.0 - smoothstep(0.37, 0.52, abs(fraction));
    float fade = smoothstep(age, age + 0.3, along) * (1.0 - smoothstep(0.93, 1.0, along));
    vec3 phase = vec3(0.0, 0.667, 0.333) + 0.26 * fraction + along * 0.95 - age * 0.3;
    vec3 spectrum = 0.59 + 0.41 * cos(6.283185 * phase);
    color.rgb = mix(color.rgb, spectrum, (0.40 + 0.50 * along) * band * fade * (1.0 - age));
}
