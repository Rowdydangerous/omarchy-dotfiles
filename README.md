# omarchy-dotfiles

Personal Omarchy / Hyprland dotfiles. The centerpiece is my custom **keyboard shortcuts** (`hypr/bindings.lua`) and **input preferences** (`hypr/input.lua`), plus the supporting config that makes them useful across machines.

> ⚠️ Per Omarchy convention, nothing here is edited in `/usr/share/omarchy/`. All customization lives in `~/.config/`.

## What's in this repo

| Path | What it is |
|------|------------|
| `hypr/bindings.lua` | Custom Hyprland keybindings (SUPER+E file manager, VPN, Opencode, screenshot, voxtype dictation, emojis, Google Messages / To Do / GCAL webapps, GCAL tui, workspace-to-monitor, cogitator-v2 menu, push-to-talk dictation) |
| `hypr/input.lua` | Input preferences: Caps Lock as Caps Lock (not Compose), natural touchpad scroll, clickfinger right-click, scroll factor, touchpad gestures for workspace switching |
| `hypr/looknfeel.lua` | Look & feel: chamfered corners (rounding 14, power 1.0) |
| `hypr/monitors.lua` | Monitor layout: hiDPI laptop + 2 external Acer QHD displays (hardware-specific — edit `desc:` matches on a new machine) |
| `hypr/hyprland.lua` | Hyprland entry point that loads Omarchy defaults + your overrides |
| `omarchy/shell.json` | Omarchy shell / bar layout (cogitator plugins, idle lock 300s / screensaver 150s) |
| `omarchy/extensions/omarchy-menu.jsonc` | Custom Quickshell menu entries |
| `omarchy/hooks/theme-set` + `theme-set.d/` | Automation hooks that run on theme change (GTK, Qt, Discord, Spotify, Firefox, terminal themes, etc.) |
| `omarchy/themes/*/{colors.toml,shell.toml,icons.theme}` | Custom theme color overlays (background PNGs excluded — re-download or set your own wallpaper) |
| `plugins.list` | IDs of cloned Omarchy shell plugins to re-install on a new machine (`omarchy plugin clone <id>`) |
| `alacritty/`, `foot/`, `ghostty/`, `kitty/` | Terminal configs |
| `starship.toml` | Starship prompt config |
| `git/config` | Git aliases and preferences |
| `bash/{bashrc,bash_profile,profile}` | Bash shell config |

## Quick start on a new machine

1. Install Omarchy (if not already), then clone this repo:

```bash
git clone https://github.com/Rowdydangerous/omarchy-dotfiles.git ~/.config/omarchy-dotfiles
```

2. Apply the Hyprland keybindings & input (the core ask):

```bash
cp ~/.config/omarchy-dotfiles/hypr/bindings.lua ~/.config/hypr/bindings.lua
cp ~/.config/omarchy-dotfiles/hypr/input.lua ~/.config/hypr/input.lua
```

Hyprland auto-reloads on save. Validate with:

```bash
hyprctl reload
hyprctl configerrors
```

3. Apply the rest as desired:

```bash
# Omarchy shell / bar / menu
cp ~/.config/omarchy-dotfiles/omarchy/shell.json ~/.config/omarchy/shell.json
cp ~/.config/omarchy-dotfiles/omarchy/extensions/omarchy-menu.jsonc ~/.config/omarchy/extensions/omarchy-menu.jsonc
omarchy restart shell

# Custom themes (colors only; set your own wallpaper separately)
cp -r ~/.config/omarchy-dotfiles/omarchy/themes/. ~/.config/omarchy/themes/

# Hooks
cp ~/.config/omarchy-dotfiles/omarchy/hooks/theme-set ~/.config/omarchy/hooks/theme-set
cp -r ~/.config/omarchy-dotfiles/omarchy/hooks/theme-set.d/. ~/.config/omarchy/hooks/theme-set.d/

# Terminals, starship, git, bash
cp ~/.config/omarchy-dotfiles/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml
cp ~/.config/omarchy-dotfiles/foot/foot.ini ~/.config/foot/foot.ini
cp ~/.config/omarchy-dotfiles/ghostty/config ~/.config/ghostty/config
cp ~/.config/omarchy-dotfiles/kitty/kitty.conf ~/.config/kitty/kitty.conf
cp ~/.config/omarchy-dotfiles/starship.toml ~/.config/starship.toml
cp ~/.config/omarchy-dotfiles/git/config ~/.config/git/config
cp ~/.config/omarchy-dotfiles/bash/bashrc ~/.bashrc
cp ~/.config/omarchy-dotfiles/bash/bash_profile ~/.bash_profile
cp ~/.config/omarchy-dotfiles/bash/profile ~/.profile
```

4. Re-clone your shell plugins (the packaged code isn't stored here — see `plugins.list`):

```bash
while read -r id; do omarchy plugin clone "$id"; done < plugins.list
```

## Things to sync when jumping between computers

Beyond keyboard shortcuts and input, here's what's worth keeping in this repo (most are already included above):

- **Omarchy shell layout** (`shell.json`) — bar widget order, idle lock/screensaver timeouts
- **Cloned shell plugins** (`plugins.list`) — re-run `omarchy plugin clone <id>` on each machine
- **Custom themes** — `colors.toml`/`shell.toml` overrides (set wallpaper per-machine)
- **Theme-change hooks** (`hooks/theme-set.d/`) — auto-applies GTK/Qt/terminal/app themes when you switch themes
- **Launcher menu** (`omarchy-menu.jsonc`) — custom Quickshell menu entries
- **Terminal config** — alacritty, foot, ghostty, kitty
- **Starship prompt** — `starship.toml`
- **Git config** — aliases (`co`, `br`, `ci`, `st`), rebase/merge preferences, credential helper
- **Bash config** — `.bashrc`, `.bash_profile`, `.profile`
- **Monitor layout** (`monitors.lua`) — update `desc:` matches and positions to match new hardware
- **SSH keys** (`~/.ssh/`) — not in this repo; copy separately or use a password manager / 1Password
- **Browser profile** — Firefox/Zen bookmarks, passwords, extensions (sync via Firefox Account or equivalent)
- **Password manager / secrets** — Bitwarden, 1Password, or your `pass` store
- **Flatpak / AUR packages** — reinstall via `omarchy install` or `omarchy pkg aur add`

### What I deliberately did NOT include

- **Background images** (PNGs in `themes/*/backgrounds/`) — binaries, machine-specific wallpaper preference
- **Cloned plugin source** (`~/.config/omarchy/plugins/`, ~23 MB) — re-install with `omarchy plugin clone` from `plugins.list`
- **`~/.ssh/`, browser profiles, password stores** — secrets; don't commit these to a public repo

## Updating this repo

Make changes in `~/.config/`, then copy them back into this repo, commit, and push:

```bash
cp ~/.config/hypr/bindings.lua ~/.config/omarchy-dotfiles/hypr/bindings.lua
cp ~/.config/hypr/input.lua ~/.config/omarchy-dotfiles/hypr/input.lua
# ... etc ...
cd ~/.config/omarchy-dotfiles
git add -A
git commit -m "Update bindings and input preferences"
git push
```

---

Created from a live Omarchy system. Repo: https://github.com/Rowdydangerous/omarchy-dotfiles
