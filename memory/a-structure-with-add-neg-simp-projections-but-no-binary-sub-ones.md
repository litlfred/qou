---
$schema: folio-memory/v1
id: a-structure-with-add-neg-simp-projections-but-no-binary-sub-ones
label: trap
summary: "a structure with `add_*`/`neg_*` simp projections but NO binary-`sub` ones"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`QOU.MathlibExt.HeckeRankTwoMarkov.Hecke2` carries `@[simp]` projections for
`0`, `1`, `+`, unary `-`, `*` and `•` — and **none for binary `-`**. So after a
`map_sub` the goal `(σ - h • 1).const = -h` is stuck: `ext <;> simp [...]` leaves
`unsolved goals` with the subtraction sitting unreduced, and the error names the
*projection* goals, which reads like a missing `sigma`/`sigmaInv` unfolding
rather than a missing `Sub` lemma. (Measured 2026-09-12, `HeckeTowerWitness.lean`
`collapse_twGenInv`; it was the only error in the file.)

**Fix at the consumer: add `sub_eq_add_neg` to the `simp` set.** `Sub` comes from
`AddCommGroup`'s default `a + -b`, so that one rewrite routes the goal through
the `add_*`/`neg_*` projections that *do* exist:
`ext <;> simp [sigma, sigmaInv, sub_eq_add_neg]`.

Prefer this to adding `sub_const`/`sub_gen` upstream when the defining file is
already merged on `main` — the consumer-side fix touches one branch, the
upstream one re-opens a file other branches are importing.

**Generalisable check:** before debugging a stuck projection goal, list which
operations the structure actually has `@[simp]` lemmas for. An absent one is
invisible in the error message, which shows only the un-reduced term.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
