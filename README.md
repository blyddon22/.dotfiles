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
2. Install and authenticate the GitHub CLI:

   ```sh
   brew install gh
   gh auth login
   ```

3. Clone this repo:

   ```sh
   gh repo clone blyddon22/.dotfiles ~/.dotfiles
   ```

   If you already have a GitHub SSH key set up on the machine, SSH works too:

   ```sh
   git clone git@github.com:blyddon22/.dotfiles.git ~/.dotfiles
   ```

4. Install packages from the repo:

   ```sh
   cd ~/.dotfiles
   brew bundle
   ```

5. Install oh-my-zsh:

   ```sh
   sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
   ```

6. Install zsh syntax highlighting:

   ```sh
   git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/zsh-syntax-highlighting
   ```

7. Stow the configs you want:

   ```sh
   stow zsh tmux tig nvim
   ```

8. Start Neovim. Plugins are managed by `lazy.nvim` and install automatically on first launch.

## Local-Only Files

These files are intentionally ignored because they contain machine-specific state or private work configuration:

- `zsh/work-aliases.sh`
- `nvim/.config/gh/hosts.yml`
- `nvim/.config/github-copilot/`
- `nvim/.config/iterm2/AppSupport`

## Notes

- Neovim LSP servers are installed through Mason where configured.
- Work-specific profile loading in `zsh/.zshrc` is optional and guarded, so fresh machines can start without those files.
