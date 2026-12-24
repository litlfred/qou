---
name: chapter-analysis
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `chapter-analysis` skill: analyse
  one chapter and formalise it in Lean 4. Holds only qou's glossary and Lean
  paths, its Lean rules and the shape of its q-deformed operators.
allowed-tools: Read Write Edit Bash Grep Glob
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Chapter Analysis & Formalization (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/chapter-analysis.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/chapter-analysis.md)
(`skill_fetch("chapter-analysis")`).
It has the eight chunks, the style guidelines, the Mathlib import table and
the checklist. This file holds only what is qou's; where the two differ on a
qou rule, this file wins. Read `content/` in the sci skill as `folio/`.

## Where things are in qou

| Sci skill | qou |
|---|---|
| the chapter's `.tex` file | none: the `.ts` + `.md` + `.lean` blocks under `folio/quantum-observable-universe/<chapter>/` are the source, and LaTeX is only rendered from them |
| `lean/<Paper>/<Chapter>.lean` | `folio/quantum-observable-universe/lean/QOU/` |
| `lean/<Paper>/Glossary.lean` | `folio/quantum-observable-universe/lean/QOU/Core/Glossary.lean` |
| `glossary.json`, edited by hand (Chunk 7 and the last checklist item) | `folio/quantum-observable-universe/glossary.json`, which is **built** from the blocks' `defines: [...]`: add the term to the block that introduces it and rebuild with [`glossary-build`](glossary-build.md) |
| `lake build` | the targeted build of [`lean-build-hygiene`](lean-build-hygiene.md) |

## qou's rules for Chunks 3 to 6

[`qou-lean-rules`](qou-lean-rules.md) wins over the sci examples:

- Work over a commutative ring first. `M → ℝ` and `noncomputable def` are for
  the transcendental boundary only.
- An assumed condition is a real `Prop`, never `True`.
- A Lean change is a math change, so ask the owner before its pull request
  ([`ask-owner-before-changing`](ask-owner-before-changing.md)).

The geometric structures of Chunk 4 are CR manifold data, instanton
connections and substrate parameters. Terms that a first pass over them tends
to miss in the glossary: "Levi form", "Webster metric", "Reeb vector field".

The parameter of Chunk 5 is q, and the shared shape of the q-deformed
operators is

`q⁻¹ · (classical) + (1 − q⁻¹) · (Reeb correction)`,

so the limiting-case theorems of Chunk 6 say that `q = 1` gives back the
classical operator.
