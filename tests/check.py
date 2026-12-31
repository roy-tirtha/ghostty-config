"""macOS integration checks. All installation targets live in a disposable home."""
import fcntl
import os
from pathlib import Path
import pty
import re
import select
import time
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
                                capture_output=True, stdin=subprocess.DEVNULL, timeout=540)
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
                self.assertNotIn("start.sh", effective)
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
        args = (INSTALL, "--yes", "--preset", "original", "--profile", "core")
        self.call(*args)
        first = config.read_bytes()
        self.assertIn("Already installed", self.call(*args))
        self.assertEqual(config.read_bytes(), first)
        self.assertNotIn("start.sh", self.call(GHOSTTY, "+show-config"))
        self.call(INSTALL, "--preset", "minimal", "--yes")
        self.assertNotIn(b"start.sh", config.read_bytes())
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
        self.call(INSTALL, "--yes", "--profile", "bad", ok=False)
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

    def test_dependencies(self):
        self.call(INSTALL, "--profile", "unknown", "--yes", ok=False)
        self.call(INSTALL, "--profile", "complete", "--yes", ok=False)
        fake = self.home / "ghostty"
        fake.write_text('#!/bin/sh\nif [ "$1" = +list-fonts ]; then echo Menlo; exit; fi\nexec "$REAL" "$@"\n')
        fake.chmod(0o700)
        self.call(INSTALL, "--profile", "core", "--yes", ok=False,
                  PATH=f"{self.home}:{self.env['PATH']}", REAL=GHOSTTY)
        self.assertFalse(self.target.exists())

    def test_greeting(self):
        script = ROOT / "greeting/greeting.zsh"

        def capture(cols, rows, style="big"):
            master, slave = pty.openpty()
            try:
                fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack("HHHH", rows, cols, 0, 0))
                env = dict(self.env, TERM="xterm-ghostty", LANG="en_US.UTF-8",
                           PATH=os.environ["PATH"], owl_dir=str(script.parent))
                # Use a PTY for stty, a pipe for the lettering.
                return subprocess.check_output(
                    ["/bin/zsh", "-f", "-c", 'source "$1"; owl_greet "$2"', "test", script, style],
                    stdin=slave, env=env, timeout=10).decode()
            finally:
                os.close(master)
                os.close(slave)

        self.assertEqual(capture(9, 12), "")
        self.assertEqual(capture(120, 3), "")
        self.assertIn("NIGHT OWL", capture(31, 14))
        self.assertIn("NIGHT OWL", capture(80, 30, "simple"))
        if shutil.which("figlet"):
            text = re.sub(r"\x1b\[[0-9;]*m", "", capture(32, 14))
            self.assertEqual([len(row) for row in text.splitlines()[:6]], [29]*6)
            self.assertIn("M A C", text)
            self.assertNotIn("access granted", text)

    @unittest.skipUnless(os.environ.get("TEST_COMPLETE") == "1", "requires CLI tools and network")
    def test_complete(self):
        self.native.mkdir(parents=True)
        self.target.write_text("font-size = 17\n")
        keep = [self.home / name for name in (".zshrc", ".zprofile", ".zshenv", ".zlogin",
                ".zsh_history", "Library/Preferences/com.googlecode.iterm2.plist",
                "Library/Preferences/com.apple.Terminal.plist", "Library/Application Support/Code/User/settings.json")]
        for f in keep:
            f.parent.mkdir(parents=True, exist_ok=True)
            f.write_text("echo PRIVATE_STARTUP\n")
        env = dict(PATH=os.environ["PATH"], LANG="en_US.UTF-8")
        args = (INSTALL, "--profile", "complete", "--yes")
        self.call(*args, "--dry-run", **env)
        self.assertEqual(self.target.read_text(), "font-size = 17\n")
        self.call(*args, **env)
        self.assertIn("Already installed", self.call(*args, **env))
        self.call(GHOSTTY, "+validate-config")
        self.assertIn("start.sh", self.call(GHOSTTY, "+show-config"))
        release = self.native / "night-owl" / self.target.read_text().splitlines()[0].split()[-1]
        resources = Path(GHOSTTY).resolve().parents[1] / "Resources/ghostty"
        launch = ["/bin/bash", "--noprofile", "--norc", release / "start.sh"]
        for program in ("ghostty", "vscode", "Apple_Terminal", "iTerm.app", "kitty"):
            with self.subTest(program=program):
                master, slave = pty.openpty()
                try:
                    fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack("HHHH", 34, 120, 0, 0))
                    shell_env = dict({**self.env, **env}, PATH="/usr/bin:/bin:/usr/sbin:/sbin",
                                     TERM="xterm-ghostty", TERM_PROGRAM=program,
                                     GHOSTTY_RESOURCES_DIR=str(resources))
                    with subprocess.Popen(launch, cwd=self.home, env=shell_env, stdin=slave,
                                          stdout=slave, stderr=slave) as proc:
                        marker = self.home / "profile-ok"
                        marker.unlink(missing_ok=True)
                        os.write(master, b"(( $+functions[p10k] && $+functions[_zsh_highlight] && $+functions[_zsh_autosuggest_start] )) && touch profile-ok\nexit 0\n")
                        data = b""
                        deadline = time.monotonic() + 20
                        while time.monotonic() < deadline:
                            if select.select([master], [], [], .1)[0]:
                                data += os.read(master, 16384)
                            elif proc.poll() is not None:
                                break
                        if proc.poll() is None:
                            proc.kill()
                            self.fail("Shell did not exit")
                    self.assertNotIn(b"PRIVATE_STARTUP", data)
                    self.assertEqual(marker.exists(), program == "ghostty")
                    self.assertEqual(b"NIGHT OWL" in data, program == "ghostty")
                finally:
                    os.close(master)
                    os.close(slave)
        self.assertFalse((self.home / ".cache").exists() and list((self.home / ".cache").glob("p10k*")))
        self.call(INSTALL, "--profile", "core", "--yes")
        self.assertNotIn("command =", self.target.read_text())
        self.call(RESTORE, "--yes")
        self.assertEqual(self.target.read_text(), "font-size = 17\n")
        for f in keep:
            self.assertEqual(f.read_text(), "echo PRIVATE_STARTUP\n")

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
