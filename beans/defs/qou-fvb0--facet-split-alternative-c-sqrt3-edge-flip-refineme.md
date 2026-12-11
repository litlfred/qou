---
# qou-fvb0
$schema: bean/1.0.0
title: 'Facet split alternative C: sqrt3 edge-flip refinement, prove the positive q range'
status: completed
type: task
created_at: 2026-12-03T22:18:15Z
updated_at: 2026-12-04T01:25:00Z
---

Alternative kept open by owner ruling 2026-12-03 (option A adopted for now). C: after splitting all four facets of the chiral q-tetrahedron at the q-barycentre, flip the six old edges across the hinges (sqrt3-subdivision). Measured only (60-digit probe, computations/probes/facet-subdivision/sqrt3_tet_probe.out.txt): all cotangent weights positive at q=1 and q=1.1, four negative edges at q=2 (centroid fails at q=4). Energy is not conserved: flipping lowers it by a fixed multiple of the squared kink across each hinge (2/7 at q=1). Open: find and prove the exact q interval where every flipped weight stays positive; state the energy-loss identity as a Lean lemma. No empirical input in the proof. PR #11122.

## 2026-12-04 update (issue #11170, PR #11171)
Measured at 60 digits and identified (not derived): lowest weight of the flipped mesh at the q-barycentre is
(q+1)(1−h)/(2q√s), h = q − q⁻¹, s = q+1+q⁻¹ (mirrored for q<1); all weights positive exactly for |h| < 1, i.e.
1/φ < q < φ (threshold = golden ratio to 40 digits). Centroid threshold 1+√3. Still open: Lean derivation of w_min
and the energy-loss identity. Probe computations/probes/facet-q-spiral/sqrt3_threshold_probe.py.

## 2026-12-04 correction (issue #11170): the |h| < 1 window above is WRONG
The 2026-12-04 update above is withdrawn. sqrt3_tet_probe.py (PR #11122) swapped the two leg weights of each sqrt3
triangle, so the threshold probe measured a mislabelled sum; the "four negative edges at q=2" in the body is wrong too.
Exact (sympy, computations/probes/facet-q-spiral/sqrt3_exact_weights.py): every flipped weight at the q-barycentre is
r^-1 * {1, q^±1, q^±2}, r = sqrt(q+1+1/q), so the mesh is positive (intrinsically Delaunay) for EVERY q > 0.
Centroid window (measured): (sqrt3-1)/2 < q < 1+sqrt3. Probe fixed in place. Still open: Lean proof of the monomial
weights, and the energy-loss identity. Stays in-progress.
Lean done 2026-12-04: MathlibExt/Electrical/FacetSqrt3Flip.lean, all 18 weights + all_weights_pos, sorry-free
(lean-direct exit 0), classical orthocentre facts as cited input. Only the energy-loss identity remains open.
Energy-loss identity done 2026-12-04: Lean MathlibExt/Electrical/FacetSqrt3FlipEnergy.lean. E_coarse - E_flip =
lambda*(phi1+phi2-phi0-phi3)^2, lambda = 2/(s^2-2), s = q+1+1/q (2/7 at q=1). Both open items closed; completed.
