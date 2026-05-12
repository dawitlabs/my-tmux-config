# tmux config

Personal tmux setup — maxed out for pro dev use.

## Files

| File | Destination |
|---|---|
| `tmux.conf` | `~/.tmux.conf` |
| `tmux-dev.conf` | `~/.config/tmux-dev/tmux.conf` |
| `nvim/tmux-navigator.lua` | `~/.config/nvim/lua/custom/plugins/tmux-navigator.lua` |
| `nvim/slime.lua` | `~/.config/nvim/lua/custom/plugins/slime.lua` |
| `tmuxinator/example.yml` | `~/.config/tmuxinator/example.yml` |

## Install

```bash
# Clone
git clone <repo-url> ~/projects/tmux-config
cd ~/projects/tmux-config

# Symlink (recommended — edits in repo reflect immediately)
ln -sf ~/projects/tmux-config/tmux.conf ~/.tmux.conf
ln -sf ~/projects/tmux-config/tmux-dev.conf ~/.config/tmux-dev/tmux.conf
ln -sf ~/projects/tmux-config/nvim/tmux-navigator.lua ~/.config/nvim/lua/custom/plugins/tmux-navigator.lua
ln -sf ~/projects/tmux-config/nvim/slime.lua ~/.config/nvim/lua/custom/plugins/slime.lua

# Install tpm plugins (inside tmux)
# prefix + I
```

## Plugins

- catppuccin/tmux — theme
- christoomey/vim-tmux-navigator — seamless C-h/j/k/l with nvim
- tmux-plugins/tmux-yank — vi copy mode yank to clipboard
- tmux-plugins/tmux-resurrect — save/restore sessions
- tmux-plugins/tmux-continuum — auto-save every 15 min
- omerxx/tmux-sessionx — fzf session/project switcher
- tmux-plugins/tmux-open — open URLs/files from copy mode
- tmux-plugins/tmux-prefix-highlight — visual prefix indicator
- alexwforsythe/tmux-which-key — keybind cheat sheet
- fcsonson/tmux-thumbs — letter hints for visible content
- rickstaa/tmux-notify — desktop notification on pane completion
- joshmedeski/tmux-nerd-font-window-name — nerd font icons in tabs

## Key bindings

| Key | Action |
|---|---|
| `Alt+r` | Reload config |
| `Alt+k` | Keybind cheat sheet (fzf) |
| `Alt+g` | lazygit popup |
| `Alt+z` | Zoom pane |
| `prefix \|` / `prefix -` | Split horizontal / vertical (keeps cwd) |
| `prefix g` | lazygit popup |
| `prefix t` | Scratch terminal popup |
| `prefix m` | btop system monitor popup |
| `prefix b` | Clipboard history (fzf) |
| `prefix o` | Session switcher (fzf + zoxide) |
| `prefix Space` | tmux-thumbs hints |
| `prefix H/J/K/L` | Resize pane |
| `prefix <` / `>` | Swap window left/right |
| `prefix S` | Sync all panes |
| `C-h/j/k/l` | Navigate panes + nvim splits |

## tmux-new (devbox session)

`tmux-new` launches a second tmux server (`-L devbox`) using `tmux-dev.conf`.
Both configs are kept in sync.
