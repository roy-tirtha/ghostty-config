"""macOS integration checks. All installation targets live in a disposable home."""
import fcntl
import os
from pathlib import Path
import pty
import re
import shutil
import struct
import subprocess
import tempfile
import termios
import unittest

ROOT = Path(__file__).resolve().parents[1]
GHOSTTY = shutil.which("ghostty") or "/Applications/Ghostty.app/Contents/MacOS/ghostty"
INSTALL = ROOT / "scripts/install.sh"
RESTORE = ROOT / "scripts/uninstall.sh"


class Setup(unittest.TestCase):
    def setUp(self):
        work = ROOT / ".work"
        work.mkdir(exist_ok=True)
        tmp = tempfile.TemporaryDirectory(prefix="test home ", dir=work)
        self.addCleanup(tmp.cleanup)
        self.home = Path(tmp.name)
        self.xdg = self.home / "custom path" / "ghostty"
        self.native = self.home / "Library/Application Support/com.mitchellh.ghostty"
        self.target = self.native / "config.ghostty"
        self.env = dict(HOME=str(self.home), CFFIXED_USER_HOME=str(self.home),
                        XDG_CONFIG_HOME=str(self.xdg.parent), SHELL="/bin/zsh",
                        PATH=f"{Path(GHOSTTY).parent}:/usr/bin:/bin:/usr/sbin:/sbin")

    def call(self, *args, ok=True, **env):
        result = subprocess.run(args, cwd=ROOT, env={**self.env, **env}, text=True,
                                capture_output=True, stdin=subprocess.DEVNULL, timeout=25)
        self.assertEqual(result.returncode == 0, ok, (args, result.stdout, result.stderr))
        return result.stdout

    def test_fresh_presets(self):
        self.call(INSTALL, "--dry-run")
        self.assertFalse(self.native.exists())
        self.call(INSTALL, ok=False)
        self.assertFalse(self.target.exists())
        for name in ("original", "minimal", "blaze", "rainbow", "gradient", "ripple"):
            with self.subTest(preset=name):
                self.call(INSTALL, "--yes", "--preset", name)
                self.call(GHOSTTY, "+validate-config")
                effective = self.call(GHOSTTY, "+show-config")
                self.assertIn("theme = Night Owl", effective)
                self.assertNotIn("command =", self.target.read_text())
                self.assertNotIn("launch.sh", effective)
                shaders = re.findall(r"^custom-shader = (.+)$", effective, re.M)
                expected = {"original": ["blaze", "rainbow", "gradient"], "minimal": []}
                self.assertEqual([Path(s).stem for s in shaders], expected.get(name, [name]))
                for s in shaders:
                    path = Path(s)
                    self.assertIn(self.native, path.parents)
                    self.assertEqual(path.read_bytes(), (ROOT / "shaders" / path.name).read_bytes())
        self.call(RESTORE, "--yes")
        self.assertFalse(self.target.exists())
        self.call(RESTORE, "--yes", ok=False)

    def test_backup_switch_restore(self):
        self.xdg.mkdir(parents=True)
        config = self.xdg / "config"
        sentinel = b"# old settings\nfont-size = 19\n"
        config.write_bytes(sentinel)
        keep = [self.xdg / "notes", self.home / ".zshrc", self.home / ".bashrc",
                self.home / ".config/kitty/kitty.conf", self.home / ".config/alacritty/alacritty.toml",
                self.home / "Library/Application Support/Code/User/settings.json",
                self.home / "Library/Preferences/com.apple.Terminal.plist"]
        for file in keep:
            file.parent.mkdir(exist_ok=True, parents=True)
            file.write_bytes(sentinel)
        args = (INSTALL, "--yes", "--preset", "original", "--greeting", "banner")
        self.call(*args)
        first = config.read_bytes()
        self.assertIn("Already installed", self.call(*args))
        self.assertEqual(config.read_bytes(), first)
        self.assertIn("launch.sh' banner", self.call(GHOSTTY, "+show-config"))
        self.call(INSTALL, "--preset", "minimal", "--yes")
        self.assertNotIn(b"launch.sh", config.read_bytes())
        backups = [p.read_bytes() for p in self.xdg.glob("night-owl/*/before")]
        self.assertCountEqual(backups, [sentinel, first])
        self.call(RESTORE, "--dry-run")
        self.assertNotEqual(config.read_bytes(), sentinel)
        self.call(RESTORE, "--yes")
        for file in keep + [config]:
            self.assertEqual(file.read_bytes(), sentinel)

    def test_local_stack(self):
        folder = self.home / ".config/ghostty/shaders"
        folder.mkdir(parents=True)
        names = ("cursor_blaze_tapered", "cursor_smear_rainbow_original", "cursor_smear_gradient")
        files = [folder / (name + ".glsl") for name in names]
        for path in files:
            shutil.copy(ROOT / "shaders/gradient.glsl", path)
        self.call(INSTALL, "--preset", "local", "--yes")
        effective = self.call(GHOSTTY, "+show-config")
        self.assertEqual(re.findall(r"^custom-shader = (.+)$", effective, re.M), list(map(str, files)))
        self.call(RESTORE, "--yes")
        self.assertTrue(all(path.is_file() for path in files))

    def test_failed_validation(self):
        # Force the last validation step to fail after the backup is taken.
        tool = self.home / "ghostty"
        tool.write_text("""#!/bin/bash
if [[ $1 == +validate-config && $2 == *night-owl-config.* ]]; then exit 1; fi
exec "$REAL_GHOSTTY" "$@"
""")
        tool.chmod(0o700)
        self.native.mkdir(parents=True)
        self.target.write_text("font-size = 16")
        self.call(INSTALL, "--yes", PATH=f"{self.home}:{self.env['PATH']}",
                  REAL_GHOSTTY=GHOSTTY, ok=False)
        self.assertEqual(self.target.read_text(), "font-size = 16")
        self.assertEqual(next(self.native.glob("night-owl/*/before")).read_text(), "font-size = 16")
        self.assertFalse(list(self.native.glob(".night-owl-*")))

    def test_refusals(self):
        self.native.mkdir(parents=True)
        self.target.write_text("font-size = 18\n")
        original = self.target.read_bytes()
        self.call(INSTALL, "--yes", "--preset", "local", ok=False)
        self.call(INSTALL, "--yes", "--preset", "../bad", ok=False)
        self.call(INSTALL, "--yes", "--greeting", "banner", SHELL="/bin/bash", ok=False)
        self.xdg.mkdir(parents=True)
        extra = self.xdg / "config"
        extra.touch()
        self.call(INSTALL, "--yes", ok=False)
        extra.unlink()
        extra.symlink_to(self.home / "missing")
        self.call(INSTALL, "--yes", ok=False)
        extra.unlink()
        self.assertEqual(self.target.read_bytes(), original)
        self.call(INSTALL, "--yes")
        managed = self.target.read_bytes()
        self.target.write_bytes(managed + b"# user edit\n")
        self.call(RESTORE, "--yes", ok=False)
        self.call(INSTALL, "--yes", ok=False)
        self.assertTrue(self.target.read_bytes().endswith(b"# user edit\n"))
        self.target.write_bytes(managed)
        next(self.native.glob("night-owl/*/before")).write_bytes(b"corrupt")
        self.call(RESTORE, "--yes", ok=False)
        self.assertEqual(self.target.read_bytes(), managed)

    def test_greeting(self):
        resources = self.home / "resources"
        (resources / "shell-integration").mkdir(parents=True)
        launch = ROOT / "greeting/launch.sh"
        env = dict(self.env, TERM="xterm-ghostty", TERM_PROGRAM="ghostty",
                   GHOSTTY_RESOURCES_DIR=str(resources), SHELL="/usr/bin/true")

        def capture(cols=80, rows=24, style="banner", **override):
            master, slave = pty.openpty()
            try:
                fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack("HHHH", rows, cols, 0, 0))
                subprocess.run([launch, style], env={**env, **override}, check=True,
                               stdin=slave, stdout=slave, timeout=5)
                os.set_blocking(master, False)
                try:
                    return os.read(master, 4096).decode("ascii")
                except BlockingIOError:
                    return ""
            finally:
                os.close(master)
                os.close(slave)

        # A nested interactive Zsh does not pass through Ghostty's command again.
        nested = self.home / "nested"
        nested.write_text("#!/bin/bash\nexec /bin/zsh -fic 'print nested-ok'\n")
        nested.chmod(0o700)
        output = capture(SHELL=str(nested))
        self.assertEqual(output.count("N I G H T"), 1)
        self.assertIn("nested-ok", output)
        self.assertEqual(capture(42, 12).count("N I G H T"), 1)
        self.assertIn("Ghostty", capture(41))
        self.assertIn("Ghostty", capture(style="simple"))
        self.assertEqual(capture(7), "")
        self.assertEqual(capture(rows=2), "")
        self.assertEqual(self.call(launch, "banner", **env), "")
        for program in ("vscode", "Apple_Terminal", "iTerm.app", "WarpTerminal", "kitty", "Alacritty"):
            self.assertEqual(capture(TERM_PROGRAM=program), "")
        for key in ("SSH_TTY", "SSH_CONNECTION", "SSH_CLIENT", "TMUX", "STY", "VSCODE_PID"):
            self.assertEqual(capture(**{key: "present"}), "")
        self.assertEqual(capture(GHOSTTY_RESOURCES_DIR=""), "")
        self.assertEqual(capture(TERM="dumb"), "")

    def test_links_and_media(self):
        for doc in [*ROOT.glob("*.md"), *ROOT.glob("docs/*.md")]:
            for link in re.findall(r'\]\(([^)]+)\)|src="([^"]+)"', doc.read_text()):
                ref = "".join(link).split("#")[0]
                if ref and "://" not in ref:
                    self.assertTrue((doc.parent / ref).is_file(), (doc, ref))
        for preview in (ROOT / "assets/previews").glob("*.webp"):
            self.assertIn(b"ANIM", preview.read_bytes()[:100])
        for shot in (ROOT / "assets/screenshots").glob("*.png"):
            self.assertTrue(shot.read_bytes().startswith(b"\x89PNG\r\n\x1a\n"))


if __name__ == "__main__":
    unittest.main(verbosity=2)
