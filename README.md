# Pacman Hook for Adding Comments to Explicitly Installed Packages

Fork of [Bekaboo/pacman-install-comments](https://github.com/Bekaboo/pacman-install-comments) with several improvements:
- Enter package comment directly in the terminal instead of needing vim
- In the original script, on any package operation, every uncommented explicitly installed package would be added to the file. This script only adds packages to the log file when they are explicitly installed.
- Cleaned up scripts
- Added license

The original README is adapted below.

This is a post transaction hook for adding comments to explicitly installed packages through Arch Linux's package manager `pacman`.

The hook is triggered every time a package is installed or uninstalled. When a package is installed, you are prompted to add a comment through the terminal that will be logged.

The file is stored in $HOME/.local/share/pacman-comments.txt. It is formatted with each package on one line, with the comment following it separated by a tab:

```
pkg_a	comments
pkg_b	comments
pkg_c	comments
```

## Installation

```bash
sudo ./install.sh
```

You may want to add `HookDir = /etc/pacman.d/hooks` to your pacman config file, though it is enabled by default.

## Uninstallation

```bash
sudo ./uninstall.sh
```

The comment file is not removed by the uninstall script.