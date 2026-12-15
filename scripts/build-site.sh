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
# Jekyll source, gems, logs), QOU_PDF_DIR (prebuilt <slug>.pdf files; default
# build/site-pdf, built on demand), QOU_LEAN_RENDERER (store|verso).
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

rm -rf "$WORK/_site"
bun run cat-harness-tools/scripts/build-instance-site.ts --root . --instance qou \
  --out "$WORK" --no-mount "$@"

rm -rf "$SITE"
mkdir -p "$(dirname "$SITE")"
mv "$WORK/_site" "$SITE"
# GitHub Pages refuses a deploy artifact over 1 GB, and the site had reached
# about 3 GB (every push to gh-pages failed "pages build and deployment" from
# 2026-12-11, so the live site froze). Owner, 2026-12-13: stop deploying these
# paths, in this order: branch previews (not built here), the legacy lean/ root,
# the non-English search indexes, en/beans, en/lean. Deploy only: the sources,
# the Lean render store and the beans branch keep everything, and the next
# step is dedupe, not deletion. Edit scripts/site-deploy-exclude.txt, one
# path or glob per line, relative to the site root.
if [ -f scripts/site-deploy-exclude.txt ]; then
  while IFS= read -r pat; do
    case "$pat" in ''|'#'*) continue;; esac
    # shellcheck disable=SC2086
    ( cd "$SITE" && rm -rf $pat ) || true
  done < scripts/site-deploy-exclude.txt
  echo "== build-site: deploy-size exclusions applied ($(du -sm "$SITE" | cut -f1) MB left)"
  # The same ruling for the whole search index: drop the excluded locales'
  # entries, so the file stays under GitHub's 100 MiB limit (GH001, 2026-12-15).
  python3 scripts/site-search-data-trim.py --site "$SITE" --exclude scripts/site-deploy-exclude.txt
fi
# A computed-value placeholder left raw in a page shows in red to the reader.
# Reported, not gated (owner ruling 2026-11-27: the only red publish gate is the
# KG JSON-LD check); the source-level half is the compute-QA gate
# `liquid-placeholders`, which the QA page shows.
python3 scripts/liquid-placeholder-check.py --site "$SITE" \
  || echo "::warning::build-site: raw {{ … }} placeholders in the built site (listed above)"
echo "== build-site: done ($SITE)"
