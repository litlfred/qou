#!/usr/bin/env bash
# Install the Lean toolchain pinned in lean-toolchain (qou's settings).
#
# The script is the platform's, folio-assistant-sci/scripts/
# setup-lean-toolchain.sh (fetch the zip from GitHub releases, link it into
# elan, set the per-repo override, link the canonical name the Lean LSP
# resolves, then restore the olean cache). qou's fork merged into it in
# folio-assistant-sci PR 330 and is in the Recycle Bin
# (fsh-guts/retired-scripts/t11-forks/); bean qou-aq9i. This file only passes
# qou's repository root and its cache restore, scripts/lean-cache-restore.sh.
#
# The platform must be mounted first; the session-start hook runs
# mount-fsh-guts.sh before this. Exit codes are the platform script's.
set -uo pipefail

ROOT="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel 2>/dev/null)" \
  || ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# The root mount, else the folio-assistant/ path. An older platform copy has
# no LEAN_CACHE_FETCH and would look for lean-toolchain in its own directory.
for c in "$ROOT/folio-assistant-sci/scripts/setup-lean-toolchain.sh" \
         "$ROOT/folio-assistant/folio-assistant-sci/scripts/setup-lean-toolchain.sh"; do
  if [ -f "$c" ] && grep -q 'LEAN_CACHE_FETCH' "$c"; then
    REPO_ROOT="$ROOT" LEAN_CACHE_FETCH="$ROOT/scripts/lean-cache-restore.sh" exec bash "$c" "$@"
  fi
done
echo "setup-lean-toolchain: the platform is not mounted, so folio-assistant-sci/scripts/setup-lean-toolchain.sh is missing. Run scripts/mount-fsh-guts.sh first." >&2
exit 1
