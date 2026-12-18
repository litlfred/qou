---
name: build-pdf
roles: [collaborator, owner]
user_invocable: true
description: >
  qou overlay of the folio-assistant-sci `build-pdf` skill: build qou's
  PDF locally (monolithic plus split per-chapter PDFs) and verify it is
  clean. Holds only qou's paths, builder image and measured numbers; the
  steps and the verify gate are in the sci skill.
allowed-tools: Bash AskUserQuestion run_command
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# /build-pdf (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/build-pdf.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/build-pdf.md)
(`skill_fetch("build-pdf")`). It has the steps, the prerequisites, the
`./` in `--preload`, the verify gate (step 4: a file is not a pass),
preflight false positives and how to deliver the PDF. This file holds only
what is qou's. Where the two differ, the sci skill wins (bean qou-feso Q3,
2026-12-07).

## qou's inputs to the sci steps

| sci input | qou value |
|---|---|
| `PAPER` | `folio/quantum-observable-universe/` — the paper manifest is `folio/quantum-observable-universe/quantum-observable-universe.ts` (qou's papers live under `folio/`, not `content/`) |
| platform checkout | `scripts/setup-folio-assistant.sh` puts it in place; run it first in a fresh sandbox |
| notation preamble | `folio/quantum-observable-universe/latex/notation-preamble.tex`, appended after the sci paper template (see `latex-build-cache`) |
| `BUILDER_IMAGE` | `ghcr.io/litlfred/qou-paper-builder:latest` |
| artifact branch URL | `https://github.com/litlfred/qou/raw/<branch>/main.pdf` |

CI auto-triggers are disabled repo-wide, so the local build is the
verification (see [`qou-merge-workflow`](qou-merge-workflow.md),
"NEVER merge to main without `/prepare-merge`", Phase-4 verification gate).

## qou's measured numbers (for reading the verify gate)

- **Expected `Redefining Unicode character` warnings: 14.** They are the
  intentional `\unimathsafe{…}` overrides; verified that zero characters are
  declared twice in `main.tex`.
- **First pass vs final pass:** a first-pass log once read "177 citations /
  2672 hyper refs" against true final-pass values of 23 / 48.
- `main.pdf` is gitignored (`*.pdf`) and about 7 MB.

## Related (qou)

- [`latex-build-cache`](latex-build-cache.md) — qou's overlay of the sci
  skill: what is and isn't worth caching here, and the feature build.
- [`markdown-render-check`](markdown-render-check.md) §2b — the two
  build-fatal authoring classes, and the criterion that catches them.
