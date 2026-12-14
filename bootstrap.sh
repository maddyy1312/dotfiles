#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Fresh macOS Bootstrap Script
# Usage:
#   DOTFILES_REPO="https://github.com/<your-user>/dotfiles.git" ./bootstrap.sh
# ==============================================================================

DOTFILES_REPO="${DOTFILES_REPO:-https://github.com/YOUR_USERNAME/dotfiles.git}"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
BREWFILE_PATH="${BREWFILE_PATH:-$DOTFILES_DIR/Brewfile}"

log() {
  printf "\n==> %s\n" "$1"
}

warn() {
  printf "WARNING: %s\n" "$1" >&2
}

# 1. Ensure macOS
if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This script only supports macOS." >&2
  exit 1
fi

# 2. Install Xcode Command Line Tools if missing
if ! xcode-select -p >/dev/null 2>&1; then
  log "Installing Xcode Command Line Tools..."
  xcode-select --install || true
  echo "Complete the Xcode Command Line Tools prompt, then re-run this script."
  exit 0
else
  log "Xcode Command Line Tools already installed."
fi

# 3. Install Homebrew if missing
if ! command -v brew >/dev/null 2>&1; then
  log "Installing Homebrew..."
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  log "Homebrew already installed."
fi

# Load Homebrew into current shell session (Apple Silicon and Intel paths)
if [[ -x "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x "/usr/local/bin/brew" ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# 4. Clone or update dotfiles repository
if [[ "$DOTFILES_REPO" == *"YOUR_USERNAME/dotfiles.git"* ]]; then
  warn "DOTFILES_REPO is still set to the placeholder URL. Pass DOTFILES_REPO=<your-git-url> when running."
  exit 1
fi

if [[ -d "$DOTFILES_DIR/.git" ]]; then
  log "Updating existing dotfiles repo in $DOTFILES_DIR..."
  git -C "$DOTFILES_DIR" pull --ff-only
elif [[ -e "$DOTFILES_DIR" ]]; then
  echo "Error: $DOTFILES_DIR exists but is not a Git repository." >&2
  exit 1
else
  log "Cloning $DOTFILES_REPO into $DOTFILES_DIR..."
  git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
fi

# 5. Run brew bundle
if [[ -f "$BREWFILE_PATH" ]]; then
  log "Running brew bundle with $BREWFILE_PATH..."
  brew bundle --file="$BREWFILE_PATH"
else
  warn "Brewfile not found at $BREWFILE_PATH. Skipping brew bundle."
fi

log "Bootstrap complete."