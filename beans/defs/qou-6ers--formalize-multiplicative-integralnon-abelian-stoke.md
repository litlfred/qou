---
# qou-6ers
$schema: bean/1.0.0
title: Formalize multiplicative-integral/non-abelian Stokes for tm_transient_localisation
status: todo
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T18:18:35Z
updated_at: 2026-11-29T10:26:15Z
parent: qou-c8p8
---



## Round 58 Progress (lane-e667)
- **PR:** https://github.com/litlfred/qou/pull/8276 (`1909a7bd3bec6ebbdc594cc42f836c8a59fb6451`)
- **Module:** `QOU.Foundations.IsotypicBlockSpolyLaurentHolonomy` (`folio/quantum-observable-universe/lean/QOU/Foundations/IsotypicBlockSpolyLaurentHolonomy.lean`), wired into `QOU.lean`.
- **Theorem:** `flat_plaquette_holonomy_eq_one_and_gauge_invariant` — proves non-abelian multiplicative plaquette holonomy collapse `((hBot · hRight) · hTopInv) · hLeftInv = 1` under flat curvature `hBot · hRight = hLeft · hTop` and basepoint gauge conjugation invariance over a general non-commutative associative monoid `AssocMonoidCarrier G`, verified on `SU(2)` matrices at 80 dps in `isotypic-block-spoly-laurent-holonomy.witness.json`.
- **Status:** Kept at `in-progress` pending Merge Manager merge and full dependency verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
