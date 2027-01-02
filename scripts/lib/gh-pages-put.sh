#!/usr/bin/env bash
# gh-pages-put.sh — commit files onto gh-pages WITHOUT checking it out.
#
#   scripts/lib/gh-pages-put.sh [--no-push] [--live-root] -m "<message>" <dest>=<src> [<dest>=<src> ...]
#   scripts/lib/gh-pages-put.sh [--no-push] [--live-root] -m "<message>" --tree <prefix>=<dir>
#
# --tree REPLACES the whole <prefix>/ subtree with the contents of <dir>, in the
# same single commit: every entry under <prefix>/ is dropped and every file of
# <dir> is added beneath it. Nothing outside <prefix>/ changes. Used to publish
# the Lean doc-gen4 render under lean/ (owner, 2026-11-19).
#
# gh-pages holds ~17k files (lean/, drafts/, STAGING/ ...), so a checkout is
# slow and a worktree is gigabytes. This builds the commit with git plumbing on
# a depth-1 fetch: read-tree into a temp index, update-index each blob,
# write-tree, commit-tree on the fetched tip, then a fast-forward-only push.
# A concurrent writer makes the push fail instead of overwriting; the commit is
# then rebuilt on the new tip and pushed again, up to 5 attempts (site-publish.yml
# and paper-pdf.yml both push here on every merge, 2026-11-29).
# --live-root starts the commit's subject with "main-site: from <sha>; ", the
# commit the live site was built from (build.json on the fetched tip). The
# platform's publisher reads the live commit from the last 200 gh-pages subjects
# (cat-harness-tools stage-local.ts liveRootCommit), and with no answer it skips
# every main publish whose commit is no longer main's tip. A writer that commits
# every few minutes pushes the publish's own subject out of those 200, so it
# repeats the record (2027-01-02: no main publish from 09:16Z on).
# Only the named <dest> paths change. Prints the new commit (or "unchanged").
set -euo pipefail
PUSH=true; MSG=""; LIVE_ROOT=false
pairs=()
trees=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --no-push) PUSH=false; shift ;;
    --live-root) LIVE_ROOT=true; shift ;;
    -m) MSG="$2"; shift 2 ;;
    --tree) trees+=("$2"); shift 2 ;;
    *=*) pairs+=("$1"); shift ;;
    *) echo "gh-pages-put: bad argument: $1" >&2; exit 2 ;;
  esac
done
[ -n "$MSG" ] && [ $(( ${#pairs[@]} + ${#trees[@]} )) -gt 0 ] || { echo "usage: gh-pages-put.sh [--no-push] [--live-root] -m MSG dest=src ..." >&2; exit 2; }

attempt() {
  git fetch -q --depth 1 origin gh-pages
  PARENT=$(git rev-parse FETCH_HEAD)
  export GIT_INDEX_FILE="$IDX"
  git read-tree "$PARENT"
  for p in "${pairs[@]}"; do
    dest=${p%%=*}; src=${p#*=}
    [ -f "$src" ] || { echo "gh-pages-put: missing $src" >&2; exit 1; }
    git update-index --add --cacheinfo 100644 "$(git hash-object -w "$src")" "$dest"
  done
  for t in ${trees[@]+"${trees[@]}"}; do
    prefix=${t%%=*}; prefix=${prefix%/}; dir=${t#*=}
    case "$prefix" in ""|.|/*|*..*) echo "gh-pages-put: refusing --tree prefix '$prefix'" >&2; exit 2 ;; esac
    [ -d "$dir" ] || { echo "gh-pages-put: missing directory $dir" >&2; exit 1; }
    git rm -r -q --cached --ignore-unmatch -- "$prefix" >/dev/null
    ( cd "$dir" && find . -type f | sed 's|^\./||' | LC_ALL=C sort ) > "$IDX.list"
    GD=$(git rev-parse --absolute-git-dir)
    ( cd "$dir" && git --git-dir="$GD" hash-object -w --stdin-paths < "$IDX.list" ) > "$IDX.sha"
    paste -d '\t' "$IDX.sha" "$IDX.list" \
      | awk -v pfx="$prefix/" -F '\t' '{ printf "100644 %s\t%s%s\n", $1, pfx, $2 }' \
      | git update-index --add --index-info
    echo "gh-pages-put: $prefix/ <- $dir ($(wc -l < "$IDX.list") files)" >&2
    rm -f "$IDX.list" "$IDX.sha"
  done
  TREE=$(git write-tree)
  unset GIT_INDEX_FILE
  if [ "$TREE" = "$(git rev-parse "$PARENT^{tree}")" ]; then
    echo "unchanged"; return 0
  fi
  local subject="" live
  if $LIVE_ROOT; then
    # Read from the parent this commit is built on, so the record is never older than the site beside it.
    live=$(git show "$PARENT:build.json" 2>/dev/null | sed -nE 's/^.*"sha": *"([0-9a-f]{40})".*$/\1/p' | head -1) || true
    [ -n "$live" ] && subject="main-site: from $live; " || echo "gh-pages-put: build.json names no commit; no live-root record" >&2
  fi
  COMMIT=$(printf '%s\n' "$subject$MSG" | git commit-tree "$TREE" -p "$PARENT")
  if $PUSH && ! git push -q origin "$COMMIT:refs/heads/gh-pages"; then
    return 3
  fi
  echo "$COMMIT"
}

IDX=$(mktemp)
trap 'rm -f "$IDX" "$IDX.list" "$IDX.sha"' EXIT
for try in 1 2 3 4 5; do
  # A subshell outside any || keeps set -e live inside the attempt.
  set +e; ( set -e; attempt ); rc=$?; set -e
  [ "$rc" = 3 ] || exit "$rc"
  echo "gh-pages-put: push rejected (gh-pages moved); rebuilding on the new tip, attempt $try of 5" >&2
  sleep $(( try * 5 ))
done
echo "gh-pages-put: push still rejected after 5 attempts" >&2
exit 1
