#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Weekly macOS Maintenance Script
# Upgrades Homebrew formulae/casks, mise runtimes (Java 8, 17, 21, 25, etc.),
# uv Python tools, and cleans up old caches/downloads safely.
# ==============================================================================

if [[ -x "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x "/usr/local/bin/brew" ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi
export PATH="$HOME/.local/bin:$PATH"

LOG_DIR="${LOG_DIR:-$HOME/.local/log}"
LOG_FILE="$LOG_DIR/weekly-maintenance.log"
mkdir -p "$LOG_DIR"

log() {
  printf "\n[%s] ==> %s\n" "$(date '+%Y-%m-%d %H:%M:%S')" "$1" | tee -a "$LOG_FILE"
}

warn() {
  printf "[%s] WARNING: %s\n" "$(date '+%Y-%m-%d %H:%M:%S')" "$1" | tee -a "$LOG_FILE" >&2
}

log "Starting weekly macOS maintenance..."

# 1. Homebrew update, upgrade & cleanup
if command -v brew >/dev/null 2>&1; then
  log "Updating Homebrew metadata..."
  brew update 2>&1 | tee -a "$LOG_FILE"

  log "Upgrading Homebrew formulae and casks..."
  brew upgrade --greedy-auto-updates 2>&1 | tee -a "$LOG_FILE" || warn "Some Homebrew upgrades encountered issues."

  log "Cleaning up old Homebrew downloads and unreferenced dependencies..."
  brew autoremove 2>&1 | tee -a "$LOG_FILE"
  brew cleanup --prune=14 2>&1 | tee -a "$LOG_FILE"
else
  warn "Homebrew not found, skipping."
fi

# 2. mise runtimes (Eclipse Temurin Java 8, 17, 21, 25 + other configured runtimes)
if command -v mise >/dev/null 2>&1; then
  log "Upgrading mise runtimes within configured major/version ranges..."
  mise upgrade 2>&1 | tee -a "$LOG_FILE" || warn "Some mise runtime upgrades failed."

  log "Pruning unused mise runtime versions..."
  mise prune --yes 2>&1 | tee -a "$LOG_FILE" || true
else
  warn "mise not found, skipping."
fi

# 3. uv (Python versions & global CLI tools)
if command -v uv >/dev/null 2>&1; then
  log "Upgrading uv-managed Python builds and global tools..."
  uv python upgrade 2>&1 | tee -a "$LOG_FILE" || true
  uv tool upgrade --all 2>&1 | tee -a "$LOG_FILE" || true

  log "Pruning unused uv cache entries..."
  uv cache prune 2>&1 | tee -a "$LOG_FILE" || true
else
  warn "uv not found, skipping."
fi

# 4. GitHub CLI extensions (if any are installed)
if command -v gh >/dev/null 2>&1; then
  log "Upgrading GitHub CLI extensions..."
  gh extension upgrade --all 2>&1 | tee -a "$LOG_FILE" || true
fi

log "Weekly maintenance complete."
