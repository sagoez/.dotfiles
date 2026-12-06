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
   stow aerospace sketchybar kitty nvim zsh
   stow --no-folding theme
   ```

   `--no-folding` makes stow link the two scripts one by one. Without it, if `~/.local/bin` does not exist yet, stow links the whole folder into the repo and anything else installed there ends up in `~/.dotfiles`.

   Add any other folder you want (ghostty, cmux, zed, k9s, ideavim). If you prefer manual links, these are the ones in use:

   ```sh
   ln -s ../.dotfiles/aerospace/.config/aerospace ~/.config/aerospace
   ln -s ../.dotfiles/sketchybar/.config/sketchybar ~/.config/sketchybar
   ln -s ../.dotfiles/theme/.config/theme ~/.config/theme
   ln -s ../.dotfiles/kitty/.config/kitty ~/.config/kitty
   ln -s ../.dotfiles/nvim/.config/nvim ~/.config/nvim
   ln -s .dotfiles/zsh/.zshenv ~/.zshenv
   ln -s .dotfiles/zsh/.zprofile ~/.zprofile
   ln -s .dotfiles/zsh/.zshalias ~/.zshalias
   mkdir -p ~/.local/bin
   ln -s ../../.dotfiles/theme/.local/bin/theme ~/.local/bin/theme
   ln -s ../../.dotfiles/theme/.local/bin/font ~/.local/bin/font
   ```

   Make sure `~/.local/bin` is on your `PATH`.

4. Pick a theme and font once, so kitty, sketchybar and neovim have something to read (see below):

   ```sh
   theme darkone
   font set "DejaVuSansM Nerd Font"
   ```

5. Start aerospace. It launches sketchybar and borders.

## Theme and font

Two themes: `darkone` and `daylight`.

```sh
theme darkone     # or: theme daylight
theme toggle      # flip between them (aerospace: alt-shift-t)
theme status      # print the current one
```

`theme` saves the choice in `~/.local/state/theme/current`, points `~/.local/state/theme/kitty-theme.conf` at the matching kitty theme and reloads running kitty windows, reloads sketchybar, switches macOS between dark and light mode, and sets the wallpaper if `~/.config/theme/wallpaper-<name>.png` exists. Neovim reads the same file and changes colorscheme when it regains focus. Until a theme is picked, everything falls back to `darkone`.

The state lives in `~/.local/state/theme`, outside the repo, so switching theme or font never leaves uncommitted changes in `~/.dotfiles`.

```sh
font list                          # installed Nerd Fonts
font current                       # print the current one
font set "DejaVuSansM Nerd Font"   # change it
```

`font` saves the family in `~/.local/state/theme/font`, writes `~/.local/state/theme/kitty-font.conf`, updates running kitty windows, and reloads sketchybar. Neovide reads the same file. The font has to be installed, and `font` needs `fc-list` (fontconfig, in the Brewfile) on your `PATH`. Until a font is picked, kitty uses DejaVuSansM Nerd Font Mono.
