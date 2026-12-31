#!/usr/bin/env bash
# kg-update-check.sh -- the check that proves the `kg-update` skill's contract.
#
# Owner, 2026-12-04: "standing process for swarm agent - update KG. should be
# skill w/ contract". Every swarm agent runs the `kg-update` skill
# (skills/local/kg-update.md) before it hands a PR to the merge manager, and
# the merge manager runs it again on the merged tree. This script is the
# skill's postcondition, made executable:
#
#   1. find every paper the branch touches (folio/<p>/ with folio/<p>/<p>.ts),
#      always including the five MEQOU papers (split 2026-12-29);
#   2. regenerate (default) or only check (--check) each paper's block nodes
#      with scripts/gen-block-jsonld.sh, the wrapper that refuses a wrong
#      platform;
#   3. run scripts/gen-block-jsonld.sh --check on each paper: the KG JSON-LD
#      check, the only red pre-merge gate (owner, 2026-11-27);
#   4. print one KG-UPDATE line to paste into the PR body or merge report.
#
# Usage:
#   scripts/kg-update-check.sh [--base REF] [--check] [--paper P]...
#     --base REF   diff base for "papers touched" (default origin/main)
#     --check      do not regenerate; only report (the merge manager's mode)
#     --paper P    add a paper by hand (repeatable)
#
# Exit: 0 KG current; 1 stale nodes remain; 3 wrong/absent platform (see
# gen-block-jsonld.sh: bash .github/mount-from-lock.sh && bun install);
# 4 a regenerate was refused (too many nodes, or the default @context).
set -uo pipefail
ROOT=$(git -C "$(dirname "$0")/.." rev-parse --show-toplevel) || exit 3
cd "$ROOT" || exit 3

base=origin/main check=0 papers=(meqou-foundations meqou-geometry-and-mass meqou-standard-model meqou-empirics meqou-annexes)
while [ "$#" -gt 0 ]; do
  case "$1" in
    --base) base=$2; shift ;;
    --base=*) base=${1#--base=} ;;
    --check) check=1 ;;
    --paper) papers+=("$2"); shift ;;
    --paper=*) papers+=("${1#--paper=}") ;;
    -h|--help) sed -n '2,27p' "$0"; exit 0 ;;
    *) echo "kg-update-check.sh: unknown argument $1" >&2; exit 2 ;;
  esac
  shift
done

# Papers the branch touches (committed and uncommitted changes against base).
if git rev-parse --verify -q "$base" >/dev/null; then
  changed=$( { git diff --name-only "$base"...HEAD; git diff --name-only HEAD; } 2>/dev/null)
else
  echo "kg-update-check.sh: base $base not found; checking the listed papers only" >&2
  changed=""
fi
for p in $(printf '%s\n' "$changed" | sed -nE 's|^folio/([^/]+)/.*|\1|p' | sort -u); do
  [ -f "folio/$p/$p.ts" ] && papers+=("$p")
done
mapfile -t papers < <(printf '%s\n' "${papers[@]}" | sort -u)
args=(); for p in "${papers[@]}"; do args+=(--paper "$p"); done

if [ "$check" -eq 0 ]; then
  bash scripts/gen-block-jsonld.sh "${args[@]}"; rc=$?
  [ "$rc" -eq 3 ] || [ "$rc" -eq 4 ] && exit "$rc"
  if [ -f "cat-harness-tools/pipeline/gen-composite-jsonld.ts" ]; then
    bun run cat-harness-tools/pipeline/gen-composite-jsonld.ts || exit 1
  fi
fi
bash scripts/gen-block-jsonld.sh --check "${args[@]}"; rc=$?
if [ "$rc" -eq 0 ] && [ -f "cat-harness-tools/pipeline/gen-composite-jsonld.ts" ]; then
  bun run cat-harness-tools/pipeline/gen-composite-jsonld.ts --check; rc=$?
fi

head=$(git rev-parse --short=12 HEAD)
nodes=$(git status --porcelain -- 'folio/*.jsonld' | wc -l | tr -d ' ')
if [ "$rc" -eq 0 ]; then
  echo "KG-UPDATE: PASS head=$head papers=${papers[*]} uncommitted-nodes=$nodes"
  [ "$nodes" -gt 0 ] && echo "  commit them: git add -- \$(git status --porcelain -- 'folio/*.jsonld' | awk '{print \$2}')"
else
  echo "KG-UPDATE: FAIL(exit $rc) head=$head papers=${papers[*]}"
fi
exit "$rc"
