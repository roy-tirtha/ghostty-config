# Night Owl for Ghostty

Deep blue glass, JetBrains Mono and a moving cursor trail for macOS. Keep your shell with **Core**, or get the prompt, greeting and tools shown here with **Complete**.

![Complete in a native Ghostty window showing the owl, Fastfetch, Git prompt and a palette script](assets/screenshots/cover.png)

**Complete · Original preset** · [Compare eight Retina window pairs](docs/fidelity.md) · [See the cursor effects](docs/shaders.md)

## Choose your setup

| | Core | Complete |
| --- | --- | --- |
| Night Owl, 14 pt SemiBold, blur and shaders | Yes | Yes |
| Shell | Your normal shell | Isolated Zsh for Ghostty |
| Prompt and startup | Yours | Powerlevel10k and the owl greeting |
| Editing and commands | Yours | Suggestions, highlighting, Git shortcuts, file icons and monitoring |

Neither profile edits your shared shell files, changes your default shell or configures other terminals. Complete skips your personal Zsh startup files in Ghostty.

## Install

1. Install [Ghostty](https://ghostty.org/download). Open [JetBrains Mono SemiBold 2.304](https://raw.githubusercontent.com/JetBrains/JetBrainsMono/v2.304/fonts/ttf/JetBrainsMono-SemiBold.ttf) in Font Book and click **Install**. Run `git --version` and finish any macOS developer tools prompt.
2. **Complete only** — with [Homebrew](https://brew.sh/) installed, run `brew install fastfetch figlet eza glow btop`. Core skips this step.
3. Open Apple Terminal and run the following once.

```sh
git clone https://github.com/roy-tirtha/ghostty-config.git
cd ghostty-config
./scripts/install.sh
```

Choose `core` or `complete`, press Return for the Original trail and review the destination. Confirm with `y`, then quit and reopen Ghostty. Complete downloads checksum-verified plugins and a Git helper.

> The installer backs up and replaces the **whole Ghostty config**. To preview first, run `./scripts/install.sh --profile complete --dry-run` or substitute `core`. [New Mac guide and manual setup](docs/installation.md)

## Inside Complete

Every window below comes from the installed Complete profile. Click an image to inspect the full 2212 × 1486 capture.

| Start with the owl · `fastfetch-big` | Navigate · `tree` and `cd src` |
| --- | --- |
| [![Gradient OWL lettering and Fastfetch](assets/screenshots/big.png)](assets/screenshots/big.png) | [![File icons and a shell script running in src](assets/screenshots/files.png)](assets/screenshots/files.png) |
| **Review changes · `gst` and `glog -4`** | **Edit · Zsh highlights and suggests a command** |
| [![Git status, history and diff](assets/screenshots/git.png)](assets/screenshots/git.png) | [![Highlighted command with a muted history suggestion](assets/screenshots/edit.png)](assets/screenshots/edit.png) |
| **Read Markdown · `md README.md`** | **Watch CPU and memory · `owl-monitor`** |
| [![Rendered Markdown in Glow](assets/screenshots/glow.png)](assets/screenshots/glow.png) | [![btop graphs without processes or network details](assets/screenshots/monitor.png)](assets/screenshots/monitor.png) |

[Automatic greeting](assets/screenshots/welcome.png) · [Transparency and blur](assets/screenshots/glass.png) · [Try the sample project](docs/fidelity.md#repeat-the-workflows)

The public greeting uses original owl artwork in place of a personal portrait. The [visual audit](docs/fidelity.md) explains the other privacy changes and the differences from the reference Mac.

## Choose a cursor

Both profiles support these effects. The recordings show Complete. Try Control-A and Control-E on a long command.

**Original** layers three independently written shaders.

![A real Ghostty cursor crossing a Git command in a rainbow trail](assets/previews/original.webp)

**Ripple** marks each landing with an expanding ring.

![A real Ghostty cursor landing inside a ring](assets/previews/ripple.webp)

Run `./scripts/install.sh --profile complete --preset ripple` to switch, or choose `minimal` for no shaders. Specify your profile each time. To adjust font size, opacity or padding, edit [config/config.ghostty](config/config.ghostty) in the clone and reinstall. [More customization](docs/customization.md)

## Restore or troubleshoot

Run `./scripts/uninstall.sh --dry-run`, then `./scripts/uninstall.sh` and reopen Ghostty. This restores the original entry across profile changes, or removes the managed file if you started without one. Private snapshots remain beside the config.

If the greeting is short, enlarge the window and run `fastfetch-simple`. For a missing font, multiple configs or edited backups, see [troubleshooting](docs/troubleshooting.md).

<details>
<summary><strong>Install with a coding agent</strong></summary>

> Verify the origin at https://github.com/roy-tirtha/ghostty-config and read the installer, dependency pins, shell launcher and restore script. Check macOS, Ghostty, Git and JetBrains Mono SemiBold. Ask which profile I want. Check the Complete CLI dependencies if selected. Run the chosen profile with --dry-run and explain the destination, downloads, backup and replacement. Get approval before installing dependencies or replacing settings. Never edit shared shell files or change my default shell. Install, validate Ghostty and verify the active profile and shader paths without printing private values. Tell me how to restart and restore.

</details>

Tested locally on Apple Silicon with Ghostty 1.4.0. Fresh macOS and Intel execution remain unverified. [MIT](LICENSE) · [Third-party notices](THIRD_PARTY_NOTICES.md)
