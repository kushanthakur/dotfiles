# Dotfiles

Minimal macOS terminal + editor setup.

## Install

1. Install Homebrew.
2. (Optional) install packages via Brewfile:

- `brew bundle --file Brewfile`

3. Symlink configs with GNU stow:

- `cd ~/.config/dotfiles`
- `stow starship tmux zsh nvim iterm2 ghostty`

## One-time steps

- tmux plugins: inside tmux run `prefix` + `I`.
- Neovim plugins: inside Neovim run `:Lazy sync` then restart.

## Notes

- Starship config is pinned via `STARSHIP_CONFIG` in your shell.
- iTerm2 uses Dynamic Profiles under `.config/iterm2/AppSupport/DynamicProfiles/`.
