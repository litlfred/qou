#!/usr/bin/env bash
# publish-main-local — rebuild qou's site from main and publish it at the root
# of gh-pages, from an agent's checkout, when GitHub Actions is not enabled.
#
# Owner, 2026-11-23: "agents should rebuild when merge to main if github
# actions not enabled". This runs the same steps, in the same order, as the
# `publish-main` job of the platform's folio-staging.yml (which build.yml
# calls), so the result is the same whichever route ran:
#
#   0a. beans remount   branch-store.ts mount --id beans: beans/ at its branch tip
#   0. qa-gate          scripts/generate-accuracy-scorecard.py --check --qa-report
#                       (fail-fast if ACCURACY.md drifted or an upstream witness failed)
#   0b. qa-publish      scripts/qa-publish-local.sh: the QA writers qou.json
#                       declares, published to qa-reports as main/<sha> for the
#                       integrated QA page (with --deploy; without, writers only).
#                       Runs BESIDE step 1, into build/qa-run (QOU_QA_OVERLAP=0:
#                       before it, into test/results, as until 2026-12-29)
#   1. build            scripts/build-site.sh: the platform's build-instance-site.ts
#                       on index.config.json's recipe (qou is a platform layer,
#                       owner ruling 2026-11-24): Documents landing, papers at
#                       en/<slug>/ with PDF/Word exports, /accuracy/, /beans/,
#                       /qa/, /lean/, the left navbar on every page, link check
#   3. keep old root    site-extras.py --keep-old-root: a root index.html that
#                       is not the Documents landing is kept beside it as
#                       index-<YYYY-MM>.html before it is replaced
#   4. publish          cat-harness-tools publish-main-site.ts: deletes only the
#                       files its previous publish listed in _main-site.json, so
#                       branches/, the old lean/, drafts/ and the PDFs that
#                       README links are never touched
#   5. log + commit     render-log.ts, then one commit on gh-pages
#   6. push             only with --deploy; without it, stops after the commit
#                       in a local worktree and prints where
#
# Usage (from a clean checkout of main at the merged commit):
#   bash scripts/publish-main-local.sh            # build + stage, no push
#   bash scripts/publish-main-local.sh --deploy   # ... and push gh-pages
#
# Skill: .claude/skills/local/post-merge-rebuild.md
set -euo pipefail
ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"
. scripts/lib/platform-root.sh
PLAT=${PLATFORM_DIR:-$(qou_platform_root "$ROOT" || echo folio-assistant)}
SITE=${SITE_DIR:-_site}
PAGES=${PAGES_DIR:-$ROOT/.gh-pages-worktree}
DEPLOY=0; [ "${1:-}" = "--deploy" ] && DEPLOY=1

BRANCH=$(git rev-parse --abbrev-ref HEAD)
SHA=$(git rev-parse HEAD)
if [ "$BRANCH" != main ]; then
  echo "publish-main-local: on '$BRANCH', not main. Check out the merged main first." >&2; exit 2
fi
git fetch -q origin main
if [ "$SHA" != "$(git rev-parse origin/main)" ]; then
  echo "publish-main-local: HEAD $SHA is not origin/main; pull first." >&2; exit 2
fi

# The work plan (beans/) is a state-branch MOUNT, not part of main's tree, so
# a checkout's copy is only as fresh as its last mount. A publish from a stale
# mount overwrites the newer /beans/ page Actions published (2026-11-29: a
# 14:18 mount reverted the 15:53 page and dropped milestone qou-b86f). Remount
# at the branch tip first; the mount refuses rather than discard unpushed edits.
echo "== publish-main-local: remount beans/ at its state-branch tip"
# Only the beans graph: `state:mount` exits 1 here while qou lacks some of the
# other declared state branches (health, issue-marks, merge-reviews).
if ! bun run "$PLAT/cat-harness-tools/scripts/branch-store.ts" mount --id beans; then
  echo "publish-main-local: the beans remount failed; publishing now would ship a stale work plan." >&2; exit 2
fi

echo "== publish-main-local: accuracy scorecard pre-publish QA gate"
# The gate renders ACCURACY.md from the witnesses in THIS working tree, so a
# witness a session re-ran locally (a probe, a producer) reads as "ACCURACY.md
# is out of date" although main itself is current. That was taken for drift on
# main twice on 2026-12-07 (after #12989 and #13047; both commits pass --check
# on a clean tree). Name the local edits instead of blaming main.
DIRTY=$(git status --porcelain --untracked-files=no -- computations ACCURACY.md \
  scripts/templates scripts/generate-accuracy-scorecard.py 'folio/*/introduction/accuracy-dashboard.*')
if [ -n "$DIRTY" ]; then
  echo "publish-main-local: the working tree changes inputs of the accuracy scorecard:" >&2
  echo "$DIRTY" | sed 's/^/  /' >&2
  echo "main is not what is stale. Restore them (git restore <path>, or stash) and rerun." >&2
  exit 2
fi
python3 scripts/generate-accuracy-scorecard.py --check --qa-report

