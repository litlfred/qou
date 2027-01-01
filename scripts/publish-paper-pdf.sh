#!/usr/bin/env bash
# publish-paper-pdf.sh — build the paper PDF and publish it to gh-pages.
#
#   scripts/publish-paper-pdf.sh [--pdf FILE] [--no-push] [--paper SLUG | --composite ID] [--stage DIR]
#
# --stage DIR copies the files into DIR/<dest> instead of committing them, so a
# caller that builds several papers publishes them all in ONE gh-pages commit
# (paper-pdf.yml). One push per paper kept gh-pages moving for ten minutes and
# made the site publish lose its own push race (2026-11-29).
#
# One command, the same in CI (.github/workflows/paper-pdf.yml, on every merge
# to main) and in an agent session (when Actions billing blocks CI, an agent
# runs this after its merge, or after any commit it wants published).
#
# Writes these files on gh-pages, and nothing else in that tree:
#   papers/<slug>/<slug>.pdf       the PDF the root README's "full PDF" link serves
#   papers/<slug>/<slug>.json      {commit, date, pages, bytes, errors, ...}
#   papers/<slug>/<slug>.flat.tex  flattened source: the baseline for branch diffs
#   papers/<slug>/chapters/<dir>.pdf  one PDF per chapter, appendix, glossary and
#                                  index of definitions, cut from the same PDF by
#                                  the platform's split-pdf-by-chapter.py (the
#                                  README's per-chapter PDF column; qou site audit
#                                  gap 3, 2026-11-28), with pdf-split-manifest.json
#                                  beside them. A split that cannot run is said and
#                                  skipped: it never stops the paper PDF.
#
# Written with scripts/lib/gh-pages-put.sh (git plumbing, no checkout of the
# ~17k-file tree, fast-forward-only push).
#
# Refuses to publish a PDF whose final-pass log has LaTeX errors or undefined
# citations/references (the gate in build-paper-pdf.sh), or from a dirty tree
# under folio/ (the stamp would name a commit the PDF does not come from).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
. "$ROOT/scripts/lib/paper-env.sh"
PAPER="$DEFAULT_PAPER"
COMPOSITE=""
PDF=""
PUSH=true
STAGE=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --pdf)       PDF="$2"; shift 2 ;;
    --paper)     PAPER="$2"; shift 2 ;;
    --composite) COMPOSITE="$2"; shift 2 ;;
    --no-push)   PUSH=false; shift ;;
    --stage)     STAGE="$2"; shift 2 ;;
    -h|--help)   sed -n 2,28p "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done
cd "$ROOT"
if [ -z "$COMPOSITE" ] && [ ! -f "folio/$PAPER/$PAPER.ts" ] && [ -f "folio/compilations/$PAPER.ts" ]; then
  COMPOSITE="$PAPER"
fi
if [ -n "$COMPOSITE" ]; then
  PAPER="$COMPOSITE"
  BUILD_ARGS=(--composite "$COMPOSITE")
else
  BUILD_ARGS=(--paper "$PAPER")
fi

if [ -n "$(git status --porcelain -- folio references.bib)" ]; then
  echo "refusing: uncommitted changes under folio/ or references.bib" >&2; exit 2
fi
SHA=$(git rev-parse HEAD)
SHORT=$(git rev-parse --short HEAD)

OUT="$ROOT/build/paper"
if [ -z "$PDF" ]; then
  bash scripts/build-paper-pdf.sh "${BUILD_ARGS[@]}" --out-dir "$OUT"
  PDF="$OUT/main.pdf"
fi
LOG="$(dirname "$PDF")/main.log"
[ -f "$PDF" ] || { echo "no PDF at $PDF" >&2; exit 1; }
[ -f "$LOG" ] || { echo "no main.log beside $PDF; cannot gate" >&2; exit 1; }

errs=$(grep -c '^\./.*:[0-9]*: \|^! ' "$LOG" || true)
# Bibliography problems are QA warnings, never a publish gate (owner,
# 2026-12-18 "make sure biblio is not a gate on publish... it should be QA
# warn"): errors raised inside main.bbl and undefined citations are reported
# (citations render as "?") and the PDF still publishes. Every other LaTeX
# error and every undefined \ref still refuses.
bib_errs=$(grep -c '^\./main\.bbl:[0-9]*: ' "$LOG" || true)
errs=$((errs - bib_errs))
cites=$(grep -c 'Citation .* undefined' "$LOG" || true)
refs=$(grep -c 'LaTeX Warning: Reference' "$LOG" || true)
pages=$( { grep -oE '\(([0-9]+) pages' "$LOG" || true; } | tail -1 | tr -dc 0-9)
if [ "$bib_errs" != 0 ] || [ "$cites" != 0 ]; then
  msg="bibliography QA: main.bbl errors=$bib_errs undefined-citations=$cites (published anyway; citations show as ?)"
  echo "$msg" >&2
  [ -n "${GITHUB_ACTIONS:-}" ] && echo "::warning::$msg"
  { grep -n '^\./main\.bbl:[0-9]*: ' -A 2 "$LOG" | head -n 30; grep 'Citation .* undefined' "$LOG" | sort -u | head -n 50; } \
    > "$(dirname "$PDF")/bib-qa.txt" 2>/dev/null || true
