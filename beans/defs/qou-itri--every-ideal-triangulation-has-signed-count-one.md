---
# qou-itri
$schema: bean/1.0.0
title: 'Every ideal triangulation of a cusped hyperbolic 3-manifold has signed count one, so its signed volume is Vol(M)'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-27T02:20:00Z
updated_at: 2026-12-27T02:35:46Z
parent: qou-pcit
---

Follow-up to qou-6cbt. `prop:thurston-volume-additivity` still cites francaviglia2003 (section 2) and neumann-zagier1985 for one step: the signed sum of `D(z_i)` over ANY topological ideal triangulation is `Vol(M)`. Claimed by "Prove cited information and knot results in Lean".

On main: `CuspSystem.sum_iVol_eq_volume` gives the sum when the straightened cycle covers some set of positive volume once, counted with sign (hypothesis `h1`). Missing: `h1` for the cycle of a topological ideal triangulation, that is a triangulated space without its vertices that is homeomorphic to `M`.

Not claimed: existence of a geometric ideal triangulation (open in general) and the Cao-Meyerhoff minimum.

## Route

The straightened map of the universal cover and the lift of the homeomorphism are both equivariant maps into H³, which is convex, so they are homotopic along geodesics. The local degree at a point does not change if the homotopy stays away from that point near the ends. Near a cusp both maps lie in a horoball. The homeomorphism has local degree ±1.

## Done when
- [x] The theorem compiles without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statement against the source and signs here.
