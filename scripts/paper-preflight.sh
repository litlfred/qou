#!/usr/bin/env bash
# paper-preflight.sh — the paper's bibliography and cross-reference checks,
# in minutes and without TeX Live (issue #14147).
#
#   scripts/paper-preflight.sh [--paper SLUG | --composite ID] [--out-dir DIR] [--bib-only] [--base REF]
#
# 1. references.bib is what folio/references generates
#    (scripts/check-references-bib.ts; about 2 s).
# 2. The paper's LaTeX sources are built exactly as the Paper PDF job builds
#    them, stopping before latexmk (scripts/build-paper-pdf.sh --tex-only;
#    about 2 min), and every \cite key and \ref/\hyperref target in them is
#    looked up (scripts/paper-key-coverage.py; about 2 s).
#
# --base REF (a PR's base, e.g. origin/main) fails only what the change ADDS:
# when a check fails, the same check is run on REF in a temporary worktree,
# and drift or undefined keys REF already had are reported as carried, not
# failed. REF is built only when the head fails, so a clean PR pays nothing.
#
# Exit 0 when all pass, 1 when any check fails, 2 when a check could not run.
# It does not run TeX, so a fatal TeX error is still found only by the full
# build (scripts/build-paper-pdf.sh), which now prints the first "!" lines.
#
# Why: on 2026-12-13 the default paper failed in Paper PDF every hour for two
# days (1959 undefined citations, 680 undefined references, latexmk exit 12)
# and the live PDF stayed on the 2026-12-12 build with nothing on any PR to
# say so. Steps 1 and 2 are the parts of that failure a PR can see.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
. "$ROOT/scripts/lib/paper-env.sh"
PAPER="$DEFAULT_PAPER"
COMPOSITE=""
OUT="$ROOT/build/paper-preflight"
BIB_ONLY=0
BASE=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --paper)     PAPER="$2"; shift 2 ;;
    --composite) COMPOSITE="$2"; shift 2 ;;
    --out-dir)   OUT="$2"; shift 2 ;;
    --bib-only)  BIB_ONLY=1; shift ;;
    --base)      BASE="$2"; shift 2 ;;
    -h|--help)   sed -n 2,26p "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done
if [ -n "$COMPOSITE" ]; then
  TARGET_LABEL="composite $COMPOSITE"
  BUILD_TARGET_ARGS=(--composite "$COMPOSITE")
else
  TARGET_LABEL="$PAPER"
  BUILD_TARGET_ARGS=(--paper "$PAPER")
fi

worst=0
note() { [ "$1" -gt "$worst" ] && worst=$1; }

# A worktree of $BASE that reaches the same platform layers and node_modules.
BASE_TREE=""
base_tree() {
  [ -n "$BASE_TREE" ] && return 0
  BASE_TREE="$(mktemp -d)/base"
  git -C "$ROOT" worktree add --detach -q "$BASE_TREE" "$BASE" || { BASE_TREE=""; return 1; }
  for d in folio-assistant cat-harness cat-harness-tools folio-assistant-core folio-assistant-sci \
           bootstrap bootstrap-tools node_modules; do
    [ -e "$ROOT/$d" ] && [ ! -e "$BASE_TREE/$d" ] && ln -s "$ROOT/$d" "$BASE_TREE/$d"
  done
  return 0
}
cleanup() { [ -n "$BASE_TREE" ] && git -C "$ROOT" worktree remove --force "$BASE_TREE" 2>/dev/null; }
trap cleanup EXIT

echo "== 0. folio/**/*.ts string literal escapes (Process_PrecommitContentLint)"
if [ -n "$BASE" ]; then
  python3 -I "$ROOT/scripts/check-ts-string-escapes.py" --base "$BASE"; rc=$?
else
  python3 -I "$ROOT/scripts/check-ts-string-escapes.py" --all; rc=$?
fi
[ $rc -eq 1 ] && echo "   fix: escape LaTeX backslashes as \\\\mathrm, \\\\tau, \\\\frac in folio/**/*.ts string literals (#21695)"
note $rc

echo "== 1. references.bib matches folio/references"
bun run "$ROOT/scripts/check-references-bib.ts"; rc=$?
if [ $rc -eq 1 ] && [ -n "$BASE" ] && base_tree; then
  if ( cd "$BASE_TREE" && bun run scripts/check-references-bib.ts >/dev/null 2>&1 ); then
    echo "   this change makes references.bib drift (the base $BASE was in sync)"
  else
    echo "   the base $BASE drifts too: carried, not added here (still worth fixing on main)"
    rc=0
  fi
fi
[ $rc -eq 1 ] && echo "   fix: bun run scripts/check-references-bib.ts --write, and commit references.bib"
# Bibliography drift is a QA warning, never a gate (owner, 2026-12-19 01:59Z:
# "Biblio is not supposed to be merge gate. Only qa").
[ $rc -eq 1 ] && { echo "::warning::references.bib drifts from folio/references (QA warning, not a gate)"; rc=0; }
# A bib that cannot be regenerated at all (exit 2, e.g. a folio/references/*.json
# with no ORDER line in references.ts) is also a warning, not a failure
# (owner, 2026-12-19 11:55Z: "Missing references should NOT be failure. Only warn").
[ $rc -eq 2 ] && { echo "::warning::references.bib could not be regenerated (see the line above; QA warning, not a gate)"; rc=0; }
note $rc

if [ "$BIB_ONLY" = 0 ]; then
  echo "== 2. $TARGET_LABEL: LaTeX sources (no TeX)"
  log="$(mktemp)"
  if bash "$ROOT/scripts/build-paper-pdf.sh" --tex-only "${BUILD_TARGET_ARGS[@]}" --out-dir "$OUT" >"$log" 2>&1; then
    grep -E '^Issues:|^==> --tex-only' "$log" || true
    echo "== 3. $TARGET_LABEL: citation and reference keys"
    python3 -I "$ROOT/scripts/paper-key-coverage.py" "$OUT" --json "$OUT/key-coverage.json"; rc=$?
    if [ $rc -eq 1 ] && [ -n "$BASE" ] && base_tree; then
      echo "== 3b. the same scan on the base $BASE, to tell added keys from carried ones"
      # The head's build script over the base's content: the base may predate
      # --tex-only, and what is compared is the content, not the script.
      cp "$ROOT/scripts/build-paper-pdf.sh" "$BASE_TREE/scripts/build-paper-pdf.sh"
      rm -f "$OUT/key-coverage-base.json"
      if bash "$BASE_TREE/scripts/build-paper-pdf.sh" --tex-only "${BUILD_TARGET_ARGS[@]}" --out-dir "$OUT-base" >/dev/null 2>&1 \
         && python3 -I "$ROOT/scripts/paper-key-coverage.py" "$OUT-base" --json "$OUT/key-coverage-base.json" >/dev/null; [ -f "$OUT/key-coverage-base.json" ]; then
        python3 -I "$ROOT/scripts/paper-key-coverage.py" "$OUT" --baseline "$OUT/key-coverage-base.json"; rc=$?
      else
        echo "   the base did not build; every undefined key above counts"
      fi
    fi
    note $rc
  else
    echo "✗ the LaTeX build stopped before latexmk; last lines:"
    tail -30 "$log" | sed 's/^/    /'
    note 1
  fi
  rm -f "$log"
fi

case $worst in
  0) echo "paper-preflight: pass" ;;
  1) echo "paper-preflight: FAIL" ;;
  *) echo "paper-preflight: a check could not run (exit $worst)" ;;
esac
exit $worst
