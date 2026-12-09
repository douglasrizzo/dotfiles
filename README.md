# dotfiles

My configuration for an Arch Linux desktop running Hyprland, with the package lists and system files needed to set one up.

## Layout

- `.config/`, `.zshenv`, `.XCompose`: files for the home directory, linked into `$HOME` with [GNU Stow](https://www.gnu.org/software/stow/). `.stow-local-ignore` lists what Stow leaves out.
- `packages/`: pacman and AUR package lists, split into `common.txt` and `hyprland.txt`.
- `root-configs/`: `pacman.conf`, `reflector.conf` and a udev rule that gives the GPUs stable names. `copy.sh` copies them into `/etc`.
- `xorg.conf.d/`: X11 settings, which Hyprland ignores. The keyboard layout and screen blanking already have Hyprland equivalents; the scrolling setup for two trackballs and the disabled DualShock touchpad do not, so the folder stays until those are ported to `.config/hypr/hyprland.lua`.
- `tlmgr_list.txt`: TeX Live packages, for `tlmgr install`.
- `hooks/`: scripts that pre-commit runs.

## Installing

`install.sh` defines its steps as shell functions without calling them. From the repository root, source it and run the steps you need:

```sh
. ./install.sh
install_stuff   # yay, then the common and hyprland package lists
link_stuff      # stow into $HOME, copy root-configs into /etc, enable the waybar user service
link_private_patterns  # clone the private pattern list and link it for the leak-check hook
download_stuff  # Zotero add-ons, into ~/Downloads
install_python  # pyenv and uv
```

Settings that should stay out of this repository go in `~/Documents/zshrc_private.sh` and `~/Documents/profile_private.sh`. zsh sources each one if it exists.

## Leak checks

`pre-commit install` enables the hooks in `.pre-commit-config.yaml`. Two of them keep private data out of commits:

- `gitleaks` blocks secrets such as API keys and tokens.

- `private-patterns` blocks text that is private without being a secret, such as work hostnames or email addresses. It checks staged files, the commit message, and the name and email git will commit with. The patterns come from two files, neither inside the working tree, so neither is ever committed:

  - `.git/info/private-patterns`, for this clone only;
  - `~/.local/share/private-patterns` (or `$XDG_DATA_HOME/private-patterns`), shared by every repository on the machine. `link_private_patterns` links it to a clone of a private repository, so every machine gets the same list.

  Each file holds one extended regular expression per line, matched case-insensitively, with `#` starting a comment. The hook fails if a file exists but cannot be read, or holds an invalid expression. It also fails when the shared file is missing and the commit is by the owner's GitHub identity, so a machine without the list cannot let those commits through unchecked.
