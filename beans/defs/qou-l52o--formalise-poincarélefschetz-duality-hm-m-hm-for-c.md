---
# qou-l52o
$schema: bean/1.0.0
title: 'Formalise Poincaré–Lefschetz duality H²(M̄, ∂M̄) ≅ H₁(M̄) for compact orientable 3-manifolds (prop:poincare-lefschetz-borromean)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - apply-2026-12-11
created_at: 2026-12-11T20:15:20Z
updated_at: 2026-12-22T15:40:42Z
parent: qou-rtxm
---

prop:poincare-lefschetz-borromean (folio/quantum-observable-universe/mass-theory) was a conjecture with nothing open; owner card 2026-12-11 "Apply all" made it a proposition: H₁ of the Borromean exterior is computed in Lean (borromeanH1_equiv), and Poincaré–Lefschetz duality is cited (provedIn hatcher2002 Thm 3.43; lefschetz1926). The Lean takes the duality as the hypothesis structure PoincareLefschetzH2 on a stand-in group Hrel2, because Mathlib has no relative singular cohomology.

## Done when
Relative singular cohomology of a pair and Lefschetz duality for a compact orientable manifold with boundary are available (Mathlib or QOU library), H²(M̄, ∂M̄; ℤ) is the real group, and poincareLefschetz_borromean no longer takes PoincareLefschetzH2 as a hypothesis.

## 2026-12-22: claimed by thread "Fix the unit behind the linear spectral measure"
Size: needs relative singular cohomology of a pair and Lefschetz duality for compact orientable manifolds with boundary. Mathlib has neither (it has singular homology only through AlgebraicTopology.SingularSet, with no cup or cap product and no duality). The layer is estimated at several thousand lines. It stays claimed and is not started this session.
