---
# qou-ja3t
$schema: bean/1.0.0
title: 'Lean backing gap: prop:stable-atom-decidable'
status: todo
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-14T23:38:56Z
parent: qou-j79y
---

Block `knots-particles-confinement/stable-atom-decidable`, Lean `QOU.BraidKnot.StableAtom.decidable` proves only `Nonempty (StableAtom R)` with `feasible := false` (vacuous). The narrative algorithm: (1) Hecke normal form by Gröbner-Shirshov reduction, (2) confinement level, (3) Gram matrix G(q), (4) check x >= 0 and G x >= 0.

Missing: a computable formalisation. Step 4 alone is a decidable predicate on finite data; steps 1-3 need a computable Hecke normal form and the confinement-level search. In classical Lean every Prop is decidable, so a `Decidable` instance is not the content; the content is computability (an algorithm with a termination proof), or a citation. Owner decision: formalise, cite, or re-kind. Dependents: stable-atom-properties, ilp-solution-count-unwrap.

## Update (2026-12-07): steps 2-4 backed; narrowed to step 1 and the Wedderburn data

Owner ruling 2026-12-07: keep the statement, fund decidability with content. On branch `claude/lean-atom-knot-stable-1207`, `knots-particles-confinement/stable-atom-decidable.lean` gives a computable `decideStable : Bool` (runs under #eval over Q) built from the normal-form coefficient vector and the computed confinement level, with `StabilityDatum.decideStable_iff : decideStable D = true <-> Stable D` and the constructive instance `decidablePredStable`. The confinement level is computed and proved least (`isLeast_levelValue`) and bounded by the number of distinct positive energies (`levelValue_le_card`). Hypothesis stated: R is a linearly ordered commutative ring with a floor.

Still missing (why this stays open): (1) step 1 in Lean, a computable Hecke normal form (Bokut-Shiao completion, Bergman diamond lemma; cited bergman1978, bokut2001); (2) computing from H_n(q) the change of basis to the primitive Wedderburn-block operators, their energies E(lambda, q) and the Frobenius Gram matrix G(q), which enter `StabilityDatum` as data.
