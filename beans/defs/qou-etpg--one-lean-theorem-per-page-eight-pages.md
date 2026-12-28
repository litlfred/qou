---
# qou-etpg
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eight pages (Haar energy budget for every q > 0, enstrophy bounds, vacuum moments, half twist, twisted Dolbeault)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T02:45:00Z
updated_at: 2026-12-28T02:45:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21145. Pages haar-energy-budget-q-laplacian, enstrophy-step-bounds, enstrophy-band-and-tail, photon-mode-norm, photon-gauge-blind-readout, matrix-block-higman-norm, generation-twist-trace, twisted-dolbeault-square.

## Done when
- [x] Each page has one Lean theorem that states all of its items. Part (d) of the Haar energy budget is proved for every q > 0, q ≠ 1, not only for q the inverse of a square.
- [ ] Second reading (signed 2026-12-28 at 27c15f836c); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 27c15f836c. Signed, no clause. The eight theorems were compared with their pages item by item, down to the definitions, and compile from source, `HeckeH3Model` included, and so do the files that import a changed file; axioms at most propext, Classical.choice, Quot.sound.

- **Haar energy budget, (d).** `fieldPlus_compactStar` is the relation X₊(x*) = −T((X₋x)*) of the written proof. It gives X₊u = −q⁻²(X₋u)* and with it the sign for every q > 0, q ≠ 1. The old hypothesis, q the inverse of a square, is gone.
- **Enstrophy step bounds.** No step divides, so an ordered commutative ring is enough; the four older theorems keep their statements.
- **Photon gauge, item 1.** The universal property is the right reading of "in H₃(R, q)". The algebra given by the generators and relations lives in the universe of R, so testing against that universe is no restriction. The hypothesis is used once, for the map to the regular representation.

2026-12-28: merged, PR #21153.
