#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Fresh macOS Bootstrap Script
# Usage:
#   ./bootstrap.sh
#   DOTFILES_REPO="https://github.com/maddyy1312/dotfiles.git" ./bootstrap.sh
# ==============================================================================

DOTFILES_REPO="${DOTFILES_REPO:-https://github.com/maddyy1312/dotfiles.git}"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
BREWFILE_PATH="${BREWFILE_PATH:-$DOTFILES_DIR/Brewfile}"
PLIST_LABEL="com.maddyy1312.weekly-maintenance"
PLIST_DEST="$HOME/Library/LaunchAgents/${PLIST_LABEL}.plist"

log() {
  printf "\n==> %s\n" "$1"
}

warn() {
  printf "WARNING: %s\n" "$1" >&2
}

link_file() {
  local src="$1"
  local dest="$2"

  if [[ ! -e "$src" ]]; then
    warn "Source file missing, skipping symlink: $src"
    return
  fi

  mkdir -p "$(dirname "$dest")"

  if [[ -L "$dest" ]]; then
    local current_target
    current_target="$(readlink "$dest")"
    if [[ "$current_target" == "$src" ]]; then
      echo "Already linked: $dest -> $src"
      return
    fi
    rm "$dest"
  elif [[ -e "$dest" ]]; then
    local backup="${dest}.backup.$(date +%Y%m%d%H%M%S)"
    warn "Backing up existing $dest to $backup"
    mv "$dest" "$backup"
  fi

  ln -s "$src" "$dest"
  echo "Linked: $dest -> $src"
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

# Ensure scripts inside dotfiles are executable
chmod +x "$DOTFILES_DIR/bootstrap.sh"
if [[ -f "$DOTFILES_DIR/weekly-update.sh" ]]; then
  chmod +x "$DOTFILES_DIR/weekly-update.sh"
fi

# 5. Run brew bundle
if [[ -f "$BREWFILE_PATH" ]]; then
  log "Running brew bundle with $BREWFILE_PATH..."
  brew bundle --file="$BREWFILE_PATH"
else
  warn "Brewfile not found at $BREWFILE_PATH. Skipping brew bundle."
fi

# 6. Symlink dotfiles into $HOME
log "Symlinking dotfiles..."
link_file "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/.zprofile" "$HOME/.zprofile"
link_file "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/.gitignore_global" "$HOME/.gitignore_global"
link_file "$DOTFILES_DIR/Brewfile" "$HOME/.Brewfile"

# 7. Install Eclipse Temurin Java versions (8, 17, 21, 25) and default to latest (25)
if command -v mise >/dev/null 2>&1; then
  log "Installing Eclipse Temurin Java versions via mise..."
  mise install java@temurin-8 java@temurin-17 java@temurin-21 java@temurin-25 || warn "Check mise Java version availability for any unsupported release."

  log "Setting latest Java (temurin-25) as global default..."
  mise use -g java@temurin-25 || warn "Could not set global default java@temurin-25."
fi

# 8. Install & persistently enable weekly maintenance LaunchAgent
if [[ -f "$DOTFILES_DIR/weekly-update.sh" ]]; then
  log "Configuring persistent weekly maintenance LaunchAgent..."
  mkdir -p "$HOME/Library/LaunchAgents" "$HOME/.local/log"

  cat > "$PLIST_DEST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${PLIST_LABEL}</string>

    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>${DOTFILES_DIR}/weekly-update.sh</string>
    </array>

    <!-- Runs every Sunday at 10:00 AM local time (runs on next wake if asleep) -->
    <key>StartCalendarInterval</key>
    <dict>
        <key>Weekday</key>
        <integer>0</integer>
        <key>Hour</key>
        <integer>10</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>

    <key>StandardOutPath</key>
    <string>${HOME}/.local/log/weekly-maintenance.launchd.out.log</string>
    <key>StandardErrorPath</key>
    <string>${HOME}/.local/log/weekly-maintenance.launchd.err.log</string>
</dict>
</plist>
EOF

  USER_DOMAIN="gui/$(id -u)"
  if launchctl print "${USER_DOMAIN}" >/dev/null 2>&1; then
    launchctl bootout "${USER_DOMAIN}/${PLIST_LABEL}" >/dev/null 2>&1 || true
    launchctl enable "${USER_DOMAIN}/${PLIST_LABEL}"
    launchctl bootstrap "${USER_DOMAIN}" "${PLIST_DEST}"
    echo "Enabled and loaded ${PLIST_LABEL} (runs every Sunday at 10:00 AM)."
  else
    warn "No active macOS GUI session detected (e.g., SSH); plist written to ${PLIST_DEST} and will load automatically at next GUI login."
  fi
else
  warn "weekly-update.sh not found at $DOTFILES_DIR/weekly-update.sh. Skipping LaunchAgent setup."
fi

# 9. Post-install verification check
log "Running post-install verification..."
if [[ -f "$BREWFILE_PATH" ]] && command -v brew >/dev/null 2>&1; then
  if brew bundle check --file="$BREWFILE_PATH"; then
    echo "Homebrew check: all Brewfile packages are installed."
  else
    warn "Some Brewfile packages are missing or require Mac App Store sign-in."
  fi
fi

if command -v mise >/dev/null 2>&1; then
  echo "Installed mise runtimes:"
  mise ls || true
  if command -v java >/dev/null 2>&1; then
    echo "Active Java version:"
    java -version 2>&1 || true
  fi
fi

if [[ -f "$PLIST_DEST" ]]; then
  USER_DOMAIN="gui/$(id -u)"
  if launchctl print "${USER_DOMAIN}/${PLIST_LABEL}" >/dev/null 2>&1; then
    echo "LaunchAgent check: ${PLIST_LABEL} is loaded and active."
  else
    echo "LaunchAgent check: plist present at ${PLIST_DEST} (will activate on GUI login)."
  fi
fi

log "Bootstrap complete."
