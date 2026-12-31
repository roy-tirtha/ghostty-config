# From the Mac to Complete

These are native Ghostty 1.4.0 windows on Apple Silicon, macOS 26.7.5, at 2× display scale. **Reference** uses the Mac's Ghostty config, active shader files, actual Powerlevel10k configuration, Oh My Zsh Git plugin, autosuggestions and syntax highlighting in a disposable session. **Complete** uses the public installer with fresh shell dependencies. Click either image for its full 2212 × 1486 PNG.

## Visual comparison

| Workflow | Reference | Complete | Changed RGB pixels |
| --- | --- | --- | ---: |
| Glass and greeting | [![Glass and greeting in reference Ghostty](../assets/reference/cover.png)](../assets/reference/cover.png) | [![Glass and greeting in Complete](../assets/screenshots/cover.png)](../assets/screenshots/cover.png) | 3,949 |
| Startup | [![Startup in reference Ghostty](../assets/reference/welcome.png)](../assets/reference/welcome.png) | [![Startup in Complete](../assets/screenshots/welcome.png)](../assets/screenshots/welcome.png) | 3,734 |
| Directory navigation | [![Directory navigation in reference Ghostty](../assets/reference/files.png)](../assets/reference/files.png) | [![Directory navigation in Complete](../assets/screenshots/files.png)](../assets/screenshots/files.png) | 3,555 |
| Git status, history and diff | [![Git status, history and diff in reference Ghostty](../assets/reference/git.png)](../assets/reference/git.png) | [![Git status, history and diff in Complete](../assets/screenshots/git.png)](../assets/screenshots/git.png) | 2,924 |
| Highlighting and suggestion | [![Highlighting and suggestion in reference Ghostty](../assets/reference/edit.png)](../assets/reference/edit.png) | [![Highlighting and suggestion in Complete](../assets/screenshots/edit.png)](../assets/screenshots/edit.png) | 2,414 |
| Markdown | [![Markdown in reference Ghostty](../assets/reference/glow.png)](../assets/reference/glow.png) | [![Markdown in Complete](../assets/screenshots/glow.png)](../assets/screenshots/glow.png) | 2,053 |
| Background blur | [![Background blur in reference Ghostty](../assets/reference/glass.png)](../assets/reference/glass.png) | [![Background blur in Complete](../assets/screenshots/glass.png)](../assets/screenshots/glass.png) | 3,021 |
| CPU and memory | [![CPU and memory in reference Ghostty](../assets/reference/monitor.png)](../assets/reference/monitor.png) | [![CPU and memory in Complete](../assets/screenshots/monitor.png)](../assets/screenshots/monitor.png) | 20,852 |

[compare.py](../tests/compare.py) counts pixels whose decoded RGB values differ at the same coordinates, across all 3,287,032 pixels per pair. No alignment, masking or normalization is applied to those counts. Large blank regions make a percentage alone misleading. The Git pair matches exactly from the left edge through pixel 1849 across the full height. Its differences start at x = 2016 in the clock column. The top-left 400 × 680 startup region matches exactly, including the block owl. Other differences include blinking cursor phase, time, live counters, graph history and small edge changes. The comparisons do not establish identical rendering across displays or versions.

| Reference shaders (Local only) | Installed shaders (Original) |
| --- | --- |
| ![Reference cursor, amber core](../assets/previews/reference.webp) | ![Complete cursor, rainbow trail](../assets/previews/original.webp) |

ScreenCaptureKit recorded real Zsh line editor jumps. The previews retain native pixels in a 1204 × 182 crop. The reference has 85 frames over 3.645 seconds. Original has 60 over 3.648 seconds. [Ripple](../assets/previews/ripple.webp) has 82 over 3.640 seconds. Repeated frames can merge in WebP. The reference is warmer and more opaque. Reproducing its exact shader math requires independently authorized [Local files](shaders.md#local).

### What changed for privacy and portability

- The real greeting had a personal heading, login identity, portrait via Kitty graphics, machine name and personalized sign-off. Both public runs use the same neutral heading, original block owl, safe Fastfetch fields and neutral sign-off. Both use a short demo title and a local Git project without a remote. No private history or profile is shipped.
- The normal startup uses a simple heading. The Mac's separate big greeting used a custom ANSI Shadow font, a trailing empty row, tightly joined letters and fixed subtitle indentation. Its license was unclear. [Complete's big greeting](../assets/screenshots/big.png) uses a new three-letter FIGlet font, six 29-cell rows and explicit inter-letter space. The private font comparison stays out of the gallery. The artwork is intentionally different.
- No missing glyph was apparent in the selected workflows. A transient narrow startup grid could suppress the panel. The launcher now rechecks it for up to 320 ms. The normal panel needs 90 × 21, the big panel 90 × 27 and the large heading 32 × 14. Smaller panes show the short heading or remain quiet below 10 × 4. These are startup choices. Re-run the greeting after resizing.
- The old btop theme pointed into an outdated Cellar version. The demo selects Solarized Dark by name and limits both runs to CPU and memory. The setup omits network, process, disk and account panels. Live usage values and computer model naturally vary.

## Visual dependencies

