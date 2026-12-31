<div align="center">

# Ghostty Config

**Deep-blue Night Owl glass, JetBrains Mono, and animated GLSL cursor trails for Ghostty on macOS.**

A reversible Ghostty configuration for macOS terminal customization—combining Night Owl colors, frosted native window transparency, original animated GLSL cursor trails, and two safe profiles (`Core` for appearance only, `Complete` for an isolated Ghostty-only Zsh environment).

<p>
  <a href="https://ghostty.org/download"><img src="https://img.shields.io/badge/Ghostty-1.4.0-7E57C2?style=flat-square&labelColor=011627" alt="Ghostty 1.4.0 verified" /></a>
  <a href="#compatibility-and-testing"><img src="https://img.shields.io/badge/macOS-Apple%20Silicon-82AAFF?style=flat-square&logo=apple&logoColor=D6E4FF&labelColor=011627" alt="macOS Apple Silicon" /></a>
  <a href="#choose-your-profile"><img src="https://img.shields.io/badge/Profiles-Core%20%26%20Complete-C792EA?style=flat-square&labelColor=011627" alt="Core and Complete profiles" /></a>
  <a href="https://github.com/roy-tirtha/ghostty-config/actions/workflows/check.yml"><img src="https://img.shields.io/github/actions/workflow/status/roy-tirtha/ghostty-config/check.yml?branch=main&style=flat-square&label=CI&labelColor=011627" alt="CI status" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-7FDBCA?style=flat-square&labelColor=011627" alt="MIT License" /></a>
</p>

<a href="assets/screenshots/personal-hero.webp">
  <img src="assets/screenshots/personal-hero.webp" alt="Maintainer's personal Ghostty setup on macOS showing Night Owl colors, frosted transparency, a custom portrait greeting with Fastfetch, Powerlevel10k prompt, ls, and tree" width="100%" />
</a>

<sub><strong>Maintainer's personal Ghostty setup</strong> (custom portrait &amp; greeting) · Click to view full 2000 × 1403 lossless image</sub>

<p>
  <a href="#installation">🚀 Installation</a> ·
  <a href="#features">✨ Features</a> ·
  <a href="#gallery">🖼️ Gallery</a> ·
  <a href="#shader-gallery">🌀 Shader Gallery</a> ·
  <a href="#customization">🎨 Customization</a> ·
  <a href="#ai-agent-setup">🤖 AI Setup</a> ·
  <a href="#troubleshooting">🛟 Troubleshooting</a>
</p>

</div>

