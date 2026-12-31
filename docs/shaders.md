# Cursor effects

The clips are native 1204 × 182 pixel crops of real 2× Ghostty windows, recorded with ScreenCaptureKit. Zsh alternated its beginning-of-line and end-of-line editing widgets on a Git command. Try Control-A and Control-E on a long line. Both profiles support these presets. The pictured prompt requires Complete.

## Original

![The installed three-pass trail](../assets/previews/original.webp)

The default applies [Blaze](../shaders/blaze.glsl), [Rainbow](../shaders/rainbow.glsl) and [Gradient](../shaders/gradient.glsl) in order. Blaze adds a warm core and amber glow, Rainbow adds a moving spectrum and Gradient adds a thin violet-to-cyan streak. Each also works alone as `--preset blaze`, `--preset rainbow` or `--preset gradient`.

## Ripple

![A ring expands at each new cursor position](../assets/previews/ripple.webp)

[Ripple](../shaders/ripple.glsl) scales the expanding ring to the cell height. The preview crops its outer edge.

```sh
./scripts/install.sh --profile complete --preset ripple
```

## Minimal

Use `--preset minimal` to omit GLSL passes. Cursor blinking is independent. Each additional pass processes the full surface. For lower GPU use try Minimal or one effect.

## Local

![The separate original Mac shader stack, shown for comparison](../assets/previews/reference.webp)

The original Mac has a brighter, more opaque amber streak. The project recreates the order with independent shaders. The three original sources have unclear redistribution terms and are excluded. Only if you already have permission to use them, put these files under `~/.config/ghostty/shaders/`.

1. `cursor_blaze_tapered.glsl`
2. `cursor_smear_rainbow_original.glsl`
3. `cursor_smear_gradient.glsl`

Use `./scripts/install.sh --profile complete --preset local --dry-run` and then repeat without `--dry-run`. This option checks filenames and references them in order. It never fetches or replaces your copies. Review any code you supply. See [source notes](../THIRD_PARTY_NOTICES.md).

## Verification

[Ghostty passes each shader's output to the next](https://ghostty.org/docs/config/reference#custom-shader). Animation runs while focused. Presets resolve files relative to their own directory. Inspect paths with `ghostty +show-config | grep '^custom-shader'`. A configuration check alone cannot prove GPU compilation. Restart the app and move the cursor to check the effect.
