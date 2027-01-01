---
name: proof-integration-watcher
roles: [reader, collaborator, owner]
user_invocable: true
inherits: local/integration-watcher
watch_arg: proof
description: >
  qou overlay of the folio-assistant-sci `proof-integration-watcher` skill:
  run the proof QA suite on every narrative-proof or Lean-proof change on main
  and on open pull requests. Holds only qou's extra gates, thresholds measured
  here and the post-publication check.
allowed-tools: Read Edit Write Bash Grep Glob Agent Monitor Skill
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Proof Integration Watcher (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/proof-integration-watcher.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/proof-integration-watcher.md)
(`skill_fetch("proof-integration-watcher")`).
It has the lifecycle, the skill table, the criteria, the findings table and
the reviewer prompts. This file holds only what is qou's; where the two differ
on a qou rule, this file wins. Read `content/` in the sci skill as `folio/`.

It is a concrete instance of [`integration-watcher`](integration-watcher.md).

## qou's extra gates

| Skill or command | When |
|---|---|
| `proof-pullback-audit` | `.lean` proofs changed (`--changed`: can they be pulled back or made simpler) |
| `lean-mathlib-qa-audit` | `.lean` proofs changed (`--changed`: could they reuse Mathlib, or should they go upstream) |
| [`lean-build-hygiene`](lean-build-hygiene.md) | `.lean` changed: `nice -n 15 python3 scripts/lean-best-practices-lint.py --diff` (`BP001`–`BP009` zero errors, zero `QOU.*` leaks in community `lean_lib` cones) |
| `proof-no-decide-masking` | qou flags non-trivial goals closed via `decide`, not only `native_decide` |
| `lean-vacuity-axiom-audit` | `nice -n 15 bun run folio/pipeline/lean-vacuity-axiom-audit.ts` reports no regression against `main` |

The citation rule for a `sorry` is [`qou-lean-rules`](qou-lean-rules.md) §1
(`-- Ref:` immediately above it; `[manuscript]` if there is no published
source), and the conditional-class rule is §3b-cond there.

## Naked conjectures: how qou resolves `lean.ref`

- Resolve `lean.ref` by walking namespaces in the library tree
  (`qou:QOU.<Module>.<ClassName>`), not by looking for a sibling `.lean`.
  The sibling-only test over-counted by about 37% on this paper (32
  naked-conjecture flags reduced to 19), and a `lean/`-only path misclassified
  about 16 wired blocks as naked (2026-05-18, rounds 2 and 3).
- `folio/pipeline/block-manifest-audit.ts` checks the manifest shape only; the
  watcher does the namespace walk.
- Imports come first and the module documentation `/-! … -/` after them:
  Lean 4.24 and later refuse the other order (learned on #714).

## Post-publication QA

- [ ] Post-publication QA: every result block on `main` is proved
      (explanatory narrative proof plus consistent, non-vacuous Lean), a
      `conj:` with tracking beans, or cited to an external paper; each block
      that is none of the three becomes a bean
      ([`qou-content-architecture`](qou-content-architecture.md) §3, owner
      2026-12-07)

The rubric's source is
[`2026-06-07-google-paper-qa-rubrics-and-tooling.md`](../../docs/audits/2026-06-07-google-paper-qa-rubrics-and-tooling.md).
