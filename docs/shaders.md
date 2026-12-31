# Cursor effects

These are native-resolution crops of a real Ghostty command line. The cursor moves between words in a Zsh editing buffer. Each loop lasts about 2.5 seconds. The demo prompt is separate from the installation.

## Original

![Three blended cursor trails](../assets/previews/original.webp)

The default stacks Blaze, Rainbow and Gradient in that order. The three passes follow the reference setup with new MIT-licensed code. For the exact independently supplied effects, see Local below.

## Rainbow

![Multicolored trail](../assets/previews/rainbow.webp)

[Rainbow](../shaders/rainbow.glsl) spreads a spectrum across the trail. Try it for long jumps across a command.

## Blaze

![Warm orange cursor wake](../assets/previews/blaze.webp)

[Blaze](../shaders/blaze.glsl) leaves a tapered orange and yellow streak that fades in about a quarter second.

## Gradient

![Violet and cyan streak](../assets/previews/gradient.webp)

[Gradient](../shaders/gradient.glsl) draws a narrow violet-to-cyan line. Choose this for a shorter trail.

## Ripple

![An expanding ring at the new cursor position](../assets/previews/ripple.webp)

[Ripple](../shaders/ripple.glsl) draws one expanding ring around the destination. Its radius scales with the cell height. The recording crops the outer edges of large rings.

## Minimal

Use `./scripts/install.sh --preset minimal` for the same window and type without custom shader passes. Cursor blinking is independent.

## Local

![The independently supplied reference stack running in Ghostty](../assets/previews/local.webp)

This recording shows the actual reference effects. Their source files are excluded. If you already have permission to use them, put these three files under `~/.config/ghostty/shaders/`.

1. `cursor_blaze_tapered.glsl`
2. `cursor_smear_rainbow_original.glsl`
3. `cursor_smear_gradient.glsl`

Run `./scripts/install.sh --preset local --dry-run`, then repeat without `--dry-run`. The installer checks filenames and references those paths in order. It never fetches, overwrites or removes these files. Review any shaders you supply. See [source and attribution notes](../THIRD_PARTY_NOTICES.md).

## Performance and verification

[Ghostty passes each shader’s output to the next](https://ghostty.org/docs/config/reference#custom-shader). Original and Local use three full-screen passes. A single effect uses one. Animation runs while focused. Choose Minimal for low power or reduced motion. No frame-rate or battery benchmarks are implied.

Preset files import assets relative to their own directory. To tune a trail, edit the duration in its GLSL file and reinstall. Use `ghostty +show-config | grep '^custom-shader'` to inspect resolved paths. A successful config check does not compile GLSL. Reopen a window and move across a long command with Control-A and Control-E. Check Ghostty’s logs for compilation failures if necessary.
