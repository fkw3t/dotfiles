# dotfiles

Personal Arch Linux and Hyprland configuration, managed with GNU Stow.

- **Desktop:** Hyprland, Hypridle, Hyprlock, Waybar, SwayNC, Quickshell volume OSD, Spotify flags, and Compose keys.
- **Terminal and editor:** zsh with fzf, tmux, Git, bat, Neovim, Ghostty, Kitty, and Alacritty.
- **Herdr:** TUI config in `.config/herdr/`; Desktop keys, settings, themes, and the `tmux-prefix` mod in `.config/herdr-app/`.
- **Agent skills:** the shared library in `.agents/skills/`.

## Setup

Install `git`, `stow`, and the apps you plan to use. Clone this repository into `~/dotfiles`, then run:

```sh
cd ~/dotfiles
stow -nv --no-folding --target="$HOME" .
stow -v --no-folding --target="$HOME" .
```

The first command previews the links. Back up conflicting files before applying; don't use `--adopt`. Edit the files in this checkout and rerun Stow when adding paths. Keep machine-specific shell settings in `~/.zshrc.local`; keep secrets and history out of Git.

Use `--no-folding` so Herdr's logs, sockets, sessions, and generated files stay in local directories. Both clients use `Ctrl+S` as the leader. The TUI uses the terminal palette; Herdr Desktop defaults to the `lackluster-bg-17191d` dark theme. An existing layout's theme selection can override that default.

The desktop config is tuned for this machine. On another host, review the monitor outputs and wallpaper path in `.config/hypr/`, the Waybar output in `.config/waybar/config.jsonc`, and the LM Studio path in the Waybar config and status script. Enable `swaync.service` as a user service if you use notifications.
