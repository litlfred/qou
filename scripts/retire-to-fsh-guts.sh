#!/usr/bin/env bash
# retire-to-fsh-guts.sh: move content to the Recycle Bin (fsh-guts) instead of
# deleting it.
#
# Owner, 2026-12-03 (verbatim): "Fsh-guts =Recycle Bin, default for getting rid
# of old content.  do not delte.  used to put stuff likeyly not usablem but not
# worth throwing away." Skill: skills/local/fsh-guts-recycle-bin.md.
#
# What it does, in order:
#   1. Copies each path, byte-identical to HEAD, onto the Recycle Bin branch
#      `cat/cat-harness/fsh-guts` at fsh-guts/<dest>/<path> (with --strip PREFIX
#      removed from the front of <path>), and appends one row per file to
#      fsh-guts/<dest>/RETIRED.md (date, original path, source commit, reason,
#      owner words). It builds the commit with git plumbing on top of the
#      branch tip and pushes it fast-forward only; it never force-pushes and
#      never removes anything from fsh-guts. It needs no platform mount.
#   2. Only after that push succeeds, `git rm`s the paths from the working
#      branch (skip with --no-remove). Commit that removal yourself;
#      scripts/fsh-guts-deletion-guard.py will then find every removed blob in
#      the bin and pass.
#
# Usage:
#   scripts/retire-to-fsh-guts.sh --dest retired-blocks/<chapter> \
#       --reason "why it is retired" [--owner-words "verbatim"] \
#       [--strip folio/quantum-observable-universe/<chapter>/] \
#       [--pending-delete] [--no-remove] [--dry-run] <path>...
#
# --pending-delete marks the rows "pending-delete (awaiting owner
# confirmation)": the agent thinks the content should be deleted outright, so
# it waits in the bin until the owner confirms (owner, 2026-12-03). A real
# delete happens only after that confirmation, recorded in
# docs/coordination/deletion-consent.json, and never by this script.
#
# A directory argument retires every tracked file under it. Paths must be
# committed (the bin gets the HEAD bytes, so uncommitted edits are refused).
# If you have a local fsh-guts/ mount from state:mount, re-mount after this so
# it matches the branch tip before any state:push.
set -euo pipefail

BRANCH="${FSH_GUTS_BRANCH:-cat/cat-harness/fsh-guts}"
DEST="" REASON="" WORDS="" STRIP="" REMOVE=1 DRY=0 STATUS="kept"
paths=()
while [ $# -gt 0 ]; do
  case "$1" in
    --dest) DEST="${2%/}"; shift 2 ;;
    --reason) REASON="$2"; shift 2 ;;
    --owner-words) WORDS="$2"; shift 2 ;;
    --strip) STRIP="$2"; shift 2 ;;
    --no-remove) REMOVE=0; shift ;;
    --pending-delete) STATUS="pending-delete (awaiting owner confirmation)"; shift ;;
    --dry-run) DRY=1; shift ;;
    -h|--help) sed -n '2,32p' "$0"; exit 0 ;;
    --) shift; paths+=("$@"); break ;;
    -*) echo "retire-to-fsh-guts: unknown option $1" >&2; exit 2 ;;
    *) paths+=("$1"); shift ;;
  esac
done
[ -n "$DEST" ] && [ -n "$REASON" ] && [ "${#paths[@]}" -gt 0 ] || {
  echo "usage: $0 --dest <subdir> --reason '<why>' [--owner-words '...'] [--strip PREFIX] [--no-remove] [--dry-run] <path>..." >&2
  exit 2; }
