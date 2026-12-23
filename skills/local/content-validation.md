---
name: content-validation
roles: [reader, collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `content-validation` skill:
  validate blocks for structure, constraints and LaTeX. Holds only qou's
  commands, its proof-sketch rule and examples of its block kinds.
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Content Validation (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/content-validation.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/content-validation.md)
(`skill_fetch("content-validation")`).
It has the five validation levels, when to validate, the block-kind and
statement-purity rules and the dependency checks. This file holds only what is
qou's; where the two differ on a qou rule, this file wins. Read `content/` in
the sci skill as `folio/`.

## Commands in qou

Run them from the repository root, after
[`scripts/setup-folio-assistant.sh`](../../scripts/setup-folio-assistant.sh)
has mounted the platform. qou has no `content/` directory and no
`bun run validate` shortcut.

```bash
# Schema, constraints and LaTeX AST. This entry point also loads qou's
# registry of values, its references and its chapter profiles, which the
# platform's own validate.ts does not know about.
bun run scripts/run-validate.ts folio/quantum-observable-universe

# TeX in one .md file, after every edit of that file
bun run folio-assistant-sci/pipeline/validate-tex.ts --file <block>.md

# Old lean.decl shape to lean.ref, first thing after a rebase or merge
bun run cat-harness-tools/pipeline/migrate-lean-refs.ts
```

| Sci skill | qou |
|---|---|
| `content/schema/types.ts`, `constraints.ts` | `cat-harness-tools/schemas/types.ts`, `constraints.ts`; a new constraint is a platform change |
| `content/schema/builders.ts` | `folio/schema/builders.ts` |
| the glossary index | the paper's `glossary.json`, with [`glossary-build`](glossary-build.md) |
| `scripts/lean-audit.ts`, `scripts/witness-audit.ts` | the same names under `folio-assistant-sci/scripts/` |

## A proof sketch is a proof block

Owner, 2026-12-18. This replaces the sci skill's "Proof sketch / strategy"
row, which puts both in a remark.

| Content | Where it goes | Fields |
|---|---|---|
| Proof sketch | a proof block `prf:<label>-sketch` with `sketch: true` (renders "Proof (sketch)") | `of: "thm:original"`, listed in `proofs[]` |
| Proof strategy (motivation, not an argument) | `rem:<label>-proof-strategy` | `interprets: "thm:original"` |

qou names two of the other companion remarks `rem:<label>-physical` (physical
interpretation) and `rem:<label>-classical-limit` (the sci skill's
limiting-case discussion).

## Block kinds, with qou examples

| Criterion | Kind | Example |
|---|---|---|
| Introduces new structure or axioms | `definition` | quantum-universe, categorical-connection |
| Follows from upstream definitions | `proposition` / `theorem` | spin-labels (a consequence of SU(2) emergence) |
| Something can be constructed from upstream | `theorem` (existence) | weight-decomposition-exists |
| Thin wrapper or synonym for a Mathlib type | `remark` (glossary) | rigid-monoidal-category |

**Gauge group.** qou's case of the sci rule on shared foundations: a block
that refers to `G`, `SU(2)` or the gauge group depends on
`thm:su2-emergence`, but through the nearest block in between (such as
`def:maximal-torus`), and does not list the theorem itself when it is already
reachable.
