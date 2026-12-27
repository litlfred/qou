---
# qou-963q
$schema: bean/1.0.0
title: Define the jet-tower mass invariants (a_k(beta), Delta^(n)(rho), the unified knot-mass formula and its coefficients) in Lean
status: todo
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-14T23:39:19Z
parent: qou-rtxm
targets:
    - 'conj:jet-tower-uniform-delta-max'
    - 'conj:knot-mass-formula-unified'
    - 'conj:mass-tower-coefficient-stratification'
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the Lean of these conjectures stored the claimed formula or bound as a structure or class field over free data, so it proved nothing; the empty encodings are in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/`. The conjectures stay.

Blocks (mass-theory): `conj:jet-convergence-classical-limit`, `conj:jet-tower-uniform-delta-max`, `conj:knot-mass-formula-unified`, `conj:mass-tower-coefficient-stratification` (open-work work item qou-g1do), `conj:mass-coefficient-shadow-price` (open-work work item qou-3f2n).

Missing objects: the per-level jet invariant a_k(beta) and its limit a_infinity(beta); the per-level binding contribution Delta^(n)(rho) of the brane tower (the library class BraidKnot.JetTowerUniformDeltaMax takes it as free data and has toy instances); the unified knot-mass formula with its Frobenius corrections; the mass-tower coefficients and their strata; the LP dual u*_lambda with C_lambda S_lambda.

Done when: each conjecture is a named Prop on defined objects.
