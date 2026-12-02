#!/usr/bin/env bash
# =============================================================================
# HealthApp deploy script (Hostinger shared hosting)
#
# Usage (on the server, via SSH):
#   cd ~/domains/wayforweb.info/public_html/healthapp
#   bash deploy.sh
#
# What it does: pulls the latest `staging` branch, installs PHP dependencies,
# runs migrations and rebuilds the Laravel caches.
# It works only inside this folder, so other websites on the hosting are not
# touched.
#
# Optional overrides:
#   BRANCH=staging PHP_BIN=/opt/alt/php82/usr/bin/php bash deploy.sh
#   SKIP_MIGRATE=1 bash deploy.sh
# =============================================================================

# The whole script is wrapped in { ... } so bash reads it fully before running.
# (git pull can rewrite this file mid-deploy; without this, bash would execute
# a mix of the old and new versions.)
{
set -euo pipefail

BRANCH="${BRANCH:-staging}"
PHP_BIN="${PHP_BIN:-php}"
COMPOSER_BIN="${COMPOSER_BIN:-composer}"

# Always run from the folder that contains this script (the Laravel root).
APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$APP_DIR"

# Server-specific files that are tracked in git but must NEVER be replaced by
# the repo version (live DB credentials, server rewrite rules, storage symlink).
# They are backed up before the pull and restored right after it.
KEEP_FILES=(.env .htaccess public/.htaccess public/storage)

LOG_FILE="$APP_DIR/storage/logs/deploy.log"
LOCK_FILE="$APP_DIR/storage/framework/deploy.lock"
mkdir -p "$APP_DIR/storage/logs" "$APP_DIR/storage/framework"

log() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"; }

# ---- Safety checks ----------------------------------------------------------
[ -f artisan ] || { echo "ERROR: artisan not found in $APP_DIR"; exit 1; }
[ -d .git ]    || { echo "ERROR: $APP_DIR is not a git repo (see first-time setup)"; exit 1; }
[ -f .env ]    || { echo "ERROR: .env missing in $APP_DIR"; exit 1; }

# Prevent two deploys running at the same time.
if [ -f "$LOCK_FILE" ]; then
  echo "ERROR: another deploy seems to be running (remove $LOCK_FILE if not)."
  exit 1
fi
touch "$LOCK_FILE"

BACKUP_DIR="$APP_DIR/storage/app/deploy-backup/$(date +%Y%m%d-%H%M%S)"
RESTORE_PENDING=0

backup_keep_files() {
  mkdir -p "$BACKUP_DIR"
  for f in "${KEEP_FILES[@]}"; do
    if [ -e "$f" ] || [ -L "$f" ]; then
      mkdir -p "$BACKUP_DIR/$(dirname "$f")"
      cp -P -p "$f" "$BACKUP_DIR/$f"   # -P keeps symlinks as symlinks
    fi
  done
  RESTORE_PENDING=1
  log "Backed up server files to $BACKUP_DIR"
}

restore_keep_files() {
  for f in "${KEEP_FILES[@]}"; do
    if [ -e "$BACKUP_DIR/$f" ] || [ -L "$BACKUP_DIR/$f" ]; then
      rm -f "$f"                       # removes file or symlink (not its target)
      mkdir -p "$(dirname "$f")"
      cp -P -p "$BACKUP_DIR/$f" "$f"
    fi
  done
  RESTORE_PENDING=0
  log "Restored server files (${KEEP_FILES[*]})"
}

MAINTENANCE_ON=0
cleanup() {
  status=$?
  if [ "$RESTORE_PENDING" = "1" ]; then
    restore_keep_files || true
  fi
  if [ "$MAINTENANCE_ON" = "1" ]; then
    "$PHP_BIN" artisan up >/dev/null 2>&1 || true
  fi
  rm -f "$LOCK_FILE"
  if [ $status -ne 0 ]; then
    log "DEPLOY FAILED (exit $status). Site brought back up. Check output above."
  fi
}
trap cleanup EXIT

log "===== Deploy started (branch: $BRANCH) ====="
log "PHP: $("$PHP_BIN" -r 'echo PHP_VERSION;')"

# ---- 1. Maintenance mode ----------------------------------------------------
"$PHP_BIN" artisan down --retry=15 || true
MAINTENANCE_ON=1

# ---- 2. Pull code -----------------------------------------------------------
backup_keep_files

# Keep a copy of any manual edits made on the server before resetting.
# (KEEP_FILES are excluded here - they are handled by the backup above.)
PATHSPEC=(. )
for f in "${KEEP_FILES[@]}"; do PATHSPEC+=(":(exclude)$f"); done
if ! git diff --quiet -- "${PATHSPEC[@]}" || ! git diff --cached --quiet -- "${PATHSPEC[@]}"; then
  STASH_MSG="deploy-autostash-$(date +%Y%m%d-%H%M%S)"
  log "Local changes found on server -> saved to git stash: $STASH_MSG"
  git stash push -m "$STASH_MSG" -- "${PATHSPEC[@]}"
fi

OLD_COMMIT="$(git rev-parse --short HEAD 2>/dev/null || echo none)"
git fetch origin "$BRANCH"
git checkout -q "$BRANCH" 2>/dev/null || git checkout -q -b "$BRANCH" "origin/$BRANCH"
git reset --hard "origin/$BRANCH"
NEW_COMMIT="$(git rev-parse --short HEAD)"
log "Code: $OLD_COMMIT -> $NEW_COMMIT"

# Put the live .env / .htaccess / storage link back.
restore_keep_files

# ---- 3. PHP dependencies ----------------------------------------------------
# --no-scripts: Hostinger disables proc_open, which Composer needs to run its
# post-install scripts. We run the same Laravel step (package:discover) directly.
"$COMPOSER_BIN" install --no-dev --prefer-dist --optimize-autoloader --no-interaction --no-progress --no-scripts
"$PHP_BIN" artisan package:discover --ansi

# ---- 4. Database migrations -------------------------------------------------
if [ "${SKIP_MIGRATE:-0}" != "1" ]; then
  "$PHP_BIN" artisan migrate --force
else
  log "Skipping migrations (SKIP_MIGRATE=1)"
fi

# ---- 5. Storage link (only if missing) --------------------------------------
if [ ! -e public/storage ]; then
  "$PHP_BIN" artisan storage:link || log "storage:link failed (create it manually if uploads 404)"
fi

# ---- 6. Rebuild caches ------------------------------------------------------
"$PHP_BIN" artisan optimize:clear
"$PHP_BIN" artisan config:cache
"$PHP_BIN" artisan route:cache
"$PHP_BIN" artisan view:cache

# ---- 7. Permissions (this app only) -----------------------------------------
chmod -R ug+rwX storage bootstrap/cache 2>/dev/null || true

# ---- 8. Back online ---------------------------------------------------------
"$PHP_BIN" artisan up
MAINTENANCE_ON=0

log "===== Deploy finished OK ($NEW_COMMIT) ====="
exit 0
}
