#!/usr/bin/env bash
# Publish the lean-direct refresh add-on: the inverse of
# scripts/lean-restore-refresh-oleans.sh.
#
#   scripts/lean-publish-refresh-oleans.sh [--dry-run] [--branch NAME] [--note TEXT]
#
# Packs every paper olean that has a `.srcsha` stamp (i.e. was built lean-direct
# from known source; see scripts/lean-direct-cone.sh), together with its stamp,
# into `lake-oleans.tgz.part*` (95 MB parts, repo-relative `folio/...` paths, the
# layout the restore script reads), commits them as one orphan commit in a
# THROWAWAY repo, and force-pushes it to the refresh branch
# (default: lake_cache_read_branch "qou-<slug>-lean-direct-refresh").
#
# Why force-push is right here: the branch is a cache, not history. The new
# commit is a superset in freshness (every stamp is checked against source by
# lean-direct-cone on restore), so nothing a restorer relies on is lost.
#
# Owner ruling 2026-12-07 (docs/coordination/owner-rulings.md): an agent that
# finds the cache stale builds it and publishes it for the next agent, under a
# claimed bean with an ETA. This script is the publishing step.
set -euo pipefail
ROOT=$(git -C "$(dirname "$0")/.." rev-parse --show-toplevel)
. "$ROOT/scripts/lib/lake-cache-family.sh"
DRY=false; BRANCH=""; NOTE=""
while [ $# -gt 0 ]; do
  case $1 in
    --dry-run) DRY=true ;;
    --branch) BRANCH=$2; shift ;;
    --note) NOTE=$2; shift ;;
    *) echo "usage: $0 [--dry-run] [--branch NAME] [--note TEXT]" >&2; exit 2 ;;
  esac
  shift
done
SLUG=$(cut -d: -f2 "$ROOT/lean-toolchain" | tr -d '\r' | tr . -)
[ -n "$BRANCH" ] || BRANCH="$(lake_cache_read_branch "qou-${SLUG}-lean-direct-refresh")"
URL="$(git -C "$ROOT" remote get-url origin)"
SRC=$(git -C "$ROOT" rev-parse --short=11 HEAD)

T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT INT TERM
LIST="$T/files.txt"
( cd "$ROOT" && find folio/*/lean/.lake/build/lib/lean -name '*.olean.srcsha' -print \
    | while read -r s; do o=${s%.srcsha}; [ -f "$o" ] && printf '%s\n%s\n' "$o" "$s"; done ) > "$LIST"
n=$(( $(wc -l < "$LIST") / 2 ))
echo "lean-publish-refresh: $n stamped oleans from $SRC -> $BRANCH"
mkdir -p "$T/repo"
( cd "$ROOT" && tar czf - -T "$LIST" ) | split -b 95m -d -a 2 - "$T/repo/lake-oleans.tgz.part"
du -sh "$T/repo" | cut -f1 | sed 's/^/lean-publish-refresh: payload /'
$DRY && { echo "lean-publish-refresh: --dry-run, nothing pushed"; exit 0; }

# GitHub refuses a push over 2 GB, so commit and push the parts in batches of
# 10 (~950 MB) to a STAGING branch, then point the real branch at the finished
# tip in one last push (its objects are already on the server, so it is cheap).
# The real branch therefore never holds a half-uploaded part set.
git -C "$T/repo" init -q
git -C "$T/repo" checkout -q --orphan cache
git -C "$T/repo" remote add origin "$URL"
STAGE="$BRANCH-staging"
push() {
  local attempt target=$1; shift
  for attempt in 1 2 3 4; do
    git -C "$T/repo" push -q "$@" origin "cache:refs/heads/$target" && return 0
    sleep $((attempt * 10))
  done
  echo "lean-publish-refresh: push failed after 4 attempts" >&2
  return 1
}
mapfile -t PARTS < <(cd "$T/repo" && ls lake-oleans.tgz.part* | sort)
total=${#PARTS[@]}; i=0; first=true
while [ $i -lt $total ]; do
  git -C "$T/repo" add -- "${PARTS[@]:$i:10}"
  i=$((i + 10)); [ $i -gt $total ] && i=$total
  git -C "$T/repo" -c user.name="Claude" -c user.email="noreply@anthropic.com" commit -q \
    -m "reseed from qou $SRC: $n lean-direct oleans with .srcsha stamps${NOTE:+ ($NOTE)} [parts $i/$total]"
  if $first; then push "$STAGE" --force; first=false; else push "$STAGE"; fi
  echo "lean-publish-refresh: staged parts $i/$total"
done
push "$BRANCH" --force
git -C "$T/repo" push -q origin --delete "$STAGE" 2>/dev/null || true
echo "lean-publish-refresh: done, $BRANCH at $(git -C "$T/repo" rev-parse --short HEAD)"
