#!/usr/bin/env bash
# Nightly backup of an AI Brain vault into a cloud folder (Google Drive, Dropbox,
# iCloud Drive, OneDrive), for macOS and Linux.
#
# Set the two paths below first. Then:
#   bash backup-vault.sh              back up now
#   bash backup-vault.sh --install    run it every night at 22:15 (adds a crontab line)
#   For a second vault, use a second copy of this script with its own two paths:
#   each copy gets its own crontab line.
#   bash backup-vault.sh --test       restore the newest backup into a temporary folder,
#                                     count its notes, then remove it
#
# What it writes, inside BACKUP_FOLDER:
#   daily/vault-YYYY-MM-DD.bundle (or .tar.gz)   the last 14 nights
#   monthly/vault-YYYY-MM.bundle (or .tar.gz)    the first backup of each month, 12 months
#   backup-log.txt                               one line per run
# With Git:    a Git bundle, one file holding the whole history. Restore with:
#                git clone vault-<date>.bundle my-vault
#              Only committed work is in a bundle; the log says if anything is uncommitted.
# Without Git: a .tar.gz of the vault folder.
# Note: cron doesn't run while the computer is asleep or off; the next night's run
# catches up. On macOS, give cron Full Disk Access if the cloud folder needs it.

set -euo pipefail

# ---- Set these two paths ----------------------------------------------------
VAULT_PATH="$HOME/ai-brain-vault"
BACKUP_FOLDER="$HOME/Library/CloudStorage/GoogleDrive-you@example.com/My Drive/ai-brain-backups"
# -----------------------------------------------------------------------------

KEEP_DAILY=14
KEEP_MONTHLY=12
DAILY="$BACKUP_FOLDER/daily"
MONTHLY="$BACKUP_FOLDER/monthly"
LOG="$BACKUP_FOLDER/backup-log.txt"

if command -v git >/dev/null 2>&1 && [ -d "$VAULT_PATH/.git" ]; then USE_GIT=1; EXT=bundle; else USE_GIT=0; EXT=tar.gz; fi

log() { line="$(date '+%Y-%m-%d %H:%M')  $1"; echo "$line" >> "$LOG"; echo "$line"; }

if [ "${1:-}" = "--install" ]; then
  script="$(cd "$(dirname "$0")" && pwd)/$(basename "$0")"
  entry="15 22 * * * /usr/bin/env bash \"$script\" >/dev/null 2>&1"
  ( crontab -l 2>/dev/null | grep -vF "$script" ; echo "$entry" ) | crontab -
  echo "Scheduled: every night at 22:15 (crontab)."
  exit 0
fi

mkdir -p "$DAILY" "$MONTHLY"

prune() { # keep the newest $2 files matching $1
  ls -1 "$1"/vault-*."$EXT" 2>/dev/null | sort -r | tail -n +"$(( $2 + 1 ))" | while IFS= read -r f; do rm -f -- "$f"; done
}

if [ "${1:-}" = "--test" ]; then
  latest="$(ls -1 "$DAILY"/vault-*."$EXT" 2>/dev/null | sort -r | head -n 1 || true)"
  [ -n "$latest" ] || { log "TEST - no backup to test"; exit 1; }
  check="$(mktemp -d)"
  if [ "$USE_GIT" = 1 ]; then git clone --quiet "$latest" "$check/vault"; else mkdir -p "$check/vault"; tar -xzf "$latest" -C "$check/vault"; fi
  notes="$(find "$check/vault" -name '*.md' -not -path '*/.git/*' | wc -l | tr -d ' ')"
  rm -rf "$check"
  if [ "$notes" -gt 0 ]; then log "TEST $(basename "$latest"): OK, $notes notes"; else log "TEST $(basename "$latest"): FAILED"; exit 1; fi
  exit 0
fi

[ -d "$VAULT_PATH" ] || { log "FAILED - no vault at $VAULT_PATH"; exit 1; }

today="$(date +%Y-%m-%d)"; month="$(date +%Y-%m)"
file="$DAILY/vault-$today.$EXT"
note=""
if [ "$USE_GIT" = 1 ]; then
  git -C "$VAULT_PATH" bundle create --quiet "$file" --all
  dirty="$(git -C "$VAULT_PATH" status --porcelain | wc -l | tr -d ' ')"
  [ "$dirty" -gt 0 ] && note=", $dirty changed files NOT committed, so not in this backup"
else
  tar -czf "$file" -C "$VAULT_PATH" .
fi

size="$(du -h "$file" | cut -f1)"
log "OK vault-$today.$EXT ($size$note)"

[ -f "$MONTHLY/vault-$month.$EXT" ] || cp "$file" "$MONTHLY/vault-$month.$EXT"
prune "$DAILY" "$KEEP_DAILY"
prune "$MONTHLY" "$KEEP_MONTHLY"
