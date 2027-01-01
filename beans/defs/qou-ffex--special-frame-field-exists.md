---
# qou-ffex
$schema: bean/1.0.0
title: 'Every cusped hyperbolic 3-manifold has a special singular frame field'
status: completed
type: task
created_at: 2026-12-27T21:04:00Z
updated_at: 2026-12-27T23:21:51Z
parent: qou-rtxm
---

Issue #21008, with the plan of the proof. Follow-on of qou-f8cs. IsChernSimons is a relation; that some value exists is not proved.

To do:
1. General position: an equivariant map from H^3 to R^4 moved off 0.
2. The model in the cusp, with one curve dual to the sign character of the peripheral group.
3. The frame field, and the integrability of its density.
4. The figure-eight complement, and the pages.

2026-12-27: item 1 PROVED (QOU/Transcendental/HyperbolicVolume/Neumann/Existence: exists_avoid_zero, exists_equivariant_step, exists_equivariant_ne_zero), branch claude/chern-simons-existence-2026-12-27.

Plan for the rest. Write s(p) = linearFrame(p) k(p), k in SU(2), as a vector of C^2. Exact equivariance is k(gp) = c(g,p) k(p) with the cocycle c(g,p) = linearFrame(gp)^-1 g linearFrame(p) in SU(2), so exists_equivariant_ne_zero gives k on the compact part, because 3 < 4.
Cusp at infinity, after conjugation: the stabiliser is a lattice L of translations b with signs chi(b). If chi = 1 use the linear frame. If not, take a linear map l: C -> R with l(L) = Z and chi(b) = (-1)^l(b), and a smooth decreasing function phi(t) from 2 to 0 with phi(t0) = 1, phi'(t0) < 0. Put w = 1 - phi(t) exp(2 pi i l). The field is linearFrame Q rotation(u) with u^2 = w/|w| and Q constant with first vector along ker l. Its only singular curve in the cusp is l in Z, t = t0, with index 1 (choose the direction of the curve for the sign). Where phi = 0 it is linearFrame Q, and higher up Q goes to 1 along a path in SU(2) that depends on t only. Where phi = 2 the exact lift is u = i exp(pi i l) sqrt(1 - exp(-2 pi i l)/phi) / norm, with u(l + 1) = -u, so it is exactly equivariant. Below that, multiply by a cut-off in t and extend by 0 to get the section r that exists_equivariant_ne_zero needs.
Facts needed about the cusps: disjoint horoballs, stabiliser = parabolics, rank 2 (see DeepHoroball, AxisStabilizer, CompactCusps).

2026-12-27: proved in Lean with no hypothesis left. exists_isChernSimons (every discrete torsion-free subgroup of SL(2,C) of finite covolume), Surgery.exists_isChernSimons, figureEight_exists_chernSimons. Pages: def:special-singular-frame-field, thm:chern-simons-exists with proof. Branch claude/chern-simons-existence-2026-12-27, head 3c84951402, issue #21008. All checks pass; waits for the owner's card and for PR #21004.

2026-12-27: PR #21047, approved by litlfred 22:43:45Z, in the merge queue at e4e14f4d16.

Merged as PR 21047 (merge commit a106f1eefe, 2026-12-27 23:17Z). Issue 21008 closed.