case "$DEST" in /*|*..*|fsh-guts*) echo "retire-to-fsh-guts: --dest is a subdir under fsh-guts/, e.g. retired-blocks/mass-theory" >&2; exit 2 ;; esac

ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
SRC=$(git rev-parse HEAD)

# Expand to tracked files; refuse untracked or uncommitted content.
mapfile -t files < <(git ls-files -- "${paths[@]}")
[ "${#files[@]}" -gt 0 ] || { echo "retire-to-fsh-guts: no tracked files match ${paths[*]}" >&2; exit 1; }
if [ -n "$(git status --porcelain -- "${files[@]}")" ]; then
  echo "retire-to-fsh-guts: these paths have uncommitted changes; commit first so the bin gets exactly what you retire:" >&2
  git status --short -- "${files[@]}" >&2; exit 1
fi

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT INT TERM
export GIT_INDEX_FILE="$TMP/index"
today=$(date -u +%Y-%m-%d)
short=$(git rev-parse --short "$SRC")
clean() { printf '%s' "$1" | tr '\n|' '  '; }

attempt=0
while :; do
  attempt=$((attempt + 1))
  git fetch -q --depth=1 origin "$BRANCH"
  TIP=$(git rev-parse FETCH_HEAD)
  git read-tree "$TIP"
  ledger="fsh-guts/$DEST/RETIRED.md"
  if git cat-file -e "$TIP:$ledger" 2>/dev/null; then
    git show "$TIP:$ledger" > "$TMP/ledger"
  else
    printf '# Retired to the Recycle Bin: %s\n\nRows are appended by scripts/retire-to-fsh-guts.sh. Each file below is byte-identical to the source commit named in its row. Nothing here is rendered or validated; it is kept so it stays addressable.\n\n| Date | Original path | Source commit | Reason | Owner words | Status |\n|---|---|---|---|---|---|\n' "$DEST" > "$TMP/ledger"
  fi
  for f in "${files[@]}"; do
    rel="${f#"$STRIP"}"
    target="fsh-guts/$DEST/$rel"
    read -r mode _ blob _ < <(git ls-tree HEAD -- "$f")
    if git cat-file -e "$TIP:$target" 2>/dev/null && [ "$(git rev-parse "$TIP:$target")" != "$blob" ]; then
      echo "retire-to-fsh-guts: $target already exists in the bin with different bytes; choose another --dest (the bin is never overwritten)" >&2
      exit 1
    fi
    git update-index --add --cacheinfo "$mode,$blob,$target"
    printf '| %s | `%s` | %s | %s | %s | %s |\n' "$today" "$f" "$short" "$(clean "$REASON")" "$(clean "${WORDS:-none recorded}")" "$STATUS" >> "$TMP/ledger"
    echo "  $f -> $target"
  done
  lb=$(git hash-object -w "$TMP/ledger")
  git update-index --add --cacheinfo "100644,$lb,$ledger"
  tree=$(git write-tree)
  if [ "$DRY" = 1 ]; then
    echo "dry run: would push ${#files[@]} file(s) to $BRANCH under fsh-guts/$DEST and then git rm them"
    exit 0
  fi
  msg="fsh-guts: retire ${#files[@]} file(s) to $DEST

Source: $(git remote get-url origin 2>/dev/null | sed 's#.*/##') @ $SRC
Reason: $REASON
Status: $STATUS
Owner words: ${WORDS:-none recorded}
Via scripts/retire-to-fsh-guts.sh (Recycle Bin rule, owner 2026-12-03)."
  commit=$(git commit-tree "$tree" -p "$TIP" -m "$msg")
  if git push -q origin "$commit:refs/heads/$BRANCH"; then
    echo "retire-to-fsh-guts: pushed $(git rev-parse --short "$commit") to $BRANCH"
    break
  fi
  [ "$attempt" -lt 4 ] || { echo "retire-to-fsh-guts: push to $BRANCH rejected 4 times; nothing removed" >&2; exit 1; }
  echo "retire-to-fsh-guts: bin moved under us; retrying on the new tip" >&2
  sleep $((attempt * 2))
done
unset GIT_INDEX_FILE

if [ "$REMOVE" = 1 ]; then
  git rm -q -- "${files[@]}"
  echo "retire-to-fsh-guts: removed ${#files[@]} file(s) from the working branch (staged). Commit it; the deletion guard will find them in the bin."
else
  echo "retire-to-fsh-guts: --no-remove; the files stay on this branch."
fi
