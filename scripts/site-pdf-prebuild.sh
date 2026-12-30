#!/usr/bin/env bash
# site-pdf-prebuild — build every paper's exports (LaTeX PDF, Word .docx) into
# $QOU_PDF_DIR, one paper per process, all at once.
#
#   bash scripts/site-pdf-prebuild.sh [--jobs N] [--no-docx] [--paper SLUG]...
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
# Only a changed paper is rebuilt (owner, 2026-12-29: "don't need full site
# rebuilds all the time.. if one paper changes, only that paper"). The PDF:
# build-paper-pdf.sh generates the paper's LaTeX (cheap) and skips latexmk
# (most of the time) when that LaTeX, its figures and the TeX versions hash to
# the key saved beside the last PDF in $QOU_PDF_DIR/<slug>/reuse/. The Word
# file: keyed on the same input key plus the platform pin and the exporter,
# saved as docx-<slug>/.key. A paper whose inputs did not change is copied
# from the last build; its timings row says "reused". QOU_PDF_REUSE=0 builds
# everything.
#
# Output in $QOU_PDF_DIR (default build/site-pdf), the layout the export step
# already reads:
#   <slug>.pdf, docx-<slug>/<slug>-offline-latest.docx, <slug>.log, <slug>.docx.log
#   <slug>.pending   exists while that paper's job runs (the export step waits on it)
#   prebuild-timings.tsv   seconds per job: <slug>  pdf|docx  <seconds>  ok|failed|reused
set -uo pipefail
ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
PDFDIR=${QOU_PDF_DIR:-$ROOT/build/site-pdf}
JOBS=${QOU_PDF_JOBS:-0}   # 0 = one process per paper
DOCX=1
ONLY=()
while [ $# -gt 0 ]; do
  case "$1" in
    --jobs) JOBS=$2; shift 2 ;;
    --no-docx) DOCX=0; shift ;;
    --paper) ONLY+=("$2"); shift 2 ;;
    *) echo "site-pdf-prebuild: unknown argument $1" >&2; exit 2 ;;
  esac
done
mkdir -p "$PDFDIR"
TIMINGS="$PDFDIR/prebuild-timings.tsv"
if [ ${#ONLY[@]} -gt 0 ]; then  # keep the other papers' rows
  for s in "${ONLY[@]}"; do [ -f "$TIMINGS" ] && { grep -v "^$s	" "$TIMINGS" > "$TIMINGS.tmp" || true; mv "$TIMINGS.tmp" "$TIMINGS"; }; done
else : > "$TIMINGS"; fi

papers() {
  if [ ${#ONLY[@]} -gt 0 ]; then printf '%s\n' "${ONLY[@]}"; return; fi
  for d in folio/*/; do s=$(basename "$d"); [ -f "folio/$s/$s.ts" ] && echo "$s"; done
}

. scripts/lib/platform-root.sh
PLAT=$(qou_platform_root "$ROOT" 2>/dev/null || true)

one() {  # one <slug>: that paper's PDF, then its Word file
  local s=$1 t0 rc ikey dkey dout="$PDFDIR/docx-$s"
  # No copy from an earlier build survives unless this run confirms it.
  rm -f "$PDFDIR/$s.pdf"
  if command -v latexmk >/dev/null 2>&1; then
    t0=$(date +%s)
    if bash scripts/build-paper-pdf.sh --paper "$s" --out-dir "$PDFDIR/$s" >"$PDFDIR/$s.log" 2>&1 \
       && cp "$PDFDIR/$s/main.pdf" "$PDFDIR/$s.pdf.tmp" && mv "$PDFDIR/$s.pdf.tmp" "$PDFDIR/$s.pdf"; then
      rc=ok; grep -q '^==> reused PDF' "$PDFDIR/$s.log" && rc=reused
    else rc=failed; fi
    printf '%s\tpdf\t%s\t%s\n' "$s" "$(( $(date +%s) - t0 ))" "$rc" >> "$TIMINGS"
  elif [ "$DOCX" = 1 ]; then
    # No LaTeX here: generate the LaTeX only, for the input key the Word file uses.
    bash scripts/build-paper-pdf.sh --paper "$s" --out-dir "$PDFDIR/$s" --tex-only >"$PDFDIR/$s.log" 2>&1 || true
  fi
  if [ "$DOCX" = 1 ] && [ -n "$PLAT" ]; then
    t0=$(date +%s)
    ikey=$(cat "$PDFDIR/$s/input.key" 2>/dev/null || true)
    dkey=
    if [ -n "$ikey" ] && [ "$ikey" != dirty ]; then
      dkey=$( { echo "docx recipe 1"; echo "$ikey"; cat .folio-assistant-pin index.lock.json 2>/dev/null
                cat "$PLAT/folio-assistant-core/scripts/document-export.ts" 2>/dev/null; } | sha256sum | cut -c1-64)
    fi
    if [ "${QOU_PDF_REUSE:-1}" != 0 ] && [ -n "$dkey" ] && [ -s "$dout/$s-offline-latest.docx" ] \
       && [ "$(cat "$dout/.key" 2>/dev/null)" = "$dkey" ]; then
      rc=reused
    else
      rm -rf "$dout"
      if bun run --preload ./scripts/preload-registry.ts "$PLAT/folio-assistant-core/scripts/document-export.ts" docx \
           --document "$s" --repo "$ROOT" --out "$dout" --allow-dirty >"$PDFDIR/$s.docx.log" 2>&1; then
        rc=ok; [ -n "$dkey" ] && printf '%s\n' "$dkey" > "$dout/.key"
      else rc=failed; fi
    fi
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
