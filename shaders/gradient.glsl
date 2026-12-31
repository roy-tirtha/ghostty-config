// A narrow violet-to-cyan streak that catches up with the cursor.
void mainImage(out vec4 color, in vec2 pixel) {
    color = texture(iChannel0, pixel / iResolution.xy);
    vec2 offset = vec2(0.5, -0.5) * iCurrentCursor.zw;
    vec2 a = iPreviousCursor.xy + offset;
    vec2 b = iCurrentCursor.xy + offset;
    float age = clamp((iTime - iTimeCursorChange) / 0.20, 0.0, 1.0);
    if (age >= 1.0 || length(a - b) < 1.0) return;

    a = mix(a, b, age * age);
    vec2 delta = b - a;
    float t = clamp(dot(pixel - a, delta) / max(dot(delta, delta), 1.0), 0.0, 1.0);
    float radius = max(1.0, iCurrentCursor.w * (0.05 + 0.25 * t));
    float d = length(pixel - mix(a, b, t)) / radius;
    vec3 ink = mix(vec3(0.68, 0.44, 1.0), vec3(0.31, 0.96, 0.95), t);
    float weight = (1.0 - smoothstep(0.2, 1.0, d)) * (1.0 - age);
    color.rgb = mix(color.rgb, ink, 0.78 * weight * (1.0 - smoothstep(0.9, 1.0, t)));
}
