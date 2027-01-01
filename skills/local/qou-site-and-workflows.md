---
name: qou-site-and-workflows
description: "The gh-pages site and how it is published, what each GitHub workflow on qou actually does, what is on the gh-pages branch, and where the retired workflows went."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# QOU site and GitHub workflows

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## Current state (2026-12-22)

The site is live again. These workflows run on their own; the sections below
describe the state of 2026-09-27 and are kept for the reasoning only.

| workflow | when | what it does |
|---|---|---|
| `site-publish.yml` | hourly, if `main` moved | builds and publishes [the site](https://litlfred.github.io/qou/) |
| `paper-pdf.yml` | hourly, if a paper path changed | builds every paper and its chapter PDFs |
| `lean-docs-refresh.yml` | nightly, if Lean changed or modules are waiting | compiles what it can in 200 minutes, renders the compiled Lean pages into the Lean store the site reads, and returns the compiled files to the Lake cache (`scripts/lean-docs-refresh.ts`) |
| `readme-sync.yml` | after a Paper PDF run, if `main` moved | regenerates README.md between its `folio:*` markers and commits it to `main` (by hand: `bun run cat readme:sync --fetch`) |
| `publish-health.yml` | after each publish, and every three hours | opens an issue when a publish fails or lags |

`build.yml` last ran on 2026-06-30, and failed. Do not read the state of the
build from it.

## Build output (gh-pages) — 🛑 THE RENDERED SITE IS DEPRECATED, AND THIS SECTION DESCRIBED THREE WORKFLOWS THAT DO NOT EXIST

**Owner, 2026-09-27: *"depcecate/remove the githubpage"*.** The rendered
GitHub Pages site at `litlfred.github.io/qou/` is deprecated. The `gh-pages`
**branch is NOT removed** — it stays as a file store, and every
`github.com/.../blob/gh-pages/...` link in `README.md` keeps working. The
deprecation stops at the rendering.

**This section previously opened *"Three workflows deploy to the `gh-pages`
branch"* and tabulated `blueprint.yml`, `lean_ci.yml` and `publish.yml`. The
location attribution was stale — it reads as a list of files in THIS repo, and
none of the three is here. But 🛑 "absent" is the WRONG correction, and it has
now been made twice by two different sessions:**

| workflow | qou `.github/workflows/` | platform `.github/workflows/` | what it actually is |
|---|---|---|---|
| `publish.yml` | absent | **PRESENT** | **LIVE on dispatch** — qou reaches it from `.github/workflows/build.yml:27`, `uses: litlfred/folio-assistant/.github/workflows/publish.yml@37a36ce9296…` (pinned to `.folio-assistant-pin`) |
| `blueprint.yml` | absent | absent | a **TEMPLATE** at `cat-harness/templates/paper/github/workflows/blueprint.yml` — scaffolding for a new paper repo, runnable nowhere |
| `lean_ci.yml` | absent | absent | same: a template, runnable nowhere |

**So the heavy render is live, not gone**, and the `gh-pages` site is dormant
because nobody has **dispatched** `build.yml` since 2026-06-30 — not because its
producer disappeared. Two sessions in two days got this wrong in opposite
directions: 2026-09-26 reported all three ABSENT, corrected itself to *"they
MOVED — all three exist in the platform"* (bean `qou-w5av`), and 2026-09-27
repeated the original ABSENT claim without reading that bean. **Both
corrections were over-broad**: one of the three is live, two are templates.
The lesson is the one the detector-blindness taxonomy keeps recording — *measure
the right tree, and say which tree you measured.*

**Do NOT "clean up" `build.yml` or `paper-builder-image.yml` on the strength of
this.** `build.yml` is qou's only render entry point and is what produces the
paper PDFs that README's chapter table links; `paper-builder-image.yml` builds
the TeX image `build.yml` passes in as `builder_image:`, which the platform's
`publish.yml` consumes at three job sites while hardcoding it nowhere. Whether
the PDF output goes away at all is an owner decision, framed in `qou-w5av`.

### What actually runs on qou — measured, per workflow, not read off YAML

All **14** workflows are `workflow_dispatch`-only (owner directive 2026-06-30,
Actions billing). Run counts and last conclusions:

| workflow | runs | last conclusion | date |
|---|---:|---|---|
| `docs-site` | 5 | **success** | 2026-09-26 |
| `kg-vocabulary-gate` | 2 | failure | 2026-09-27 |
| `build` | 3531 | failure | **2026-06-30** |
| `lean-content-siblings` | 1216 | failure | **2026-06-30** |
| `witness-staleness` | 953 | failure | **2026-06-30** |
| `doc-gen4` *(now deprecated)* | 461 | failure | **2026-06-30** |
| `lean-axiom-guard` | **0** | never ran | — |
| `lp-dual-gate` | **0** | never ran | — |
| `probe-float64-gate` | **0** | never ran | — |
| `lean-orphan-gate` | **0** | never ran | — |
| `word-provenance-gate` | **0** | never ran | — |
| `lake-cache-refresh` | **0** | never ran | — |

Two facts worth internalising. **Four high-volume workflows last failed on the
same day**, 2026-06-30 — they were not merely switched to dispatch-only, their
final run *failed* and then the triggers were removed. And **six workflows have
never run at all**, among them `lp-dual-gate`, `probe-float64-gate`,
`word-provenance-gate` and `lean-axiom-guard`, which this document describes as
enforcement. A gate with zero runs is documentation, which is the same lesson
§"QA is agent-owned" records for `precision-gates.sh`.

**`docs-site` is the only workflow that has succeeded since 2026-06-30 — and
it has never published.** Its gh-pages write was gated `if: inputs.publish`
with `default: false`; `git ls-tree` on the branch head confirms **no `docs/`
directory has ever existed there**. That step is now removed and the workflow
uploads an artifact only.

**There is no STAGING pipeline on qou.** The word `STAGING` in `docs-site.yml`
names a local directory used for front-matter injection. The
`litlfred.github.io/folio-assistant/STAGING/<branch>/` previews that appear on
PR comments are the **platform** repo's, and that repo is push-triggered
because its billing is not in this state.

### What is on the branch, and how stale

`gh-pages` head is **2026-07-08** — *"deploy: update PDF with \pm error
formatting"*. Contents: `lean/` (~9,500 files), `drafts/` (~7,300),
`rust-api/` (783), `schema-docs/` (206), `python-api/` (20), `papers/` (14),
plus `qou.pdf`, `main.pdf`, `paper.html`, `visualizer.html`, `axiom-report.txt`,
`dependency-graph.svg`, `glossary.json` (the legacy `proof-objects.json` was
retired to the Recycle Bin on 2026-12-22 (fsh-guts `retired-legacy-indexes/`)).

🛑 **An earlier version of this paragraph said "every producer of every one of
those is absent or dead, so the snapshot cannot be refreshed". That is wrong.**
The paper-build half of it — `papers/`, `index.html`, the PDFs, `schema-docs/`,
`drafts/` — comes from the platform's `publish.yml`, which is **live and
callable today** via `build.yml`. The snapshot is stale because that workflow
has not been **dispatched** since 2026-06-30, which is a different fact with a
different remedy. The `lean/` subtree is the part whose producer really is gone
(`doc-gen4.yml`, now deprecated below). Treat the site as dormant-but-revivable,
not as an unrefreshable archive.

### Deprecated, and where it went

`doc-gen4.yml` is moved to
[`fsh-guts/deprecated/workflows/doc-gen4.yml`](../../fsh-guts/deprecated/workflows/doc-gen4.yml)
— its only job was `peaceiris/actions-gh-pages` into `gh-pages/lean`, and it has
not succeeded since 2026-06-30. **The `doc-gen4` Lake dependency is a different
thing and stays**: it is in `lake-manifest.json` and `scripts/lean-build-bg.sh`,
and is the Lean doc generator itself rather than a publishing workflow. Do not
conflate them.

**The rule for agents.** Do not write "published at `litlfred.github.io/qou/…`"
anywhere, and do not restore a `push:` trigger to make any of this automatic.
If a rendered artifact is genuinely wanted, that is a new decision about a new
pipeline, not a repair of this one.