> [!NOTE]
> **Personal hero vs. reproducible public install:** The hero image above shows the maintainer's personal Ghostty setup (with a private portrait, `ROY'S MAC` heading, and `access granted, hi Tirtha` sign-off). None of those personal assets are distributed in this repo. The public **Complete** profile ships original block **owl artwork** (`NIGHT OWL` / `OWL`), neutral Fastfetch fields, and `access granted, welcome back` instead. You can swap in your own artwork and greeting text—see [Customization](#customization). Every image in the [Gallery](#gallery) below captures the reproducible public **Complete** profile, and the [visual fidelity audit](docs/fidelity.md) compares it side-by-side against the reference Mac.

## Features

<table>
  <tr>
    <td width="50%">
      <strong>🌙 Night Owl Colors</strong><br />
      Built-in <code>Night Owl</code> ANSI palette paired with an independent <code>#0B1220</code> background, <code>#D6E4FF</code> foreground, and <code>#7E57C2</code> theme cursor.
    </td>
    <td width="50%">
      <strong>🪟 Transparent Native macOS Window</strong><br />
      Frosted glass via <code>0.88</code> opacity, <code>20</code> blur, translucent cells, transparent titlebar, visible native window buttons, and window shadow.
    </td>
  </tr>
  <tr>
    <td width="50%">
      <strong>🔤 JetBrains Mono Typography</strong><br />
      14 pt <code>JetBrains Mono SemiBold</code> with <code>font-thicken = true</code> and balanced <code>18 × 14</code> pt padding inside a <code>120 × 34</code> starting grid.
    </td>
    <td width="50%">
      <strong>✨ Animated Cursor Trails &amp; GLSL Shaders</strong><br />
      Four original MIT-licensed shaders combined into six built-in presets (plus <code>local</code> for your own files and <code>minimal</code> to disable shaders).
    </td>
  </tr>
  <tr>
    <td width="50%">
      <strong>🦉 Optional Startup Greeting</strong><br />
      <code>Complete</code> launches the block owl and Fastfetch panel (plus <code>fastfetch-big</code> for the FIGlet <code>OWL</code> banner), adapting gracefully to narrow panes.
    </td>
    <td width="50%">
      <strong>🔒 Isolated Ghostty-Only Zsh</strong><br />
      <code>Complete</code> scopes <code>ZDOTDIR</code>, cache, and history strictly to Ghostty—leaving your personal dotfiles, default shell, and other terminals untouched.
    </td>
  </tr>
  <tr>
    <td width="50%">
      <strong>📁 Colorful File Navigation &amp; Git</strong><br />
      <code>eza</code> aliases (<code>ls</code>, <code>ll</code>, <code>la</code>, <code>tree</code>) with Nerd Font icons, <code>gst</code> and <code>glog</code> shortcuts, Glow Markdown (<code>md</code>, <code>mdp</code>), <code>owl-monitor</code>, and optional <code>zoxide</code>.
    </td>
    <td width="50%">
      <strong>⚡ Syntax Highlighting &amp; Autosuggestions</strong><br />
      Pinned <code>zsh-autosuggestions</code> and <code>zsh-syntax-highlighting</code> layered with Powerlevel10k Lean 8 Colors and <code>gitstatusd</code>.
    </td>
  </tr>
  <tr>
    <td width="50%">
      <strong>🛡️ Safe Backup &amp; Restoration</strong><br />
      Dry-run previews, atomic config replacement, SHA-256 checksum guards, and one-command restoration back to your exact pre-install file.
    </td>
    <td width="50%">
      <strong>✅ Automated macOS Checks</strong><br />
      GitHub Actions runs syntax, preset, backup, rollback, refusal, PTY isolation, and doc-link verification on <code>macos-latest</code>.
    </td>
  </tr>
</table>

## Choose Your Profile

Pick **Core** if you already love your shell, or **Complete** for the full reproducible Ghostty-only prompt, greeting, and CLI workflow shown in the gallery.

| Capability | Core | Complete |
| --- | :---: | :---: |
| Night Owl colors, 14 pt JetBrains Mono SemiBold, blur & padding | ✅ | ✅ |
| Animated GLSL cursor trails & all shader presets | ✅ | ✅ |
| Shell & startup files | Your existing shell | Isolated Ghostty-only Zsh |
| Powerlevel10k prompt, owl greeting & Fastfetch | — | ✅ |
| Autosuggestions, syntax highlighting & Git shortcuts | — | ✅ |
| `eza` icons, Glow Markdown & `owl-monitor` (`btop`) | — | ✅ |
| Homebrew CLI prerequisites required | None | `fastfetch figlet eza glow btop` (optional: `zoxide`) |
| External downloads (SHA-256 verified) | None | 3 pinned GitHub archives + `gitstatusd` |

> [!IMPORTANT]
> Neither profile edits your shared shell files (`.zshrc`, `.bashrc`, `.zprofile`), changes your default system shell, or configures Apple Terminal, iTerm2, Kitty, Alacritty, or VS Code. `Complete` runs an isolated interactive Zsh via [shell/start.sh](shell/start.sh) and unexports `ZDOTDIR` so nested shells follow your normal startup rules.

## Installation

New to terminal customization? Follow these steps in Apple Terminal on macOS.

1. **Install Ghostty** — Download [Ghostty](https://ghostty.org/download) (verified on `1.4.0`), move it to **Applications**, and open it once. Save any open work before restarting Ghostty later.
2. **Install the required font** — Download [JetBrainsMono-SemiBold.ttf (v2.304)](https://raw.githubusercontent.com/JetBrains/JetBrainsMono/v2.304/fonts/ttf/JetBrainsMono-SemiBold.ttf), double-click it, and click **Install** in Font Book.
   - Optional checksum verification: `shasum -a 256 ~/Downloads/JetBrainsMono-SemiBold.ttf` should match `1b3bfa1ed5665a4ce3f9feb68d2d4e40e70bf8b4b7d9a3edd418f321b4e166a0`.
   - The installer stops if Ghostty cannot detect `JetBrains Mono SemiBold`.
3. **Verify Git (and Homebrew for Complete)** — Run `git --version`. If prompted, install the Xcode Command Line Tools (`xcode-select --install`). If you plan to install `Complete`, make sure [Homebrew](https://brew.sh/) is available.
4. **Install optional Complete dependencies** — *Core users skip this step.* For `Complete`, install the CLI tools first:

   ```sh
   brew install fastfetch figlet eza glow btop
   brew install zoxide # optional: enables history-aware cd
   ```

5. **Clone this repository:**

   ```sh
   git clone https://github.com/roy-tirtha/ghostty-config.git
   cd ghostty-config
   ```

6. **Preview with `--dry-run`:**

   ```sh
   # Choose one:
   ./scripts/install.sh --profile core --dry-run
   ./scripts/install.sh --profile complete --dry-run
   ```

   Review the destination path, downloads (for `Complete`), backup location, and replacement notice.

7. **Run the installer and choose your profile:**

   ```sh
   # Guided interactive menu (defaults to Core + Original):
   ./scripts/install.sh

   # Or specify your profile explicitly:
   ./scripts/install.sh --profile core
   ./scripts/install.sh --profile complete
   ```

   Type `y` to confirm when prompted. (For non-interactive scripts, add `--yes` only after reviewing `--dry-run`. Passing flags without `--profile` defaults to `core`.)

8. **Reload and verify Ghostty** — Quit Ghostty completely and reopen it, then run:

   ```sh
   ghostty +validate-config
   # Or, if ghostty is not on PATH:
   /Applications/Ghostty.app/Contents/MacOS/ghostty +validate-config
   ```

   On `Complete`, try `fastfetch-big`, `ls`, or the [sample project](docs/fidelity.md#repeat-the-workflows).

9. **Restore your previous config anytime:**

   ```sh
   ./scripts/uninstall.sh --dry-run
   ./scripts/uninstall.sh
   ```

   Quit and reopen Ghostty. Across any number of profile or preset switches, this restores the exact file from **before your first install** (or removes the managed file if you started without one).

> [!WARNING]
> **Replacement, backups & real limitations**
> - The installer checks both `config` and `config.ghostty` in `~/Library/Application Support/com.mitchellh.ghostty/` and `$XDG_CONFIG_HOME/ghostty/` (default `~/.config/ghostty/`). It uses the single existing file or creates `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty`.
> - It **replaces your entire Ghostty config** after saving a SHA-256-verified snapshot to `night-owl/<UTC timestamp>.<suffix>/` beside the target (`before` holds your previous config when present).
> - It refuses multiple config files, symlinks, or manually edited managed configs (protecting your edits from accidental overwrite).
> - Spaces in config paths work; `Complete` rejects quotes (`'`, `"`) and backslashes (`\`). System-wide Zsh files can still run, and `Complete` intentionally bypasses your personal aliases and environment managers.
> - See [docs/installation.md](docs/installation.md) for the full new-Mac walkthrough, path discovery rules, and manual setup.

