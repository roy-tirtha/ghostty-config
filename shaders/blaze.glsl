// A hot core with a tapered amber wake. Distances are in screen pixels.
void mainImage(out vec4 color, in vec2 pixel) {
    color = texture(iChannel0, pixel / iResolution.xy);
    vec2 head = iCurrentCursor.xy + vec2(0.5, -0.5) * iCurrentCursor.zw;
    vec2 tail = iPreviousCursor.xy + vec2(0.5, -0.5) * iPreviousCursor.zw;
    float age = clamp((iTime - iTimeCursorChange) / 0.24, 0.0, 1.0);
    vec2 path = tail - head;
    float span = length(path);
    if (age >= 1.0 || span < 1.0) return;

    vec2 axis = path / span;
    float t = dot(pixel - head, axis) / span;
    float width = max(1.0, iCurrentCursor.w * 0.55);
    float across = dot(pixel - head, vec2(-axis.y, axis.x)) / width;
    float ember = across + 0.14 * sin(19.0 * t + age * 8.0) * t;
    float heat = max(0.0, 1.0 - age - t - abs(ember));
    float mask = smoothstep(0.0, 0.09, t) * smoothstep(0.0, 0.48, heat);
    vec3 fire = mix(vec3(1.0, 0.21, 0.08), vec3(1.0, 0.88, 0.35), heat);
    // Follow the moving head with a soft amber halo outside the hot core.
    float along = clamp(t, 0.0, 1.0 - age);
    vec2 radial = (pixel - head - along * path) / width;
    float glow = exp(-1.45 * dot(radial, radial)) * (1.0 - age - along);
    color.rgb += vec3(0.95, 0.22, 0.025) * glow;
    color.rgb = mix(color.rgb, fire, 0.96 * mask);
}
