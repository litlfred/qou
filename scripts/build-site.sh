#!/usr/bin/env bash
# build-site — build qou's published site into $SITE_DIR (default _site).
#
# qou is a platform LAYER (owner ruling 2026-11-24, "1 qou is platform later"),
# set up as the dth-hrh folio is, so its site is built by the platform's own
# route: cat-harness-tools' build-instance-site.ts, the same command
# stage-local.ts and the reusable folio-site-publish.yml run. It reads the
# recipe in index.config.json (`site.build`), whose steps are package scripts:
#
#   site:document  (source) the "Documents" landing and one interactive page per
#                  paper at en/<slug>/ (folio-assistant-core build-document-site.ts)
#   site:landing   (source) CONTRIBUTING, LICENSE and the source on the landing
#   Jekyll + the platform chrome, the left navbar (rail) on every page
#   site:export    the LaTeX PDF and the Word file per paper, en/<slug>/export/
#   site:accuracy  /accuracy/   site:beans /beans/   site:qa /qa/
#   site:lean      /lean/ (the declared Lean slot; stored render until Verso)
#   site:papers    /papers/<slug>/ -> en/<slug>/
#   site:repo-files  /contributing/, /LICENSE.txt
#   then the platform's link check, which refuses a site with a dead link.
#
# The steps themselves are scripts/site-step.sh. The layers are mounted at the
# repository root from index.lock.json; when they are absent this mounts them
# (.github/mount-from-lock.sh). It builds and checks; it never publishes —
# scripts/publish-main-local.sh does that.
#
# Environment: SITE_DIR (default _site), SITE_WORK (default build/site-work:
# Jekyll source, gems, logs, timings.tsv), QOU_PDF_DIR (prebuilt <slug>.pdf
# files; default build/site-pdf, built concurrently by site-pdf-prebuild.sh),
# QOU_PDF_CONCURRENT (1 default with >= 24 GB, else 0 (scripts/lib/mem-guard.sh); 0 = build the PDF in the export step, after the
# render), QOU_LEAN_RENDERER (store|verso).
set -euo pipefail
ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
SITE=${SITE_DIR:-_site}
WORK=${SITE_WORK:-$ROOT/build/site-work}

if [ ! -f cat-harness-tools/scripts/build-instance-site.ts ]; then
  echo "== build-site: mounting the platform layers from index.lock.json"
  bash .github/mount-from-lock.sh --root "$ROOT"
fi
[ -d node_modules ] || bun install
# One platform: folio-assistant/ names the root mounts (scripts/lib/platform-root.sh).
. scripts/lib/platform-root.sh && qou_platform_shim "$ROOT"

# The PDF and Word exports read only the repository at this commit, never the
# built site, so they build CONCURRENTLY with the render (owner, 2026-12-29:
# "Can we have the PDF run concurrently?"). The `export` step waits for each
# paper's marker and copies. QOU_PDF_CONCURRENT=0 restores the old serial
# order (the export step builds the PDF itself, after the render).
PDFDIR=${QOU_PDF_DIR:-$ROOT/build/site-pdf}
export QOU_PDF_DIR=$PDFDIR
PREBUILD_PID=
# Only with memory to spare (scripts/lib/mem-guard.sh; default threshold 24 GB).
. scripts/lib/mem-guard.sh
OVERLAP_OK=1; qou_overlap_allowed || OVERLAP_OK=0
[ -n "${QOU_PDF_CONCURRENT:-}" ] || QOU_PDF_CONCURRENT=$OVERLAP_OK
# The platform runner's pool of site steps beside the render (cat-harness-tools
# scripts/lib/site-step-pool.ts) defaults to one lane per core but one: off
# here too unless set explicitly (SITE_STEP_JOBS=0 runs the steps serially).
if [ "$OVERLAP_OK" = 0 ] && [ -z "${SITE_STEP_JOBS:-}" ]; then export SITE_STEP_JOBS=0; fi
if [ "$QOU_PDF_CONCURRENT" = 1 ]; then
  mkdir -p "$PDFDIR"
  echo "== build-site: PDF and Word exports building concurrently (log $PDFDIR/prebuild.log)"
  setsid bash scripts/site-pdf-prebuild.sh >"$PDFDIR/prebuild.log" 2>&1 &
  PREBUILD_PID=$!
  export QOU_PDF_PREBUILT=1   # the export step waits for it instead of building
  # Never leave a stale marker behind: the export step would wait on it.
  trap '[ -n "$PREBUILD_PID" ] && kill -- "-$PREBUILD_PID" 2>/dev/null; rm -f "$PDFDIR"/*.pending' EXIT
fi

# The profile: every stage the platform runner announces ("▶ <label>") and
# every qou step note ("== site-step ..."), with its start time, so the time
# each stage took is the gap to the next line. Written to $WORK/timings.tsv
# and summarised at the end, longest first.
mkdir -p "$WORK"
PROFILE="$WORK/timings.tsv"
: > "$PROFILE.raw"
T_START=$(date +%s)
stamp() {
  local line
  while IFS= read -r line; do
    printf '%s\n' "$line"
    case "$line" in
      "▶ "*|"== site-step"*) printf '%s\t%s\n' "$(date +%s)" "${line#▶ }" >> "$PROFILE.raw" ;;
    esac
  done
}

rm -rf "$WORK/_site"
bun run cat-harness-tools/scripts/build-instance-site.ts --root . --instance qou \
  --out "$WORK" --no-mount "$@" 2>&1 | stamp
printf '%s\tend\n' "$(date +%s)" >> "$PROFILE.raw"
python3 -I scripts/site-build-profile.py "$PROFILE.raw" --out "$PROFILE" --pdf-timings "$PDFDIR/prebuild-timings.tsv" || true

rm -rf "$SITE"
mkdir -p "$(dirname "$SITE")"
mv "$WORK/_site" "$SITE"
# The deploy-size exclusions (scripts/site-deploy-exclude.txt) are the
# recipe's final step, site:deploy-exclude, so this route and the CI publish
# apply the same list.
# A computed-value placeholder left raw in a page shows in red to the reader.
# Reported, not gated (owner ruling 2026-11-27: the only red publish gate is the
# KG JSON-LD check); the source-level half is the compute-QA gate
# `liquid-placeholders`, which the QA page shows.
python3 scripts/liquid-placeholder-check.py --site "$SITE" \
  || echo "::warning::build-site: raw {{ … }} placeholders in the built site (listed above)"
echo "== build-site: done ($SITE)"
