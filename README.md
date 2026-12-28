# .dotfiles

Personal macOS dotfiles managed with GNU Stow.

## Tools

- Homebrew
- oh-my-zsh
- zsh-syntax-highlighting
- nvm
- asdf
- direnv
- tmux
- tig
- Neovim
- Karabiner-Elements
- GitHub CLI

## Fresh Setup

1. Install Homebrew.
2. Clone this repo:

   ```sh
   git clone git@github.com:blyddon22/.dotfiles.git ~/.dotfiles
   ```

3. Install packages from the repo:

   ```sh
   cd ~/.dotfiles
   brew bundle
   ```

4. Install oh-my-zsh:

   ```sh
   sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
   ```

5. Install zsh syntax highlighting:

   ```sh
   git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/zsh-syntax-highlighting
   ```

6. Stow the configs you want:

   ```sh
   stow zsh tmux tig nvim
   ```

7. Start Neovim. Plugins are managed by `lazy.nvim` and install automatically on first launch.

## Local-Only Files

These files are intentionally ignored because they contain machine-specific state or private work configuration:

- `zsh/work-aliases.sh`
- `nvim/.config/gh/hosts.yml`
- `nvim/.config/github-copilot/`
- `nvim/.config/iterm2/AppSupport`

## Notes

- Neovim LSP servers are installed through Mason where configured.
- Work-specific profile loading in `zsh/.zshrc` is optional and guarded, so fresh machines can start without those files.
