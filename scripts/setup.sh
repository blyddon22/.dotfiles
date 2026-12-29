#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STOW_TARGET="$(cd "${STOW_TARGET:-$HOME}" && pwd)"
STOW_PACKAGES=(zsh tmux tig nvim)
STOW_IGNORE_ARGS=(
  --ignore='work-aliases\.sh'
  --ignore='hosts\.yml'
  --ignore='github-copilot'
  --ignore='AppSupport'
)
DRY_RUN=0
BACKUP_CONFLICTS=0

usage() {
  cat <<'EOF'
Usage: scripts/setup.sh [--backup-conflicts] [--dry-run] [--help]

Set up these dotfiles on a macOS machine.

Options:
  --backup-conflicts  Move stow-reported conflict targets to ~/dotfiles-backup before stowing.
  --dry-run           Print the setup steps without changing anything.
  --help              Show this help message.
EOF
}

for arg in "$@"; do
  case "$arg" in
    --dry-run)
      DRY_RUN=1
      ;;
    --backup-conflicts)
      BACKUP_CONFLICTS=1
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n\n' "$arg" >&2
      usage >&2
      exit 2
      ;;
  esac
done

log() {
  printf '==> %s\n' "$1"
}

run() {
  if (( DRY_RUN )); then
    printf '[dry-run] %q' "$1"
    shift
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

require_homebrew() {
  if command -v brew >/dev/null 2>&1; then
    return
  fi

  cat >&2 <<'EOF'
Homebrew is required before running this setup script.

Install it with:
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
EOF
  exit 1
}

install_brew_bundle() {
  log "Installing Homebrew bundle, including zsh-syntax-highlighting"
  cd "$DOTFILES_DIR"
  run brew bundle --file Brewfile
}

prepare_nvm() {
  log "Preparing nvm directory"
  run mkdir -p "$HOME/.nvm"
}

install_oh_my_zsh() {
  local installer_url="https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh"

  if (( DRY_RUN )); then
    printf '[dry-run] install oh-my-zsh if missing: KEEP_ZSHRC=yes RUNZSH=no CHSH=no sh -c "$(curl -fsSL %s)"\n' "$installer_url"
    return
  fi

  if [[ -d "$HOME/.oh-my-zsh" ]]; then
    log "oh-my-zsh already installed"
    return
  fi

  log "Installing oh-my-zsh"
  KEEP_ZSHRC=yes RUNZSH=no CHSH=no sh -c "$(curl -fsSL "$installer_url")"
}

backup_conflict_targets() {
  if (( ! BACKUP_CONFLICTS )); then
    return
  fi

  local backup_dir="$STOW_TARGET/dotfiles-backup/$(date +%Y%m%d-%H%M%S)-$$"
  local stow_output
  local stow_status
  local conflict_paths
  local seen_paths="|"
  local relative_path
  local target
  local destination

  log "Checking stow conflicts"

  set +e
  stow_output="$(cd "$DOTFILES_DIR" && stow --no-folding "${STOW_IGNORE_ARGS[@]}" -n -v -R --target "$STOW_TARGET" "${STOW_PACKAGES[@]}" 2>&1)"
  stow_status=$?
  set -e

  if (( stow_status == 0 )); then
    log "No stow conflicts found"
    return
  fi

  conflict_paths="$(
    printf '%s\n' "$stow_output" \
      | awk -F 'existing target ' '/existing target / { split($2, parts, " since "); print parts[1] }'
  )"

  if [[ -z "$conflict_paths" ]]; then
    printf '%s\n' "$stow_output" >&2
    exit "$stow_status"
  fi

  while IFS= read -r relative_path; do
    if [[ -z "$relative_path" ]]; then
      continue
    fi

    case "$seen_paths" in
      *"|$relative_path|"*) continue ;;
    esac
    seen_paths="$seen_paths$relative_path|"

    target="$STOW_TARGET/$relative_path"
    if [[ ! -e "$target" || -L "$target" ]]; then
      continue
    fi

    destination="$backup_dir/$relative_path"

    if (( DRY_RUN )); then
      printf '[dry-run] backup %s -> %s\n' "$target" "$destination"
    else
      mkdir -p "$(dirname "$destination")"
      mv "$target" "$destination"
    fi
  done <<< "$conflict_paths"
}

stow_dotfiles() {
  log "Stowing dotfiles"
  cd "$DOTFILES_DIR"
  run stow --no-folding "${STOW_IGNORE_ARGS[@]}" -R --target "$STOW_TARGET" "${STOW_PACKAGES[@]}"
}

main() {
  if (( DRY_RUN )); then
    log "Dry run only; no changes will be made"
  fi

  require_homebrew
  install_brew_bundle
  prepare_nvm
  backup_conflict_targets
  stow_dotfiles
  install_oh_my_zsh

  log "Setup complete"
}

main "$@"
