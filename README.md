# Night Owl for Ghostty

A macOS Ghostty config with deep blue glass, JetBrains Mono and animated cursor trails. Choose a ripple, layer three GLSL effects or keep the screen still.

![Night Owl in Ghostty with the optional cyan ASCII greeting, palette and blinking block cursor](assets/screenshots/night-owl.png)

[Ghostty](https://ghostty.org/) is a terminal app. This project changes **Ghostty only**. You keep your shell, prompt, aliases and startup files. Apple Terminal, VS Code and other terminals keep their own settings.

The screenshots show real Ghostty windows. The colored prompt and `palette` demo command are separate from this project. The ASCII greeting is optional.

## Get started

1. Install [Ghostty for macOS](https://ghostty.org/download) and open it once. For the pictured font, install [JetBrains Mono](https://www.jetbrains.com/lp/mono/) in Font Book. Ghostty can use a fallback.
2. In a terminal with Git available, clone the project and preview the destination.

```sh
git clone https://github.com/roy-tirtha/ghostty-config.git
cd ghostty-config
./scripts/install.sh --dry-run
```

3. Run the guided installer. Press Return for **Original** and **greeting off**, then type `y` to confirm.

```sh
./scripts/install.sh
```

4. Save your work, quit Ghostty and reopen it. Type a long command and use Control-A and Control-E to move the cursor.

> **Already have a Ghostty config?** The installer backs it up, then replaces the whole file. Your previous Ghostty shortcuts, imports and launch command become inactive. To keep them, use the [manual setup](docs/installation.md#keep-an-existing-config-by-hand).

## Pick a cursor

**Original** combines Blaze, Rainbow and Gradient in one animated trail.

![Original three-pass animated cursor moving across a command](assets/previews/original.webp)

| Preset | What you see |
| --- | --- |
| [Minimal](docs/shaders.md#minimal) | The same window without shaders |
| [Rainbow](docs/shaders.md#rainbow) | A wide band of color |
| [Blaze](docs/shaders.md#blaze) | A tapered amber streak |
| [Gradient](docs/shaders.md#gradient) | A slim violet-to-cyan trail |
| [Ripple](docs/shaders.md#ripple) | An expanding ring where the cursor lands |

![Ripple moving between words in Ghostty](assets/previews/ripple.webp)

[Watch every effect](docs/shaders.md) · [See the original workspace](assets/screenshots/original-workspace.png)

Original uses new shaders in the same order as the reference setup. The separate [Local option](docs/shaders.md#local) uses the exact three third-party files if you already have them.

## Switch presets or add a greeting

From the clone, run one of these commands and reopen Ghostty. Each run sets both choices. The greeting defaults to off.

```sh
# Ripple with the optional ASCII banner
./scripts/install.sh --preset ripple --greeting banner

# No shaders or greeting
./scripts/install.sh --preset minimal
```

The [Zsh greeting](docs/customization.md#optional-zsh-greeting) uses six cyan shades and adapts to narrow panes. Choose `simple` for a single line. No Fastfetch, FIGlet, icon fonts or shell framework required.

<details>
<summary><strong>Set up with a coding agent</strong></summary>

Copy this prompt into Codex, Claude Code, Gemini CLI or another agent you trust.

> Check that this is macOS and verify Ghostty, Git and JetBrains Mono availability. Clone https://github.com/roy-tirtha/ghostty-config.git or verify the existing origin. Read the install, common, greeting and uninstall scripts. Run ./scripts/install.sh --dry-run and report the target, dependencies and any existing configuration. Preserve my files. Ask before replacing an existing file or installing any dependency. Use Original with the greeting off unless I choose otherwise. After approval, install with the agreed flags and --yes. Never edit shared shell profiles or other terminals. Run ghostty +validate-config and verify only the relevant settings and shader paths with ghostty +show-config. Report what changed, any warnings, the backup location and the restore command. Keep private settings out of the report.

</details>

## Restore your previous setup

```sh
./scripts/uninstall.sh --dry-run
./scripts/uninstall.sh
```

Reopen Ghostty. Uninstall restores your pre-install file, even after switching presets. If you started without one, it removes the managed config. Private snapshots stay in the `night-owl` folder beside the configuration.

[Install and restore](docs/installation.md) · [Adjust colors, blur and fonts](docs/customization.md) · [Troubleshooting](docs/troubleshooting.md)

## Compatibility and credits

Captured on Apple Silicon with Ghostty 1.4.0. Intel macOS is unverified. Contributors can run `python3 tests/check.py` on a Mac with Ghostty installed.

Built with Ghostty’s Night Owl palette. Original project code and bundled shaders are [MIT licensed](LICENSE). See [credits and third-party notices](THIRD_PARTY_NOTICES.md) for the reference effects and fonts.
