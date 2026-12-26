---
name: glossary-build
roles: [reader, collaborator, owner]
description: >
  qou overlay of the folio-assistant-core `glossary-build` skill: build the
  paper's `glossary.json` from the blocks' `defines` lists and check the
  defined-term markers. Holds only qou's commands and paths.
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Glossary Build (qou overlay)

**Follow the core skill first:**
[`folio-assistant-core/skills/library/cataloguing/glossary-build.md`](../../folio-assistant-core/skills/library/cataloguing/glossary-build.md)
(`skill_fetch("glossary-build")`).
It has the SKOS scheme, the curator page, the authoring contract and the five
validation rules. This file holds only what is qou's; where the two differ on
a qou rule, this file wins. Read `content/` in the core skill as `folio/`.

The paper half, with the LaTeX markers `\defterm` and `\refterm` and the
generated Lean synonyms, is the sci skill
[`paper-glossary-build`](../../folio-assistant-sci/skills/content/folio-paper-adapter/paper-glossary-build.md).
Whether every mathematical term has an entry, and every entry a Lean link, is
[`glossary-coverage`](glossary-coverage.md) and
`scripts/glossary-coverage-qa.py`.

## Commands in qou

Run them from the repository root. They replace the `cd content && …` forms;
qou has no `content/` directory.

| Command | Purpose |
|---|---|
| `bun run folio-assistant-core/scripts/build-glossary.ts folio/quantum-observable-universe` | Write `folio/quantum-observable-universe/glossary.json` and `glossary/paper-quantum-observable-universe.glossary.json` |
| the same with `--check` | Fail on a duplicate term or an out-of-date file |
| `bun run cat-harness-tools/pipeline/glossary-candidates.ts folio/quantum-observable-universe` | Propose an owner block for each term |
| `bun run cat-harness-tools/pipeline/apply-glossary-curation.ts folio/quantum-observable-universe [--write]` | Show, or write, the chosen `defines` entries |
| `bun run folio-assistant-core/scripts/codemod-refterm.ts <chapter-dir> [--write]` | Show, or write, the `:refterm[…]` markers |
| `bun run scripts/run-validate.ts folio/quantum-observable-universe` | Includes the five glossary-term rules |

Both glossary files are generated: after a merge conflict, rebuild them and
never merge them by hand. The Lean glossary is
`folio/quantum-observable-universe/lean/QOU/Core/Glossary.lean`.
