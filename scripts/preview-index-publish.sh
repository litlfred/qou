#!/usr/bin/env bash
# preview-index-publish.sh — rebuild the PR and previews board on gh-pages
# (https://litlfred.github.io/qou/branches/) and retire closed previews.
#
#   bash scripts/preview-index-publish.sh [--by "<who>"] [--session <url>] [--active-since <iso>]
#                                         [--train <file>] [--no-checks] [--dry-run]
#
# --train gives the merge train (schemas/merge-train/merge-train.schema.json):
# merge order across repositories, what each PR waits on, and blockers. The
# board shows it and branches/index.jsonld records it. Without --train the
# train already on the board is kept.
#
# --session claims the board for the active merge manager: the page shows
# "Active merge manager: <by>, active since <time>, last refresh <time>"
# with a link to the session. Give it on every refresh; activeSince is kept
# while the same session holds the claim and restarts on takeover.
#
# Run LOCALLY by the ACTIVE merge manager on every sweep and after each PR
# event it handles (owner, 2026-12-27: "the active merge manager only handles
# refresh so no conflict"). It uses no GitHub Actions minutes: gh api reads,
# then one gh-pages commit of the changed files (scripts/lib/gh-pages-put.sh,
# fast-forward only, rebuilt on the new tip if another writer got there first).
# preview-index.yml runs the same thing after a Site publish and twice an hour.
#
# Cost: ~3 calls for the PR list, 2 per live preview, and one check-runs call
# per non-draft PR (about 170 on 2026-12-27); --no-checks skips the last.
# Needs GH_TOKEN (or a logged-in gh) with contents:write on the repository.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
REPO=${REPO:-$(gh api repos/{owner}/{repo} --jq .full_name 2>/dev/null || echo litlfred/qou)}
BY=""; EXTRA=(); DRY=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    --by) BY="$2"; shift 2 ;;
    --session) EXTRA+=(--manager-session "$2"); shift 2 ;;
    --train) EXTRA+=(--train "$2"); shift 2 ;;
    --active-since) EXTRA+=(--active-since "$2"); shift 2 ;;
    --no-checks) EXTRA+=(--no-checks); shift ;;
    --dry-run) DRY=true; shift ;;
    *) echo "preview-index-publish: bad argument: $1" >&2; exit 2 ;;
  esac
done
OUT=$(mktemp -d); RETIRED=$(mktemp); EMPTY=$(mktemp -d)
trap 'rm -rf "$OUT" "$RETIRED" "$EMPTY"' EXIT
python3 -I scripts/preview-index.py --repo "$REPO" --out "$OUT" --retired "$RETIRED" --by "$BY" "${EXTRA[@]}"
args=()
while IFS= read -r rel; do args+=("$rel=$OUT/$rel"); done < <(cd "$OUT" && find . -type f | sed 's|^\./||' | LC_ALL=C sort)
while IFS= read -r slug; do
  [ -n "$slug" ] && args+=(--tree "branches/$slug=$EMPTY")
done < "$RETIRED"
if $DRY; then
  echo "dry run: would write ${#args[@]} entries"; cp -r "$OUT" "${DRY_OUT:-/tmp/preview-index-dry}"; exit 0
fi
bash scripts/lib/gh-pages-put.sh --live-root -m "preview index: $(wc -l < "$RETIRED") retired${BY:+, by $BY}" "${args[@]}"
