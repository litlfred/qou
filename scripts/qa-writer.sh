#!/usr/bin/env bash
# qa-writer — one of qou's QA writers, as qou.json `qa.writers` declares them.
#
#   bash "${INSTANCE:-.}/scripts/qa-writer.sh" <rendering|lean|lean-audits|lean-build|compute|block-qa|glossary|accuracy|site>
#
# The integrated QA page (cat-harness-tools scripts/qa-page.ts) draws one
# section per QA axis from the records a layer publishes to its qa-reports
# branch. qou.json declares which writer answers for which axis; this script is
# what each declared `run` calls, so the same command works in both places it
# runs:
#
#   - the platform's layer-qa-publish.yml (called by .github/workflows/
#     compute-qa.yml): cwd is the INDEX checkout, qou is mounted at ./qou,
#     INSTANCE=qou and QA_HOME=qou/test/results are exported;
#   - scripts/qa-publish-local.sh (run by publish-main-local.sh, because
#     Actions is dispatch-only here): cwd is qou's root, the platform is
#     ./folio-assistant, INSTANCE is unset and QA_HOME=test/results.
#
# QA_HOME is resolved against the caller's cwd BEFORE this script moves to
# qou's root. A writer exits 0 when it WROTE its record, whatever the record
# says: a red verdict is a result to publish, and only "could not write" fails
# (layer-qa-publish.yml fails the job on a failing writer, so a partial record
# is never published).
set -euo pipefail
WHO=${1:?usage: qa-writer.sh <rendering|lean|lean-audits|lean-build|compute|block-qa|glossary|accuracy|site>}
CALLER=$(pwd)
HERE=$(cd "$(dirname "$0")/.." && pwd)
QA_HOME=${QA_HOME:-test/results}
case "$QA_HOME" in /*) HOME_ABS=$QA_HOME ;; *) HOME_ABS=$CALLER/$QA_HOME ;; esac
# The platform: qou's root mounts (scripts/lib/platform-root.sh) when this
# checkout has them, else the index checkout the caller runs in (the workflow).
# shellcheck source=lib/platform-root.sh
. "$HERE/scripts/lib/platform-root.sh"
PLAT=$(qou_platform_root "$HERE") || PLAT=$CALLER
mkdir -p "$HOME_ABS"
cd "$HERE"

pydeps() {
  python3 -c "import mpmath, numpy, scipy, pytest" >/dev/null 2>&1 \
    || python3 -m pip install --quiet mpmath numpy scipy pytest
}

case "$WHO" in
  rendering)
    # The platform's writer (folio-assistant-sci, ported from
    # scripts/lib/paper-render-qa.py). build/paper is build-paper-pdf.sh's
    # output; with none, every check reads n/a rather than clean.
    W=$PLAT/folio-assistant-sci/scripts/paper-render-qa.ts
    if [ ! -f "$W" ]; then
      # Not a failure to compute: this platform predates the writer. No record
      # is written, so the page reads the rendering axis as unknown.
      echo "qa-writer: $W is absent (folio-assistant-sci#217 not in this platform): no rendering record, the axis reads unknown"; exit 0
    fi
    bun run "$W" build/paper --root . --out "$HOME_ABS/rendering/paper.render-qa.json"
    ;;
  lean)
    # Source-level, no Lean build: vacuity, self-assuming projections, uncited
    # axioms. Counted per scanned file in the shared vocabulary: fail (a
    # non-exempt finding), warn (exempt findings only), pass (no finding).
    mkdir -p "$HOME_ABS/lean"
    OUT=$HOME_ABS/lean/lean-vacuity-axiom-audit.json
    bun run folio/pipeline/lean-vacuity-axiom-audit.ts --json "$OUT" --quiet >/dev/null
    python3 - "$OUT" <<'PY'
import json, sys
p = sys.argv[1]
d = json.load(open(p, encoding="utf-8"))
fail = sum(1 for hits in d["flagged"].values() if any(not h.get("exempt") for h in hits))
warn = len(d["flagged"]) - fail
d["counts"] = {"fail": fail, "warn": warn, "pass": d["scanned_files"] - len(d["flagged"])}
json.dump(d, open(p, "w", encoding="utf-8"), indent=2)
print(f"qa-writer lean: {d['counts']} over {d['scanned_files']} file(s)")
PY
    ;;
  lean-build)
    # Which Lean modules did not build, read off the mounted Lean store
    # (qou.json storage `lean-docs`, path lean/): lean-kg-publish records each
    # failure as index.notBuilt (folio-assistant-sci#241). fail = modules that
    # did not build, pass = modules rendered. No store mounted here: no record,
    # so the page reads the axis as unknown rather than clean.
    IDX=${LEAN_STORE:-$HERE/lean}/data/index.json
    if [ ! -f "$IDX" ]; then
      echo "qa-writer lean-build: $IDX is absent (Lean store not mounted): no record, the axis reads unknown"; exit 0
    fi
    mkdir -p "$HOME_ABS/lean"
    python3 - "$IDX" "$HOME_ABS/lean/lean-build.json" <<'PY2'
import json, sys
idx = json.load(open(sys.argv[1], encoding="utf-8"))
nb = idx.get("notBuilt") or []
rec = {
    "schema": "qou-lean-build/v1",
    "source": "lean/data/index.json",
    "notBuilt": nb,
    "counts": {"fail": len(nb), "warn": 0, "pass": len(idx.get("modules", []))},
}
json.dump(rec, open(sys.argv[2], "w", encoding="utf-8"), indent=2)
print(f"qa-writer lean-build: {rec['counts']}" + "".join(f"\n  not built: {n['name']} ({n['reason']})" for n in nb))
PY2
    ;;
  compute)
    # Every compute-QA gate (processes/tools/compute-qa.bpmn). A gate whose
    # setup is missing here (the MPFR LP binary, say) is recorded `unknown`,
    # never skipped. Writes test/results/compute-qa/<gate>.json.
    # Several gates REWRITE their committed witness as a side effect (measured:
    # 8 computations/*audit.witness.json, 2,422 lines). In a git checkout,
    # every tracked file the gates changed that was clean before is put back,
    # so a post-merge publish leaves main's tree as it found it; a file that
    # was already modified is left alone. (No .git in the workflow's mount.)
    pydeps
    before=$(git status --porcelain --untracked-files=no 2>/dev/null | cut -c4- || true)
    PYTHONPATH=computations:tools/pyhecke/python:tools/qou-substrate/python:computations/substrate \
      python3 scripts/compute-qa.py --every || true
    if git rev-parse --git-dir >/dev/null 2>&1; then
      # Collect the list first: piping `git diff` into a loop that runs
      # `git checkout` races on .git/index.lock (git diff refreshes the index).
      changed=$(git diff --name-only)
      printf '%s\n' "$changed" | while IFS= read -r f; do
        [ -n "$f" ] || continue
        printf '%s\n' "$before" | grep -qxF "$f" || git checkout -q -- "$f"
      done
    fi
    ;;
  accuracy)
    # The observational accuracy scorecard (ACCURACY.md against its witnesses).
    pydeps
    python3 scripts/generate-accuracy-scorecard.py --check --qa-report || true
    ;;
  lean-audits)
    # Every Lean audit in one table (scripts/lean-qa.py, owner 2026-12-03:
    # "three should be LOTS of lean audits... vacuity, axioms, etc."). One
    # record per gate under lean-qa/; a gate that needs a built library this
    # checkout lacks reads unknown, never pass. lean-qa.py puts back any
    # tracked file an audit rewrote.
    python3 scripts/lean-qa.py --all || true
    if [ "$HOME_ABS" != "$HERE/test/results" ]; then
      rm -rf "$HOME_ABS/lean-qa"; cp -r test/results/lean-qa "$HOME_ABS/lean-qa"
    fi
    ;;
  block-qa)
    # The per-block sidecars (<block>.qa.json): agent reviews (narrative proof
    # <-> Lean, statement integrity, one voice, exposition, devil's advocate)
    # and scripted checks. Format: docs/qa/block-qa-format.md.
    # Glossary coverage first, so each block carries its glossary-term-coverage row.
    rm -rf test/results/block-qa
    python3 scripts/glossary-coverage-qa.py >/dev/null
    python3 scripts/block-qa-export.py
    if [ "$HOME_ABS" != "$HERE/test/results" ]; then
      rm -rf "$HOME_ABS/block-qa"; cp -r test/results/block-qa "$HOME_ABS/block-qa"
    fi
    ;;
  glossary)
    # Every mathematical term a paper uses has a glossary entry, and every
    # entry links a Lean declaration (qou, or Mathlib / litlfred/mathlib4 via
    # folio/<paper>/glossary-lean-links.json). Advisory: gaps are warn, never
    # fail (owner ruling 2026-11-27: only the KG JSON-LD check blocks publish).
    # Skill: skills/local/glossary-coverage.md.
    rm -rf test/results/glossary-coverage
    python3 scripts/glossary-coverage-qa.py --report test/results/glossary-coverage/report.md
    if [ "$HOME_ABS" != "$HERE/test/results" ]; then
      rm -rf "$HOME_ABS/glossary-coverage"; cp -r test/results/glossary-coverage "$HOME_ABS/glossary-coverage"
    fi
    ;;
  site)
    # Render QA over the PUBLISHED site (bean qou-uirq): reads gh-pages with
    # git plumbing (a depth-1 fetch into ~/.cache/qou-site-qa), opens a
    # sample of pages in headless Chromium when node and Playwright are here
    # (else hydration reads unknown), and ratchets the counts against
    # docs/qa/site-render-baseline.json. Warn-only, never a gate.
    rm -rf "$HOME_ABS/site-qa"
    python3 -I scripts/site-render-qa.py --out-dir "$HOME_ABS/site-qa"
    ;;
  *) echo "qa-writer: unknown writer '$WHO'" >&2; exit 2 ;;
esac

# The compute and accuracy writers write into qou's own test/results; carry
# them to QA_HOME when that is somewhere else.
if [ "$WHO" = compute ] || [ "$WHO" = accuracy ]; then
  [ -d test/results/compute-qa ] || { echo "qa-writer: $WHO wrote nothing under test/results/compute-qa" >&2; exit 1; }
  if [ "$(cd test/results && pwd -P)" != "$(cd "$HOME_ABS" && pwd -P)" ]; then
    mkdir -p "$HOME_ABS/compute-qa" && cp test/results/compute-qa/*.json "$HOME_ABS/compute-qa/"
  fi
fi