fi
if [ "$errs" != 0 ] || [ "$refs" != 0 ]; then
  echo "refusing to publish: errors=$errs undefined-refs=$refs (bibliography: main.bbl errors=$bib_errs undefined-citations=$cites, warn only)" >&2; exit 1
fi
bytes=$(wc -c < "$PDF" | tr -d ' ')
date=$(git show -s --format=%cI HEAD)

META=$(mktemp)
trap 'rm -f "$META"' EXIT
python3 -I - "$META" <<PY
import json, sys
json.dump({
  "\$schema": "folio-paper-pdf/v1",
  "paper": "$PAPER",
  "commit": "$SHA",
  "commitDate": "$date",
  "pages": int("${pages:-0}"),
  "bytes": $bytes,
  "latexErrors": $errs,
  "undefinedCitations": $cites,
  "undefinedReferences": $refs,
  "builtBy": "scripts/publish-paper-pdf.sh",
}, open(sys.argv[1], "w"), indent=2)
PY

# The flattened, self-contained LaTeX source (chapters inlined, bibliography
# inlined from main.bbl). Published beside the PDF, it is the cached baseline a
# branch diff runs latexdiff against (scripts/paper-diff-pdf.sh), so a diff
# never rebuilds main.
FLAT="$(dirname "$PDF")/main-flat.tex"
( cd "$(dirname "$PDF")" && latexpand --expand-bbl main.bbl main.tex > main-flat.tex )

# The per-chapter PDFs, cut from this PDF by its outline (the platform's
# split-pdf-by-chapter.py, cat-harness-tools#2528: it reads this folio's
# folio/<paper>/ manifest). An older pinned platform cannot read folio/, so it
# is skipped and said, as is a split that fails; the paper PDF publishes either way.
CHAPTERS=()
SPLIT_DIR="$(dirname "$PDF")/chapters-pdf"
. "$ROOT/scripts/lib/platform-root.sh"
PLAT=$(qou_platform_root "$ROOT") || PLAT="$ROOT/folio-assistant"
SPLIT="$PLAT/cat-harness-tools/scripts/split-pdf-by-chapter.py"
if [ -n "$COMPOSITE" ]; then
  echo "    per-chapter PDFs: skipped for composite publication $COMPOSITE (published per standalone member paper)"
elif [ ! -f "$SPLIT" ] || ! grep -q -- '--include-appendices' "$SPLIT"; then
  echo "::warning::per-chapter PDFs skipped: the mounted platform's split-pdf-by-chapter.py cannot read folio/ (re-pin cat-harness-tools past #2528)"
elif ! python3 -I -c 'import pypdf' 2>/dev/null; then
  echo "::warning::per-chapter PDFs skipped: pypdf is not installed"
else
  rm -rf "$SPLIT_DIR"
  if python3 -I "$SPLIT" --pdf "$PDF" --paper "$PAPER" --repo "$ROOT" --out-dir "$SPLIT_DIR" \
       --include-appendices --extra glossary=Glossary --extra "index-of-definitions=Index of Definitions"; then
    for f in "$SPLIT_DIR"/*.pdf "$SPLIT_DIR"/pdf-split-manifest.json; do
      [ -f "$f" ] && CHAPTERS+=("papers/$PAPER/chapters/$(basename "$f")=$f")
    done
    echo "    per-chapter PDFs: $(( ${#CHAPTERS[@]} - 1 )) file(s) -> papers/$PAPER/chapters/"
  else
    echo "::warning::per-chapter PDFs skipped: split-pdf-by-chapter.py failed on $PAPER (see above)"
  fi
fi

echo "==> gh-pages: papers/$PAPER/ (${pages} pp, $bytes bytes, from $SHORT)"
args=(-m "paper PDF: $PAPER at $SHORT (${pages} pages)

Built by scripts/publish-paper-pdf.sh from $SHA."
  "papers/$PAPER/$PAPER.pdf=$PDF"
  "papers/$PAPER/$PAPER.json=$META"
  "papers/$PAPER/$PAPER.flat.tex=$FLAT"
  ${CHAPTERS[@]+"${CHAPTERS[@]}"})
if [ -n "$STAGE" ]; then
  for p in "${args[@]:2}"; do
    mkdir -p "$STAGE/$(dirname "${p%%=*}")" && cp "${p#*=}" "$STAGE/${p%%=*}"
  done
  echo "    staged: papers/$PAPER/ -> $STAGE"
  exit 0
fi
$PUSH || args=(--no-push "${args[@]}")
res=$(bash "$ROOT/scripts/lib/gh-pages-put.sh" "${args[@]}")
echo "    gh-pages commit: $res"
$PUSH && [ "$res" != unchanged ] && echo "published: $GHPAGES_BLOB/papers/$PAPER/$PAPER.pdf"
exit 0
