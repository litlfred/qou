---
# qou-chgn
$schema: bean/1.0.0
title: "The singular Euler characteristic of a compact Riemann surface is 2 - 2g, g the dimension of the holomorphic differentials; the genus-4 proposition without Hurwitz as a hypothesis"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T17:20:00Z
updated_at: 2026-12-27T17:20:00Z
---

`prop:genus-maximal-descent` takes chi = 2(1 - g) and Hurwitz's inequality as hypotheses in Lean, and cites Hurwitz. `RiemannSurfaceField.card_biholo_le` proves the inequality for g = dim H^0(K). Missing: chi(X) = 2 - 2g for this g, in singular homology.

Route, with no triangulation: a nonconstant meromorphic f : X -> S^2 of degree n. Cover S^2 by finitely many sets S^2 ∩ C, C an open convex cone that misses 0, such that each branch value lies in one of them only. Every nonempty finite intersection is contractible and its preimage is a finite union of discs. Mayer-Vietoris induction (as in `MathlibExt.FibreEuler`) gives chi(X) = 2n - sum (e - 1), and Riemann-Hurwitz for the function field gives 2 - 2g.

Related, not the same: qou-ch2g (V - E + F of a triangulation, thread "Prove Radó triangulation in Lean").

## Done when
- [ ] Lean: chi(X) = 2 - 2 genus X for every compact Riemann surface, any Artinian coefficient ring.
- [ ] Lean: chi(X) = -6 gives genus 4 and at most 252 biholomorphic maps, with no hypothesis on Hurwitz.
- [ ] Pages: `prop:genus-maximal-descent` and its proof.
- [ ] Second reading; owner card.