## Gallery

Every window below captures the reproducible public **Complete** profile (`Original` preset, `aurora` sample workspace, block owl artwork—no personal portrait). Click any screenshot to open the full `2212 × 1486` PNG.

<table>
  <tr>
    <td width="50%" align="center">
      <strong>Startup Greeting &amp; Fastfetch</strong><br />
      <a href="assets/screenshots/welcome.png"><img src="assets/screenshots/welcome.png" alt="Public Complete profile startup greeting showing NIGHT OWL header, block owl artwork, Fastfetch system specs, and blinking block cursor" /></a><br />
      <sub>Automatic startup greeting with neutral owl artwork</sub>
    </td>
    <td width="50%" align="center">
      <strong>FIGlet Banner · <code>fastfetch-big</code></strong><br />
      <a href="assets/screenshots/big.png"><img src="assets/screenshots/big.png" alt="fastfetch-big showing the three-letter FIGlet OWL banner, block owl artwork, and Fastfetch panel" /></a><br />
      <sub>Optional 6-row <code>owl.flf</code> display heading</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <strong>File Navigation &amp; Trees · <code>ls</code>, <code>tree</code></strong><br />
      <a href="assets/screenshots/files.png"><img src="assets/screenshots/files.png" alt="eza ls and tree output with Nerd Font file icons and a palette script running in src" /></a><br />
      <sub><code>eza --icons=auto</code> navigating <code>src/palette.sh</code></sub>
    </td>
    <td width="50%" align="center">
      <strong>Git Workflow · <code>gst</code>, <code>glog -4</code></strong><br />
      <a href="assets/screenshots/git.png"><img src="assets/screenshots/git.png" alt="Git status, graph log, and diff stat with branch and dirty indicators in the Powerlevel10k prompt" /></a><br />
      <sub>Shortcuts for status, graph history, and diff stat</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <strong>Highlighting &amp; Suggestions</strong><br />
      <a href="assets/screenshots/edit.png"><img src="assets/screenshots/edit.png" alt="Zsh syntax highlighting with underlined valid path and muted autosuggestion from history" /></a><br />
      <sub>Underlined paths and muted history suggestions</sub>
    </td>
    <td width="50%" align="center">
      <strong>Markdown Reading · <code>md README.md</code></strong><br />
      <a href="assets/screenshots/glow.png"><img src="assets/screenshots/glow.png" alt="Glow rendering README.md with styled headings and inline code formatting" /></a><br />
      <sub>Styled Markdown via Glow (<code>mdp</code> adds paging)</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <strong>System Monitoring · <code>owl-monitor</code></strong><br />
      <a href="assets/screenshots/monitor.png"><img src="assets/screenshots/monitor.png" alt="btop CPU and memory graphs running on a transparent Ghostty background" /></a><br />
      <sub>Transparent <code>btop</code> scoped to CPU &amp; memory</sub>
    </td>
    <td width="50%" align="center">
      <strong>Transparency &amp; Blur</strong><br />
      <a href="assets/screenshots/glass.png"><img src="assets/screenshots/glass.png" alt="Translucent frosted Night Owl Ghostty window blurred over a colored-circle backdrop" /></a><br />
      <sub><code>0.88</code> opacity &amp; <code>20</code> blur over a colored backdrop</sub>
    </td>
  </tr>
