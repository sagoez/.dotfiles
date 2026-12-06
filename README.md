# Dotfiles

My macOS setup: a tiling window manager, a status bar, window borders, and a light/dark theme switch that updates everything at once.

| Tool | What it does |
| --- | --- |
| [aerospace](https://github.com/nikitabobko/AeroSpace) | Tiling window manager and workspaces. Starts sketchybar and borders. |
| [sketchybar](https://github.com/FelixKratz/SketchyBar) | The status bar at the bottom of the screen. |
| [borders](https://github.com/FelixKratz/JankyBorders) | Coloured border around the focused window. Launched from `aerospace.toml`. |

Also in here: kitty, ghostty, cmux, neovim (LazyVim), zed, k9s, ideavim, a JetBrains Bone theme, and zsh.

## Linux

On Linux I run [Omarchy](https://omarchy.org), which owns the desktop, theme and most of `~/.config`. Only the shared bits come from here: the neovim config (merged into Omarchy's LazyVim setup, which keeps its own theme plugins) and zsh. The macOS-only parts (aerospace, sketchybar, borders, `theme`, `font`, Brewfile) are not used there, and macOS-only lines in the zsh files are behind `uname` checks. In neovim, `colorscheme.lua` only applies on macOS so Omarchy keeps picking the theme, and `neovide-omarchy.lua` gives Neovide the Omarchy theme background, since Omarchy themes clear it for the terminal.

## Install

1. Clone the repo:

   ```sh
   git clone https://github.com/sagoez/.dotfiles ~/.dotfiles
   ```

2. Install the packages (adds the `felixkratz/formulae` and `nikitabobko/tap` taps):

   ```sh
   cd ~/.dotfiles/brew && brew bundle
   ```

3. Link the configs. Each top-level folder is a [stow](https://www.gnu.org/software/stow/) package laid out like `$HOME`, so stow works:

   ```sh
   cd ~/.dotfiles
   stow aerospace sketchybar theme kitty nvim zsh
   ```

   Add any other folder you want (ghostty, cmux, zed, k9s, ideavim). If you prefer manual links, these are the ones in use:

   ```sh
   ln -s ../.dotfiles/aerospace/.config/aerospace ~/.config/aerospace
   ln -s ../.dotfiles/sketchybar/.config/sketchybar ~/.config/sketchybar
   ln -s ../.dotfiles/theme/.config/theme ~/.config/theme
   ln -s ../.dotfiles/nvim/.config/nvim ~/.config/nvim
   ln -s .dotfiles/zsh/.zshenv ~/.zshenv
   ln -s .dotfiles/zsh/.zprofile ~/.zprofile
   ln -s .dotfiles/zsh/.zshalias ~/.zshalias
   mkdir -p ~/.local/bin
   ln -s ../../.dotfiles/theme/.local/bin/theme ~/.local/bin/theme
   ln -s ../../.dotfiles/theme/.local/bin/font ~/.local/bin/font
   ```

   Make sure `~/.local/bin` is on your `PATH`. The `theme` and `font` scripts rewrite files inside `~/.dotfiles/kitty/.config/kitty`, so keep the repo at `~/.dotfiles`.

4. Start aerospace. It launches sketchybar and borders.

## Theme and font

Two themes: `darkone` and `daylight`.

```sh
theme darkone     # or: theme daylight
theme toggle      # flip between them (aerospace: alt-shift-t)
theme status      # print the current one
```

`theme` saves the choice in `~/.config/theme/current`, points kitty's `current-theme.conf` at the matching file and reloads running kitty windows, reloads sketchybar, switches macOS between dark and light mode, and sets the wallpaper if `~/.config/theme/wallpaper-<name>.png` exists. Neovim reads the same file and changes colorscheme when it regains focus.

```sh
font list                          # installed Nerd Fonts
font current                       # print the current one
font set "DejaVuSansM Nerd Font"   # change it
```

`font` saves the family in `~/.config/theme/font`, writes `kitty/.config/kitty/font.conf`, updates running kitty windows, and reloads sketchybar. Neovide reads the same file. The font has to be installed, and `font` needs `fc-list` (fontconfig) on your `PATH`.
