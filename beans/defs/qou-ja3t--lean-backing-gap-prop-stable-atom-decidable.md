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
updated_at: 2026-12-07T21:00:00Z
---

Block `knots-particles-confinement/stable-atom-decidable`, Lean `QOU.BraidKnot.StableAtom.decidable` proves only `Nonempty (StableAtom R)` with `feasible := false` (vacuous). The narrative algorithm: (1) Hecke normal form by Gröbner-Shirshov reduction, (2) confinement level, (3) Gram matrix G(q), (4) check x >= 0 and G x >= 0.

Missing: a computable formalisation. Step 4 alone is a decidable predicate on finite data; steps 1-3 need a computable Hecke normal form and the confinement-level search. In classical Lean every Prop is decidable, so a `Decidable` instance is not the content; the content is computability (an algorithm with a termination proof), or a citation. Owner decision: formalise, cite, or re-kind. Dependents: stable-atom-properties, ilp-solution-count-unwrap.
