"""Exercise the real installers without installing packages or touching $HOME."""
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

REPO = Path(__file__).resolve().parents[1]
STOW = shutil.which('stow')
BASH = shutil.which('bash')


@unittest.skipUnless(STOW, 'GNU Stow is required')
class InstallersTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.home = self.root / 'home with spaces'
        self.home.mkdir()
        self.bin = self.root / 'bin'
        self.bin.mkdir()
        self.log = self.root / 'commands'
        self.env = dict(os.environ, HOME=str(self.home),
                        PATH=f'{self.bin}:{os.environ["PATH"]}', LOG=str(self.log),
                        TEST_OS='Linux', DRY_RUN='0')
        self.env.pop('DOTFILES_OS', None)
        self.mock('uname', 'echo "$TEST_OS"')
        self.mock('sudo', 'exec "$@"')
        for name in ('pacman', 'brew', 'paru'):
            self.mock(name, f'echo "{name} $*" >> "$LOG"\n'
                      'for arg in "$@"; do\n'
                      '  if [ "$arg" = "${FAIL_PACKAGE:-}" ]; then exit 42; fi\n'
                      'done')
        self.mock('git', 'echo "git $*" >> "$LOG"\n'
                  'if [ "$1" = clone ]; then mkdir -p "$3"; fi')
        self.mock('stow', f'echo "stow $*" >> "$LOG"\nexec "{STOW}" "$@"')

    def mock(self, name, body):
        path = self.bin / name
        path.write_text('#!/bin/sh\n' + body + '\n')
        path.chmod(0o755)

    def master(self, platform, *args):
        return subprocess.run([BASH, str(REPO / f'master-installscript-{platform}.sh'), *args],
                              env=self.env, cwd=self.root, text=True, capture_output=True)

    def assert_ok(self, result):
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_macos_only_requested_configs_and_safe_rerun(self):
        self.env['TEST_OS'] = 'Darwin'
        rc = self.home / '.zshrc'
        rc.write_text('original shell config')
        code = self.home / 'Library/Application Support/Code/User'
        code.mkdir(parents=True)
        (code / 'settings.json').write_text('original editor config')
        profile = self.home / '.bash_profile'
        profile.write_text('original profile')
        self.assert_ok(self.master('macos'))
        self.assertEqual(rc.resolve(), REPO / 'zsh/.zshrc')
        self.assertEqual(profile.resolve(), REPO / 'bash/.bashrc')
        self.assertEqual(next(self.home.glob('.bash_profile.before-dotfiles.*')).read_text(), 'original profile')
        self.assertEqual((code / 'settings.json').resolve(), REPO / 'vscode/settings.json')
        self.assertEqual((self.home / '.vscodevimrc').resolve(), REPO / 'vscodevimrc/.vscodevimrc')
        self.assertEqual(next(self.home.glob('.zshrc.before-dotfiles.*')).read_text(), 'original shell config')
        self.assertEqual(next(code.glob('settings.json.before-dotfiles.*')).read_text(), 'original editor config')
        configs = {p.name for p in (self.home / '.config').iterdir()}
        self.assertEqual(configs, {'nvim', 'starship', 'yazi'})
        stowed = {line.split()[-1] for line in self.log.read_text().splitlines() if line.startswith('stow ')}
        self.assertEqual(stowed, {'nvim', 'starship', 'yazi', 'bash', 'zsh', 'ideavimrc', 'vscodevimrc'})
        self.assertNotIn('pacman', self.log.read_text())
        self.assertNotIn('paru', self.log.read_text())
        self.assertIn('brew install --cask visual-studio-code', self.log.read_text())
        backups = sorted(self.home.rglob('*.before-dotfiles.*'))
        self.assert_ok(self.master('macos'))
        self.assertEqual(sorted(self.home.rglob('*.before-dotfiles.*')), backups)

    def test_linux_preserves_config_list(self):
        self.assert_ok(self.master('linux'))
        stowed = {line.split()[-1] for line in self.log.read_text().splitlines() if line.startswith('stow ')}
        self.assertEqual(stowed, set('bash zsh starship kitty fastfetch cava nvim yazi hypr waybar wofi swappy ideavimrc clang-format vscodevimrc code-oss cursor gtk-3.0 gtk-4.0 mimeapps gh glab ruff htop wallpaper'.split()))
        self.assertNotIn('brew', self.log.read_text())
        self.assertIn('paru -S --needed --noconfirm google-chrome', self.log.read_text())
        self.assert_ok(self.master('linux'))

    def test_dry_runs_do_not_mutate_or_install(self):
        for platform in ('linux', 'macos'):
            self.assert_ok(self.master(platform, '--dry-run'))
            self.assertEqual(list(self.home.iterdir()), [])
            self.assertFalse(self.log.exists())
            self.assertEqual(self.master(platform, '--dry-run', 'extra').returncode, 2)

    def test_wrong_platform_and_package_failure_stop_setup(self):
        self.assertNotEqual(self.master('macos').returncode, 0)
        self.assertFalse(self.log.exists())
        self.env['FAIL_PACKAGE'] = 'neovim'
        self.assertEqual(self.master('linux').returncode, 42)
        self.assertFalse((self.home / '.config/nvim/init.lua').exists())
        self.assertNotIn('pacman -S --needed --noconfirm yazi', self.log.read_text())

    def test_bash_starts_without_optional_blesh(self):
        for name in ('starship', 'fzf', 'zoxide'):
            self.mock(name, 'exit 0')
        result = subprocess.run([BASH, '--noprofile', '--norc', '-ic',
                                 'source "$1"; echo shell-ready', 'bash', str(REPO / 'bash/.bashrc')],
                                env=dict(self.env, TERM='xterm'), text=True, capture_output=True)
        self.assert_ok(result)
        self.assertIn('shell-ready', result.stdout)
        self.assertNotIn('No such file', result.stderr)
        self.assertNotIn('command not found', result.stderr)

    def test_broken_symlink_is_preserved(self):
        target = self.home / '.ideavimrc'
        target.symlink_to(self.home / 'missing')
        result = subprocess.run([BASH, str(REPO / 'installscripts/install-ideavimrc.sh')],
                                env=self.env, text=True, capture_output=True)
        self.assert_ok(result)
        self.assertEqual(target.resolve(), REPO / 'ideavimrc/.ideavimrc')
        backup = next(self.home.glob('.ideavimrc.before-dotfiles.*'))
        self.assertTrue(backup.is_symlink())
        self.assertEqual(os.readlink(backup), str(self.home / 'missing'))


if __name__ == '__main__':
    unittest.main()