</table>

Also available: the [combined cover capture](assets/screenshots/cover.png) (`fastfetch-simple`, `ls`, and `sh src/palette.sh` over the colored backdrop) and the [8-pair reference comparison](docs/fidelity.md) (baseline `assets/reference/` captures kept separate from the public gallery).

## Shader Gallery

These animated WebP recordings are native `1204 × 182` crops of real 2× Ghostty windows jumping across a Git command (`Control-A` / `Control-E`). Both **Core** and **Complete** support every preset below.

<table>
  <tr>
    <td width="50%" align="center">
      <strong>Original</strong> (default)<br />
      <a href="assets/previews/original.webp"><img src="assets/previews/original.webp" alt="Animated preview of the Original three-pass GLSL cursor trail crossing a Git command" /></a><br />
      <sub><code>blaze.glsl</code> → <code>rainbow.glsl</code> → <code>gradient.glsl</code> · 60 frames · 3.65 s</sub>
    </td>
    <td width="50%" align="center">
      <strong>Ripple</strong><br />
      <a href="assets/previews/ripple.webp"><img src="assets/previews/ripple.webp" alt="Animated preview of the Ripple GLSL shader expanding a ring at each cursor landing" /></a><br />
      <sub><code>ripple.glsl</code> expanding cyan-to-indigo ring · 82 frames · 3.64 s</sub>
    </td>
  </tr>
</table>

<details>
<summary><strong>Compare with the local-only reference shader recording</strong> (not bundled)</summary>

<p align="center">
  <a href="assets/previews/reference.webp"><img src="assets/previews/reference.webp" alt="Animated preview of the separate local-only reference Mac shader stack with a warmer amber streak" /></a><br />
  <sub><strong>Local-only reference (not shipped)</strong> · 85 frames · 3.65 s · Brighter, more opaque amber streak from shaders excluded due to unclear redistribution terms. See <a href="docs/shaders.md#local">docs/shaders.md#local</a> and <a href="THIRD_PARTY_NOTICES.md">THIRD_PARTY_NOTICES.md</a>.</sub>
</p>

</details>

### Supported Presets

| Preset | Shader stack | Visual effect |
| --- | --- | --- |
| `original` *(default)* | `blaze.glsl` → `rainbow.glsl` → `gradient.glsl` | Warm amber core, moving spectrum band, and thin violet-to-cyan streak |
| `ripple` | `ripple.glsl` | Expanding cyan-to-indigo ring scaled to cell height (`0.42 s`) |
| `blaze` | `blaze.glsl` | Tapered hot amber/yellow core and soft glow (`0.24 s`) |
| `rainbow` | `rainbow.glsl` | Moving spectrum trail across cursor width (`0.31 s`) |
| `gradient` | `gradient.glsl` | Narrow violet-to-cyan streak catching up to the cursor (`0.20 s`) |
| `minimal` | *None* | Disables all GLSL passes (`custom-shader-animation = false`) |
| `local` | `~/.config/ghostty/shaders/*.glsl` | Loads your own permitted copies of the 3 reference shaders (never downloaded or replaced) |

