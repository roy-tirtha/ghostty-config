// A single soft ring at the destination, scaled to the cell height.
void mainImage(out vec4 color, in vec2 pixel) {
    color = texture(iChannel0, pixel / iResolution.xy);
    float age = clamp((iTime - iTimeCursorChange) / 0.42, 0.0, 1.0);
    if (age >= 1.0 || length(iCurrentCursor.xy - iPreviousCursor.xy) < 1.0) return;

    vec2 center = iCurrentCursor.xy + vec2(0.5, -0.5) * iCurrentCursor.zw;
    float radius = 0.38 + 2.1 * (1.0 - pow(1.0 - age, 2.0));
    float d = length(pixel - center) / max(1.0, iCurrentCursor.w);
    float ring = 1.0 - smoothstep(0.025, 0.095, abs(d - radius));
    vec3 tint = mix(vec3(0.43, 1.0, 0.96), vec3(0.48, 0.54, 1.0), age);
    color.rgb = mix(color.rgb, tint, ring * (1.0 - age));
}
