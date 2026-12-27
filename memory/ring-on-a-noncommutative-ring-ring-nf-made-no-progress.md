---
$schema: folio-memory/v1
id: ring-on-a-noncommutative-ring-ring-nf-made-no-progress
label: trap
summary: "`ring` on a NONCOMMUTATIVE ring: \"ring_nf made no progress\""
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`ring` needs `CommSemiring`. In a file over `{A} [Ring A] [Algebra R A]` it
fails on pure *associativity* rearrangements (`ρ * (y * x) = ρ * y * x`) with
`error: ring_nf made no progress on goal` — a message that reads like a
tactic-strength problem, not a typeclass one. `congr 1` before it does not
help; the residual goal is still noncommutative.

Fix, cheapest first: **explicit `mul_assoc` inside the `rw` chain**
(`rw [← mul_assoc, hcyc (ρ * y) x, mul_assoc]`), which also collapses a
`have … := by ring; rw [this]; congr 1; ring` block to one line. `noncomm_ring`
exists (`Mathlib.Tactic.NoncommRing`) for genuine ring-normalisation, but is
overkill when the only content is reassociation. Measured 2026-09-03,
`MagnusCurvatureCommutator.lean`: 3 `ring` errors → 8 lines deleted, 2 added,
EXIT 0, statements untouched.

Direction check for `rw [mul_assoc]` (`(a*b)*c = a*(b*c)`): it fires on the
FIRST `(a*b)*c` in goal-traversal order, then rewrites every occurrence of that
instantiated term. `ρ * (x*y)` does NOT match (first arg is not a `*`), so a
goal `tr (ρ*(x*y)) - … = tr (ρ*x*y) - …` closes with `← mul_assoc`, not
`mul_assoc`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