export PLATFORM_DIR=$PLAT
QA_ARGS=(); [ "$DEPLOY" = 1 ] || QA_ARGS=(--no-publish)
QA_DIR=test/results
rm -rf "$SITE"
# Beside the render only with memory to spare (scripts/lib/mem-guard.sh): the
# overlap OOM-killed site:document in a 15 GB container (2026-12-29).
. scripts/lib/mem-guard.sh
if [ -z "${QOU_QA_OVERLAP:-}" ]; then
  if qou_overlap_allowed; then QOU_QA_OVERLAP=1; else QOU_QA_OVERLAP=0; fi
fi
if [ "$QOU_QA_OVERLAP" = 1 ]; then
  # The QA writers (about an hour on 2026-12-29) and the site build run AT THE
  # SAME TIME (owner, 2026-12-29, card "Both"). The site reads only the
  # PUBLISHED QA: its /en/qa/ page loads qa-reports main/<HEAD> in the browser,
  # so it shows this commit's results once the writers publish them, whichever
  # finished first. To keep the two apart on disk:
  #   1. the published QA is fetched into test/results ONCE, here, before the
  #      writers start (the site's own qa-fetch step is then a no-op);
  #   2. the writers' results go to build/qa-run (QA_HOME), which is what is
  #      published and what the block panel's qa-data copy below reads.
  # A failed writer run still stops the publish, as before. QOU_QA_OVERLAP=0
  # restores the old order (writers, then the site).
  bash scripts/site-step.sh qa-fetch
  QA_DIR=build/qa-run
  rm -rf "$QA_DIR"; mkdir -p "$QA_DIR"
  echo "== publish-main-local: QA writers running beside the site build (log build/qa-run.log)"
  QA_HOME=$QA_DIR bash scripts/qa-publish-local.sh "${QA_ARGS[@]}" > build/qa-run.log 2>&1 &
  QA_PID=$!
  SITE_DIR="$SITE" QOU_QA_FETCHED=1 bash scripts/build-site.sh || { kill "$QA_PID" 2>/dev/null; exit 1; }
  echo "== publish-main-local: site built; waiting for the QA writers"
  if ! wait "$QA_PID"; then
    tail -n 30 build/qa-run.log >&2
    echo "publish-main-local: the QA writers failed (build/qa-run.log); not publishing." >&2; exit 1
  fi
  tail -n 5 build/qa-run.log
else
  bash scripts/qa-publish-local.sh "${QA_ARGS[@]}"
  SITE_DIR="$SITE" bash scripts/build-site.sh
fi
# Per-block QA for the site's block panel (docs/qa/block-qa-format.md): the same
# tree qa-publish-local.sh wrote to the qa-reports branch.
if [ -d "$QA_DIR/block-qa" ]; then
  mkdir -p "$SITE/qa-data" && rm -rf "$SITE/qa-data/block-qa" && cp -r "$QA_DIR/block-qa" "$SITE/qa-data/block-qa"
fi
# Glossary coverage (skills/local/glossary-coverage.md): per-paper term counts,
# per-block gaps and the Mathlib / litlfred/mathlib4 link of each term.
if [ -d "$QA_DIR/glossary-coverage" ]; then
  mkdir -p "$SITE/qa-data" && rm -rf "$SITE/qa-data/glossary-coverage" && cp -r "$QA_DIR/glossary-coverage" "$SITE/qa-data/glossary-coverage"
fi

git worktree remove --force "$PAGES" 2>/dev/null || true
git fetch -q --depth 1 origin +refs/heads/gh-pages:refs/remotes/origin/gh-pages
git worktree add -q -B gh-pages "$PAGES" origin/gh-pages

python3 scripts/site-extras.py --keep-old-root "$PAGES"
bun run "$PLAT/cat-harness-tools/scripts/publish-main-site.ts" \
  --site "$SITE" --pages "$PAGES" --commit "$SHA"
printf '%s\n' "{\"summary\":\"main's site published at the root (agent, Actions not enabled)\"}" \
  | bun run "$PLAT/cat-harness-tools/scripts/render-log.ts" --dir "$PAGES" \
      --event rendered --kind main-site --path / --slug main \
      --branch main --commit "$SHA" --run "local:$(hostname)"
git -C "$PAGES" add -A .
if ! git -C "$PAGES" commit -q -m "main-site: from $SHA" -m "render-log: rendered the root from main" -m "published locally by an agent: GitHub Actions not enabled"; then
  echo "publish-main-local: nothing changed on gh-pages"; exit 0
fi
if [ "$DEPLOY" = 1 ]; then
  for attempt in 1 2 3 4; do
    if git -C "$PAGES" push -q origin HEAD:gh-pages; then echo "pushed gh-pages (attempt $attempt)"; exit 0; fi
    bash "$PLAT/cat-harness-tools/scripts/render-log-union-attr.sh" "$PAGES" || true
    git -C "$PAGES" pull -q --rebase origin gh-pages
    sleep $((2 ** attempt))
  done
  echo "publish-main-local: push failed after 4 attempts" >&2; exit 1
fi
echo "publish-main-local: committed in $PAGES, NOT pushed (pass --deploy)."
