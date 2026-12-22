#!/usr/bin/env bash
# Shared Lean environment helpers: SOURCE this, do not execute.
#
# The helpers live in the platform, cat-harness-tools/scripts/lib/lean-env.sh
# (has, lean_toolchain_slug, lean_leanpath, lean_mathlib_url_fix,
# mathlib_local_path, mathlib_enable_local_redirect and the rest; see its
# header). This file only says where qou keeps things and loads that copy.
# qou's own fork merged into it in cat-harness-tools PR 2712, and the fork
# is in the Recycle Bin (fsh-guts/retired-scripts/t11-forks/); bean qou-aq9i.
#
# The platform must be mounted first: the session-start hook mounts it before
# the Lean build starts, and a CI job runs `.github/mount-from-lock.sh` before
# any Lean script. Safe under `set -u`; idempotent.

# ── REPO_ROOT (prefer git; fall back to this file's location) ─────────
if command -v git >/dev/null 2>&1 \
  && git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel >/dev/null 2>&1; then
  REPO_ROOT="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
else
  REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
fi
export REPO_ROOT

# ── LEAN_DIR: the QOU Lake package root ───────────────────────────────
LEAN_DIR="$REPO_ROOT/folio/quantum-observable-universe/lean"
export LEAN_DIR

# ── The platform copy: the root mount, else the folio-assistant/ path ──
# An older platform behind folio-assistant/ has a lean-env.sh that ignores
# REPO_ROOT and LEAN_DIR, so a copy without lean_toolchain_slug is refused.
_qou_lean_env=""
for _qou_lean_env_c in "$REPO_ROOT/cat-harness-tools/scripts/lib/lean-env.sh" \
                       "$REPO_ROOT/folio-assistant/cat-harness-tools/scripts/lib/lean-env.sh"; do
  if [ -f "$_qou_lean_env_c" ] && grep -q '^lean_toolchain_slug()' "$_qou_lean_env_c"; then
    _qou_lean_env=$_qou_lean_env_c
    break
  fi
done
unset _qou_lean_env_c
if [ -z "$_qou_lean_env" ]; then
  echo "lean-env: the platform is not mounted, so cat-harness-tools/scripts/lib/lean-env.sh is missing. Run scripts/mount-fsh-guts.sh (a session) or .github/mount-from-lock.sh (CI) first." >&2
  unset _qou_lean_env
  # Stop the calling script here rather than let it fail later on a missing
  # helper; an interactive shell that sourced this is only told.
  case $- in *i*) return 1 ;; *) exit 1 ;; esac
fi
# shellcheck source=/dev/null
source "$_qou_lean_env"
unset _qou_lean_env
