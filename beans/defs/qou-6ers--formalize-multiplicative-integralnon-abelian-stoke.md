---
# qou-6ers
$schema: bean/1.0.0
title: Formalize multiplicative-integral/non-abelian Stokes for tm_transient_localisation
status: in-progress
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T18:18:35Z
updated_at: 2026-12-22T22:46:32Z
parent: qou-c8p8
---



## Round 58 Progress (lane-e667)
- **PR:** https://github.com/litlfred/qou/pull/8276 (`1909a7bd3bec6ebbdc594cc42f836c8a59fb6451`)
- **Module:** `QOU.Foundations.IsotypicBlockSpolyLaurentHolonomy` (`folio/quantum-observable-universe/lean/QOU/Foundations/IsotypicBlockSpolyLaurentHolonomy.lean`), wired into `QOU.lean`.
- **Theorem:** `flat_plaquette_holonomy_eq_one_and_gauge_invariant` — proves non-abelian multiplicative plaquette holonomy collapse `((hBot · hRight) · hTopInv) · hLeftInv = 1` under flat curvature `hBot · hRight = hLeft · hTop` and basepoint gauge conjugation invariance over a general non-commutative associative monoid `AssocMonoidCarrier G`, verified on `SU(2)` matrices at 80 dps in `isotypic-block-spoly-laurent-holonomy.witness.json`.
- **Status:** Kept at `in-progress` pending Merge Manager merge and full dependency verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-22 (thread "Complete the lifting and climax-volume results"): `MathlibExt/GridNonabelianStokes.lean` on branch `claude/project-thread-r08moh` proves the lattice form of non-abelian Stokes in any group, with no hypothesis: the holonomy around an m x n grid is the ordered product of the cell holonomies carried to the origin (`GridStokes.boundary_eq_surface`); flat cells give trivial boundary; in a commutative group it is the plain product (`boundary_eq_prod`). The earlier grid lemmas in YekutieliIntegration.lean cover only pure-gauge edges. Open: the continuum limit, still assumed in the class `NonAbelianStokes`. Not claimed; status unchanged.

_2026-12-22T22:46:32Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).