### Switch or Disable Shaders

Always pass your active profile (`--profile core` or `--profile complete`)—omitting it defaults to `core`.

```sh
# Switch to Ripple (Complete example):
./scripts/install.sh --profile complete --preset ripple

# Switch to a single shader (Core example):
./scripts/install.sh --profile core --preset blaze

# Disable animated GLSL shaders completely:
./scripts/install.sh --profile complete --preset minimal

# Inspect active shader paths:
ghostty +show-config | grep '^custom-shader'
```

To customize shader timing, colors, or math, edit the GLSL files inside `shaders/` in your clone and rerun the installer. Full details live in [docs/shaders.md](docs/shaders.md).

## Customization

Edit files **inside your clone** (not the managed Ghostty config directly—editing the managed file trips the SHA-256 guard to protect your changes). After saving, rerun `./scripts/install.sh --profile <core|complete> [--preset NAME]`, then quit and reopen Ghostty.

| What to change | File | Setting / control | Default | Action needed |
| --- | --- | --- | --- | --- |
| Background color | [config/config.ghostty](config/config.ghostty) | `background` | `0B1220` | Reinstall + reopen Ghostty |
| Foreground color | [config/config.ghostty](config/config.ghostty) | `foreground` | `D6E4FF` | Reinstall + reopen Ghostty |
| Font & size | [config/config.ghostty](config/config.ghostty) | `font-family`, `font-style`, `font-size` | `JetBrains Mono`, `SemiBold`, `14` | Reinstall + reopen Ghostty |
| Transparency & blur | [config/config.ghostty](config/config.ghostty) | `background-opacity`, `background-blur` | `0.88`, `20` | Reinstall + reopen Ghostty |
| Window padding | [config/config.ghostty](config/config.ghostty) | `window-padding-x`, `window-padding-y` | `18`, `14` | Reinstall + reopen Ghostty |
| Cursor blink | [config/config.ghostty](config/config.ghostty) | `cursor-style`, `cursor-style-blink` | `block`, `true` | Reinstall + reopen Ghostty |
| Shader preset | Installer flag | `--preset NAME` | `original` | Reinstall + reopen Ghostty |
| Greeting & modules | [shell/zshrc](shell/zshrc), [greeting/fastfetch.jsonc](greeting/fastfetch.jsonc) | `owl_greet simple startup` → `big` or remove | `simple` | Reinstall `complete` + new window |
| Greeting artwork & text | [greeting/owl.txt](greeting/owl.txt), [greeting/greeting.zsh](greeting/greeting.zsh) | Block art, heading, gradient, sign-off | Block owl, `NIGHT OWL` | Reinstall `complete` + new window |
| Clock & aliases | [shell/zshrc](shell/zshrc) | `POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS`, `alias` | Includes `time` | Reinstall `complete` + new window |

Example snippet from [config/config.ghostty](config/config.ghostty):

```ini
theme = Night Owl
background = 0B1220
foreground = D6E4FF
background-opacity = 0.88
background-blur = 20
font-size = 14
window-padding-x = 18
window-padding-y = 14
```

Set `background-opacity = 1` for a solid window, or remove `time` from `POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS` in [shell/zshrc](shell/zshrc) to hide the clock. See [docs/customization.md](docs/customization.md) for more examples and isolation details.

## AI Agent Setup

<details>
<summary><strong>🤖 Set up with your favorite AI coding agent</strong> (Codex, Claude Code, Gemini CLI, OpenCode, etc.)</summary>

Copy and paste this prompt into any coding agent with access to this repository:

