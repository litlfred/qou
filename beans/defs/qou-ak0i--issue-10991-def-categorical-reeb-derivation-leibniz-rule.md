---
# qou-ak0i
$schema: bean/1.0.0
title: 'Issue #10991: def:categorical-reeb-derivation: Leibniz rule plus periodicity forces the aether to be zero'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-04T18:30:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10991 (no bean was named in it).
Merged PRs that reference it: #10996.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

`def:categorical-reeb-derivation` (`folio/quantum-observable-universe/quantum-observable-universes/categorical-reeb-derivation.md`) asks for a morphism ξ_q : A → A that is both

1. a derivation: ξ ∘ μ = μ ∘ (ξ ⊗ id + id ⊗ ξ), and
2. periodic: ξ^{Ω_q} = id_A for a smallest positive integer Ω_q.

Together these force A = 0. Evaluate the Leibniz rule on 1·1: ξ(1) = ξ(1) + ξ(1), so ξ(1) = 0 (additive cancellation only, no division). Then ξ^{Ω}(1) = 0 for every Ω ≥ 1, while periodicity says ξ^{Ω}(1) = 1. So 1 = 0.

Evidence:
- Pinpoint: the definition block, items "Derivation property" and the period sentence.
- The paper's own example, `ex:categorical-reeb-derivation-su2`, gives ξ(α) = iα etc. on O(SU(2)). There ξ(ᾱα) = 0, so no power of ξ is the identity. What is periodic in that example is the flow exp(tξ), not ξ.
- The Lean sibling `categorical-reeb-derivation.lean` omits the Leibniz field, so it compiles; the narrative states both.
- Lean proof of the obstruction over any commutative ring: `QOU/Core/ReebFlowPeriodicity.lean`, `periodic_derivation_forces_one_eq_zero` (PR to follow).

Constraint on the fix: writing the flow as exp(tξ) needs divided powers ξⁿ/n!, which a generic commutative ring R does not have. A division-free option is to make the periodic object the time-one step, an algebra automorphism φ with φ^Ω = 1, with ξ := φ − id satisfying the twisted Leibniz rule. Which fix to adopt is an owner decision.

Downstream blocks citing the definition are listed in the PR.


[... truncated; see the issue]

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Settled: def:categorical-reeb-derivation is repaired on main (categorical-reeb-derivation.md now defines xi as a difference phi_u - id and states the Leibniz+periodicity obstruction, l.8 and l.20); Lean proof that a periodic Leibniz derivation forces the zero algebra merged in #10996.
