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

4. Run the setup script:

   ```sh
   cd ~/.dotfiles
   ./scripts/setup.sh
   ```

   To preview the setup without changing anything:

   ```sh
   ./scripts/setup.sh --dry-run
   ```

   If stow reports conflicts on a fresh machine, back up the reported conflict targets and rerun setup:

   ```sh
   ./scripts/setup.sh --backup-conflicts
   ```

5. Start Neovim. Plugins are managed by `lazy.nvim` and install automatically on first launch.

## Local-Only Files

These files are intentionally ignored because they contain machine-specific state or private work configuration:

- `zsh/work-aliases.sh`
- `nvim/.config/gh/hosts.yml`
- `nvim/.config/github-copilot/`
- `nvim/.config/iterm2/AppSupport`

## Notes

- Neovim LSP servers are installed through Mason where configured.
- `scripts/setup.sh` installs the Brewfile, stows `zsh`, `tmux`, `tig`, and `nvim`, then installs oh-my-zsh if missing.
- `scripts/setup.sh --backup-conflicts` dry-runs stow, moves the reported conflict targets to `~/dotfiles-backup`, then stows again.
- Work-specific profile loading in `zsh/.zshrc` is optional and guarded, so fresh machines can start without those files.