| Layer | What produces it |
| --- | --- |
| Core window | [Ghostty config](../config/config.ghostty), built-in Night Owl, #0B1220 background, #D6E4FF text, #7E57C2 theme cursor, 0.88 opacity, blur 20 and translucent cells. Balanced 18 × 14 point padding, transparent native titlebar, visible buttons and shadow. Requested grid 120 × 34. The measured session reported 125 × 36 after macOS sizing. |
| Type and symbols | JetBrains Mono 2.304 SemiBold at 14 pt with thickening. Both installations' `ghostty +show-face` reported JetBrains Mono for text, ❯, · and ▼, Symbols Nerd Font for branch, folder and Fastfetch icons, and Ghostty sprites for the frame and block drawing. No extra patched face was installed. |
| Effects | [Presets and shader sources](shaders.md). Complete keeps the blinking block during shell integration. |
| Prompt | macOS Zsh 5.9 and pinned Powerlevel10k Lean 8 Colors. [Local overrides](../shell/zshrc) select Nerd Font v3, OS, directory, Git, blue dotted two-line frame, green or red prompt character, status, duration, background jobs and 12-hour clock. No Oh My Zsh installation needed. Unused account and environment segments are excluded. |
| Editing | Pinned zsh-autosuggestions reads the separate history. The muted suffix follows a prefix you typed. Right Arrow accepts it. zsh-syntax-highlighting loads last for executable names and underlined paths. |
| Greeting | Fastfetch 2.73.1, [module list](../greeting/fastfetch.jsonc), [owl](../greeting/owl.txt), [gradient](../greeting/greeting.zsh) and FIGlet 2.2.5 with [owl.flf](../greeting/owl.flf). `fastfetch-simple` and `fastfetch-big` repeat the two styles. |
| Files and Git | eza 0.23.5 with `--icons=auto` and shell-local LS_COLORS. `ls`, `ll`, `la` and `tree` select normal, long, long with hidden files and tree output. `gst` is `git status`. `glog` is `git log --oneline --decorate --graph`. Apple Git 2.54.0 here. Optional zoxide 0.10.0 extends `cd`. |
| Reading and monitoring | Glow 3.1.1 via `md` or its paged version `mdp`. btop 1.4.8 via `owl-monitor` with a disposable [configuration](../shell/btop.conf). |
| Backdrop | The cover and glass comparison use a temporary window of colored circles behind Ghostty. macOS applies the blur. Your desktop determines the result. Other shots are isolated window captures with native decorations and no outside shadow margin. |

Versions above identify the capture environment. The CLI programs installed by Homebrew can change. [Dependency pins](../scripts/dependencies.sh) lock the prompt, plugins and architecture-specific Git helper.

## Repeat the workflows

After installing Complete, run the following from the clone. The script creates a new local repository with four sample commits and two working changes. It refuses to reuse an existing `aurora` directory.

```sh
./demo/workspace.sh
cd aurora
```

For short prompt paths like the gallery, run the script by absolute path from an empty demo home instead. Start each workflow there in `aurora`, clear the window and enter the commands individually.

| View | Commands in order |
| --- | --- |
| Welcome and cover | Open a new window for the automatic greeting. For the cover use `fastfetch-simple`, `ls`, `sh src/palette.sh`. |
| Big heading | `fastfetch-big` |
| Navigation | `ls`, `tree`, `cd src`, `./palette.sh` |
| Git | `gst`, `glog -4`, `git diff --stat`. Press q if the pager opens. |
| Editing | `tree -L 2`, `sh tests/check.sh`, then type `sh tests/` and pause. |
| Markdown | `md README.md` |
| Glass | `tree`, `ls`, `sh tests/check.sh` |
| Activity | Run `owl-monitor`, let it collect samples and press q to exit. |

To try the same backdrop from the clone, run the following and bring Ghostty forward. Click the backdrop to dismiss it or wait one minute. It does not change your wallpaper.

```sh
out=$(mktemp -d)
clang -fobjc-arc -framework Cocoa demo/backdrop.m -o "$out/backdrop" && "$out/backdrop" &
```

## Test boundary

The installer ran under separate temporary HOME, CFFIXED_USER_HOME and XDG directories. Ghostty was launched with default config discovery disabled and the installed entry specified explicitly. macOS login reset HOME in an initial probe. For the comparison, the initial command therefore used `/usr/bin/env` to set the disposable home, cache and Git pager before running the exact installed launcher. We checked the shell's HOME and ZDOTDIR. The Mac's app, system files, registered fonts and installed CLI executables were shared. Complete downloaded its own plugins and Git helper. GitHub Actions [`macOS checks`](../.github/workflows/check.yml) also runs `TEST_COMPLETE=1 python3 tests/check.py` on `macos-latest`. These checks are headless/local; fresh GUI installs on a physical MacBook and Intel (`x86_64`) execution remain unverified.

Run `TEST_COMPLETE=1 python3 tests/check.py` on a Mac with the prerequisites and network access. The suite checks config imports, repeat installs, backup, rollback, failure handling, narrow panes and interactive shells under different TERM_PROGRAM values. It checks sentinel preferences for Apple Terminal, VS Code and iTerm2. It does not launch those other GUI apps. For the screenshot comparison run `python3 tests/compare.py` with Pillow available.
