#!/usr/bin/env bash
# swarm-vm-bootstrap.sh — Idempotent Turn-0 remote VM bootstrap for a QOU swarm.
#
# Solves the cold-pickup friction points documented in
# skills/local/epic-continuity-and-stall-handover.md §0 and
# skills/local/swarm-sibling-launch.md §1:
#   1. Mounts cat-harness / folio-assistant platform layers from index.lock.json.
#   2. Installs bun workspace dependencies once on the primary donor checkout.
#   3. Restores the shared Mathlib + QOU base olean cache once on the donor.
#   4. Adds the 6 mounted platform directories to .git/info/exclude so all
#      worktrees stay git-status clean without duplicating mounts.
#   5. Creates N isolated detached worktrees under --wt-root (default: ../wt)
#      with 0-byte symlinks to platform mounts, node_modules, root .lake, and
#      0-byte cp -aln hardlinks to prebuilt QOU oleans.
#   6. Pre-warms /tmp/strangler-ratchet-base-* once on main so sibling workers
#      never trigger a multi-process cold ratchet thundering herd.
#
# Usage:
#   bash scripts/swarm-vm-bootstrap.sh [--workers 10] [--wt-root /home/antigravity/wt] [--skip-ratchet-warm]
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
WORKERS=10
WT_ROOT="$(dirname "$ROOT")/wt"
WARM_RATCHET=1

while [ $# -gt 0 ]; do
  case "$1" in
    --workers) WORKERS="$2"; shift 2 ;;
    --wt-root) WT_ROOT="$2"; shift 2 ;;
    --skip-ratchet-warm) WARM_RATCHET=0; shift ;;
    -h|--help)
      sed -n '2,22p' "$0"
      exit 0
      ;;
    *) echo "swarm-vm-bootstrap: unknown argument: $1" >&2; exit 2 ;;
  esac
done

export PATH="$HOME/.elan/bin:$PATH"
export LEAN_NUM_THREADS=1
export RAYON_NUM_THREADS=1
export OMP_NUM_THREADS=1
export OPENBLAS_NUM_THREADS=1
export MKL_NUM_THREADS=1

cd "$ROOT"

# Disable background git gc on shared worktree repository (owner 2026-12-10).
git config gc.auto 0

echo "[1/6] Mounting platform layers from index.lock.json..."
bash .github/mount-from-lock.sh

echo "[2/6] Installing bun dependencies..."
bun install --no-progress

echo "[3/6] Ensuring mounted platform directories are excluded in .git/info/exclude..."
GIT_COMMON_DIR="$(git rev-parse --git-common-dir)"
EXCLUDE_FILE="$GIT_COMMON_DIR/info/exclude"
mkdir -p "$(dirname "$EXCLUDE_FILE")"
touch "$EXCLUDE_FILE"
MOUNTS=(bootstrap bootstrap-tools cat-harness cat-harness-tools folio-assistant-core folio-assistant-sci)
for d in "${MOUNTS[@]}"; do
  grep -qxF "/$d" "$EXCLUDE_FILE" || echo "/$d" >> "$EXCLUDE_FILE"
done

echo "[4/6] Restoring shared base Mathlib + QOU olean cache (idempotent)..."
nice -n 15 bash scripts/lean-cache-restore.sh

echo "[5/6] Provisioning $WORKERS isolated worktrees under $WT_ROOT..."
mkdir -p "$WT_ROOT"
SHARED_LINKS=("${MOUNTS[@]}" node_modules .lake)
for i in $(seq 1 "$WORKERS"); do
  WT="$WT_ROOT/w$i"
  if [ ! -e "$WT/.git" ]; then
    git worktree add --detach "$WT" HEAD >/dev/null
  fi
  for d in "${SHARED_LINKS[@]}"; do
    [ -e "$WT/$d" ] || [ ! -e "$ROOT/$d" ] || ln -s "$ROOT/$d" "$WT/$d"
  done
  for pkg in unital-groebner-bases; do
    if [ -d "$ROOT/folio/$pkg/lean/.lake" ] && [ -d "$WT/folio/$pkg/lean" ] && [ ! -e "$WT/folio/$pkg/lean/.lake" ]; then
      ln -s "$ROOT/folio/$pkg/lean/.lake" "$WT/folio/$pkg/lean/.lake"
    fi
  done
  if [ -d "$ROOT/folio/quantum-observable-universe/lean/.lake" ]; then
    mkdir -p "$WT/folio/quantum-observable-universe/lean/.lake"
    cp -aln "$ROOT/folio/quantum-observable-universe/lean/.lake/." "$WT/folio/quantum-observable-universe/lean/.lake/" 2>/dev/null || true
  fi
done

if [ "$WARM_RATCHET" -eq 1 ]; then
  echo "[6/6] Pre-warming /tmp/strangler-ratchet-base-* once on main..."
  nice -n 15 python3 scripts/strangler-ratchet-diff.py --base HEAD >/dev/null 2>&1 || true
else
  echo "[6/6] Skipping strangler-ratchet-base pre-warm (--skip-ratchet-warm)."
fi

echo "=== swarm-vm-bootstrap: DONE ==="
df -h / | tail -n 1
