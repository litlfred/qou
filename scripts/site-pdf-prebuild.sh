#!/usr/bin/env bash
# site-pdf-prebuild — build every paper's exports (LaTeX PDF, Word .docx) into
# $QOU_PDF_DIR, one paper per process, all at once.
#
#   bash scripts/site-pdf-prebuild.sh [--jobs N] [--no-docx]
#
# Why (owner, 2026-12-29: "Can we have the PDF run concurrently? ... they
# should all be layers upon the published knowledge graph, so it can be run
# concurrently or at least in some dependency order"). The PDF and the Word
# file read only the repository at this commit (content blocks, references.bib,
# the LaTeX template): nothing the site build writes. Until now they ran inside
# the site's `export` step, which comes AFTER the Jekyll render, so the whole
# PDF build waited for the whole site and the three papers ran one after
# another. That put the longest job last and alone, and the site build hit the
# 2-hour limit before it.
#
# build-site.sh starts this in the background at its first line, so the PDFs
# build while the site renders. The `export` step then waits for each paper's
# marker and copies the result; it builds nothing itself when a prebuild ran.
# It can also be run on its own, as a separate job, before or beside the site.
#
# Output in $QOU_PDF_DIR (default build/site-pdf), the layout the export step
# already reads:
#   <slug>.pdf, docx-<slug>/<slug>-offline-latest.docx, <slug>.log, <slug>.docx.log
#   <slug>.pending   exists while that paper's job runs (the export step waits on it)
#   prebuild-timings.tsv   seconds per job: <slug>  pdf|docx  <seconds>  ok|failed
set -uo pipefail
ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
PDFDIR=${QOU_PDF_DIR:-$ROOT/build/site-pdf}
JOBS=${QOU_PDF_JOBS:-0}   # 0 = one process per paper
DOCX=1
while [ $# -gt 0 ]; do
  case "$1" in
    --jobs) JOBS=$2; shift 2 ;;
    --no-docx) DOCX=0; shift ;;
    *) echo "site-pdf-prebuild: unknown argument $1" >&2; exit 2 ;;
  esac
done
mkdir -p "$PDFDIR"
TIMINGS="$PDFDIR/prebuild-timings.tsv"
: > "$TIMINGS"

papers() { for d in folio/*/; do s=$(basename "$d"); [ -f "folio/$s/$s.ts" ] && echo "$s"; done; }

. scripts/lib/platform-root.sh
PLAT=$(qou_platform_root "$ROOT" 2>/dev/null || true)

one() {  # one <slug>: that paper's PDF, then its Word file
  local s=$1 t0 rc
  if [ ! -f "$PDFDIR/$s.pdf" ] && command -v latexmk >/dev/null 2>&1; then
    t0=$(date +%s)
    if bash scripts/build-paper-pdf.sh --paper "$s" --out-dir "$PDFDIR/$s" >"$PDFDIR/$s.log" 2>&1 \
       && cp "$PDFDIR/$s/main.pdf" "$PDFDIR/$s.pdf.tmp" && mv "$PDFDIR/$s.pdf.tmp" "$PDFDIR/$s.pdf"; then rc=ok; else rc=failed; fi
    printf '%s\tpdf\t%s\t%s\n' "$s" "$(( $(date +%s) - t0 ))" "$rc" >> "$TIMINGS"
  fi
  if [ "$DOCX" = 1 ] && [ -n "$PLAT" ] && [ ! -f "$PDFDIR/docx-$s/$s-offline-latest.docx" ]; then
    t0=$(date +%s)
    if bun run --preload ./scripts/preload-registry.ts "$PLAT/folio-assistant-core/scripts/document-export.ts" docx \
         --document "$s" --repo "$ROOT" --out "$PDFDIR/docx-$s" --allow-dirty >"$PDFDIR/$s.docx.log" 2>&1; then rc=ok; else rc=failed; fi
    printf '%s\tdocx\t%s\t%s\n' "$s" "$(( $(date +%s) - t0 ))" "$rc" >> "$TIMINGS"
  fi
  rm -f "$PDFDIR/$s.pending"
}

command -v latexmk >/dev/null 2>&1 || echo "::warning::site-pdf-prebuild: no latexmk; no LaTeX PDF is built here (the export step falls back to the PDF on GitHub Pages)"
T0=$(date +%s)
running=0
for s in $(papers); do
  touch "$PDFDIR/$s.pending"
  one "$s" &
  running=$((running + 1))
  if [ "$JOBS" -gt 0 ] && [ "$running" -ge "$JOBS" ]; then wait -n; running=$((running - 1)); fi
done
wait
echo "== site-pdf-prebuild: done in $(( $(date +%s) - T0 ))s"
sort -t$'\t' -k3,3nr "$TIMINGS" | sed 's/^/   /'
