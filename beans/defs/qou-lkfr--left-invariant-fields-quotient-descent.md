---
# qou-lkfr
$schema: bean/1.0.0
title: "Left-invariant fields on Gamma\\PSL2(R): descent to the quotient and the Lie-algebra formulas"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T06:55:19Z
updated_at: 2026-12-27T07:11:42Z
parent: qou-5vkl
---

`prop:reeb-beltrami-regular-flow` takes two standard facts as hypotheses ("cited inputs"): left-invariant data descend to the quotient, and the operators of (M, g_s) on left-invariant fields are given by the Lie-algebra formulas (with 2 div Def = -(Delta_H - 2 Ric) cited to Ebin and Marsden).

Plan:
1. Koszul uniqueness for a torsion-free metric connection, and transfer along a map of a Lie algebra into the vector fields (any commutative ring with 2 a unit).
2. Vector calculus on a parallelised three-manifold with structure group sl2, over the ring A of functions: connection, curvature, curl, div; Weitzenboeck and 2 div Def on all fields; restriction to constant fields.
3. The derivations F -> (m -> F'(m)(m x)) of smooth functions on an open set of a Banach algebra: bracket relation, and descent to functions invariant under a set of units acting from the left. For M_2(R), det > 0, units Gamma and the scalars this is the function ring of Gamma\\PSL2(R).

## Done when

- Lean without `sorry`; statement and proof page changed.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Issue #20487. Proved in Lean on ref a1e600a917 (patch in project files, round5/left-invariant): `MathlibExt/KoszulTransfer`, `QOU/Core/Sl2FrameCalculus`, `QOU/Transcendental/FluidDynamics/RightFields/*`. Waits for the second reader.