```text
Set up roy-tirtha/ghostty-config safely on this Mac.

1. Verify the git origin is https://github.com/roy-tirtha/ghostty-config.
2. Check macOS version, CPU architecture, Ghostty, Git, Homebrew, and whether
   Ghostty detects "JetBrains Mono SemiBold".
3. Review scripts/install.sh, scripts/uninstall.sh, scripts/dependencies.sh,
   and shell/start.sh before running anything.
4. Ask me whether I want the "core" or "complete" profile and which shader
   preset I prefer (default: original).
5. If I choose "complete", check whether fastfetch, figlet, eza, glow, btop
   (and optional zoxide) are installed.
6. Run ./scripts/install.sh --profile <core|complete> [--preset <name>] --dry-run
   and clearly explain the destination path, downloads, backup snapshot, and
   full config replacement behavior.
7. Wait for my explicit approval before installing any dependencies or
   replacing my Ghostty configuration.
8. After approval, install the chosen profile, run `ghostty +validate-config`,
   and verify the active profile and shader paths without printing private values.
9. Confirm my shared shell files, default system shell, and other terminal
   configs were left untouched.
10. Tell me how to restart Ghostty and how to restore with ./scripts/uninstall.sh.
```

</details>

## Project Structure

```text
ghostty-config/
├── config/config.ghostty        # Night Owl window, font, blur & cursor
├── presets/                     # 6 built-in shader presets
├── shaders/                     # 4 original MIT GLSL shaders
├── greeting/                    # Owl art, owl.flf, Fastfetch & greeting
├── shell/                       # Ghostty-only Zsh launcher, zshrc & btop
├── scripts/                     # install, uninstall, dependencies & common
├── demo/                        # Sample aurora workspace & backdrop helper
├── assets/
│   ├── screenshots/             # Hero WebP + 9 public Complete PNGs
│   ├── previews/                # Animated WebP cursor recordings
│   └── reference/               # 8 reference Mac PNGs (docs/fidelity.md)
├── docs/                        # Install, customize, shader & help guides
├── tests/                       # check.py suite & compare.py pixel audit
└── .github/workflows/check.yml  # macOS checks CI workflow
```

**Documentation:** [Installation](docs/installation.md) · [Customization](docs/customization.md) · [Shaders](docs/shaders.md) · [Fidelity Audit](docs/fidelity.md) · [Troubleshooting](docs/troubleshooting.md) · [Third-Party Notices](THIRD_PARTY_NOTICES.md)

## Troubleshooting

| Problem | Quick fix |
| --- | --- |
| **Missing font or wrong spacing** | Run `ghostty +list-fonts --family="JetBrains Mono"`. Install `JetBrains Mono SemiBold` v2.304 in Font Book, resolve duplicate faces, and restart Ghostty. |
| **Broken glyphs or short/absent greeting** | Confirm you installed `complete` and enlarge the window (`90 × 21` for `simple`, `90 × 27` for `big`), then run `fastfetch-simple` or `fastfetch-big`. Check `command -v fastfetch figlet eza glow btop`. |
| **No cursor trail / shader issues** | Check window focus, restart Ghostty, and inspect `ghostty +show-config \| grep '^custom-shader'`. To bypass shaders, run `./scripts/install.sh --profile <core\|complete> --preset minimal`. |
| **Install failure or edited backup guard** | A failed download leaves your previous config active. Never disable SHA-256 verification. See [docs/troubleshooting.md](docs/troubleshooting.md) for interrupted locks, multiple configs, symlinks, and edited managed files. |
| **Restore previous settings** | Run `./scripts/uninstall.sh --dry-run`, then `./scripts/uninstall.sh` and reopen Ghostty. |

### Compatibility and Testing

- **Tested locally:** Apple Silicon macOS (`26.7.5`, 2× display scale) with Ghostty `1.4.0`.
- **Automated CI:** GitHub Actions [`macOS checks`](.github/workflows/check.yml) passes on `macos-latest` (`bash -n`, `zsh -n`, `TEST_COMPLETE=1 python3 tests/check.py` covering presets, backup, rollback, refusals, PTY isolation, and links).
- **Not verified:** Fresh GUI setup on a brand-new physical MacBook, Intel (`x86_64`) execution (only the `gitstatusd` checksum is pinned for `x86_64`), and launching Apple Terminal/iTerm2/VS Code GUI apps (only preference sentinels are checked). Linux is not supported.

### License and Attribution

Released under the [MIT License](LICENSE). All four GLSL files in `shaders/` are original MIT-licensed implementations (`original` refers to effect layering order). The `Complete` profile separately downloads pinned, SHA-256-verified releases of `romkatv/powerlevel10k`, `romkatv/gitstatus`, `zsh-users/zsh-autosuggestions`, and `zsh-users/zsh-syntax-highlighting`. Full details and excluded third-party references are documented in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

<div align="center"><sub><a href="#ghostty-config">Back to top</a></sub></div>
