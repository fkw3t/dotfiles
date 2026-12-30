# dotfiles

Personal Arch Linux and Hyprland configuration, managed with GNU Stow.

- **Desktop:** Hyprland, Hypridle, Hyprlock, Waybar, SwayNC, Quickshell volume OSD, Spotify flags, and Compose keys.
- **Terminal and editor:** zsh with fzf, tmux, Git, bat, Neovim, Ghostty, Kitty, and Alacritty.
- **Agent skills:** the shared library in `.agents/skills/`.

## Setup

Install `git`, `stow`, and the apps you plan to use. Clone this repository into `~/dotfiles`, then run:

```sh
cd ~/dotfiles
stow -nv --target="$HOME" .
stow -v --target="$HOME" .
```

The first command previews the links. Back up conflicting files before applying; don't use `--adopt`. Edit the files in this checkout and rerun Stow when adding paths. Keep machine-specific shell settings in `~/.zshrc.local`; keep secrets and history out of Git.

The desktop config is tuned for this machine. On another host, review the monitor outputs and wallpaper path in `.config/hypr/`, the Waybar output in `.config/waybar/config.jsonc`, and the LM Studio path in the Waybar config and status script. Enable `swaync.service` as a user service if you use notifications.
