---
name: content-block-review
roles: [collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `content-block-review` skill:
  review content blocks for structure, Lean rules, cross-references, status
  and naming. Holds only the checks and severities qou adds: the three-way
  result status, the model rules and the `QOU.*` namespace.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Content Block Review (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/content-block-review.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/content-block-review.md)
(`skill_fetch("content-block-review")`).
It has the checks §1 to §9, the procedure and the report format. This file
holds only what is qou's; where the two differ on a qou rule, this file wins.
Read `content/` in the sci skill as `folio/`.

## Severities and rules qou changes

| Check in the sci skill | qou |
|---|---|
| `.lean` sibling exists for `theorem`/`lemma`/`proposition`/`corollary` | **error** unless the block is cited: a proved result has a narrative proof and a consistent, non-vacuous Lean proof ([`qou-content-architecture`](qou-content-architecture.md) §3) |
| Labels in `uses[]` resolve to existing blocks | **error**: dangling cross-references break the dependency graph |
| Declaration lives under the paper's namespace | the namespace is `QOU.*` |
| Naming convention | [`qou-notation`](qou-notation.md) has the table |

## Result status and model rules (owner, 2026-12-07)

| Check | Severity | Rule |
|-------|----------|------|
| Each result block is exactly one of: proved (narrative statement + explanatory narrative proof + consistent, non-vacuous Lean), a `conj:` with tracking beans, or cited to an external paper | **error** | [`qou-content-architecture`](qou-content-architecture.md) §3; applies at authoring, review and post-publication QA |
| The narrative proof explains why the result holds and ties the steps together; it is not a list copied from Lean | **warning** | [`proof-narrative-lean-equivalence`](proof-narrative-lean-equivalence.md) |
| No measured or empirical value in a statement, a narrative proof or a Lean proof | **error** | `req:content-lifecycle#no-measured-values-in-proofs` |
| Counts and weights are quantum dimensions; vertex operators, 6j symbols and braid words keep their order | **error** | [`qou-model-rulings`](qou-model-rulings.md) §Quantum dimensions |
| A finding filed as a bean lists the reviewed block's label in `targets:`, so it shows in that block's 🐞 Bugs tab | **error** | platform `todo-manager` §"A work item about a content block names it in `targets:`" (owner, 2026-12-27) |
| No history of the paper's own construction (old wording, superseded readings) in the block or its `authorNotes` | **warning** | [`qou-content-architecture`](qou-content-architecture.md) §4d; retire to fsh-guts |

## Glossary

The sci checks on glossary blocks apply to qou's glossary chapter (Ch 8). The
build pass is [`glossary-build`](glossary-build.md).
