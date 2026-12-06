# How to use the dotfiles

## Setup
1. Create `.config` folder
2. Install stow from homebrew
3. From dotfiles folder, un-stow config for app, e.g. `stow aerospace`
4. Confirm configuration is created inside `.config` folder

## zsh
The `zsh` folder holds `.zshrc`, `.zshenv` and `.zprofile`. Stow links them into your home folder.

1. Install [Oh My Zsh](https://ohmyz.sh) (`.zshrc` loads it from `~/.oh-my-zsh`)
2. Move any existing `~/.zshrc`, `~/.zshenv` and `~/.zprofile` out of the way; stow won't replace real files
3. From dotfiles folder, run `stow zsh`
4. Confirm `~/.zshrc` is a symlink: `ls -la ~/.zshrc`
5. Open a new terminal tab

What it sets up:
- `EDITOR` is `nvim` (in `.zshenv`, so every shell and program gets it)
- `vi` and `vim` open Neovim
- Miniconda from `/opt/miniconda3`, if installed

### Machine-specific settings
Put anything that shouldn't be in this public repo (work settings, keys, tokens) in `~/.zshrc.local`. `.zshrc` loads it at the end if it exists. It is not part of the repo.

## Rex
The `rex` folder holds `~/.config/rex/init.lua`, Rex's config for key bindings, key modes and custom actions. Font, theme and font size are set in the Rex app instead.

1. From dotfiles folder, run `stow rex`
2. Check the file loads: `rex config check`
3. After editing, apply it: `rex config reload`

The file starts with commented examples (zoom, split below, pane focus, a resize mode). Remove the leading `--` to turn one on. Docs: https://www.superlogical.com/rex/docs

### Theme
Rex uses the TokyoNight Night theme, the same colors as Neovim's `tokyonight-night`. The theme is an app setting, not part of `init.lua`, so set it once per Mac. Either run **Import Theme File** from the Rex command palette, or turn on Remote Control (Rex Settings > General) and run:

```sh
rex -C <client> do client.theme.import path="/Applications/Ghostty.app/Contents/Resources/ghostty/themes/TokyoNight Night"
```

`rex client ls` shows the client name. The theme file comes with Ghostty.

## Learn to stow
1. Create folder for the app that needs a config
2. Inside folder, create the same folder structure the app needs
  - If app's configs are in .config
    - create folder path <app>/.config
    - and move configs to this folder
3. Then from root of dotfiles folder execute stow <app>
4. Verify that configs have been symlinked back to original locations
5. Test app
6. Commit and push
7. Done

