# Preregistration addendum: a data-free law c(A) between the cell q₀² and the FCC packing

Date: 2026-12-04, after Part R (this directory) and before any code for this addendum.
Asked by Carl ("are we missing polytope / q-tetrahedra packing … the packing is in the electrical network / graph q^k tower").
**Not blind:** both end points (c(3) ≈ q₀², heavy ≈ 0.81–0.85) were seen in Part R. The packing sequence
and both laws are fixed here, from geometry only; no nuclear number enters them.

## Fixed packing sequence (decided now, before scoring)

Site-centred FCC ball: FCC lattice sites (integer (x,y,z), x+y+z even, nearest-neighbour vector length √2) sorted by
squared distance from the origin, ties broken lexicographically; cluster(A) = first A sites. A site is **bulk** if all
12 nearest neighbours are in the cluster. φ(A) = bulk sites / A. (Literature: surface/bulk by coordination as in
Maridi 2025, arXiv:2509.13750; contact graphs, Bezdek–Reid, arXiv:1210.5756.)

## Two laws, R(A) = c(A)·λ̄_π·A^{1/3}

* **L1 (signed bulk / unsigned surface):** c(A) = q₀^{2(1 − 2φ(A))}. Surface cells carry the unsigned two-step factor q₀²;
  bulk cells, closed on all sides, carry q₀⁻². End points q₀² (φ = 0) and q₀⁻² = 0.812 (φ = 1).
* **L2 (packed core plus one-cell skin):** R(A) = λ̄_π·(c_fcc·A^{1/3} + (q₀² − c_fcc)), i.e. FCC packing volume plus a constant
  skin fixed by one nucleon cell R(1) = q₀²λ̄_π. c_fcc = (3/(4π√2))^{1/3}·(3/2) = 0.82900.

Both are scored with the production shapes on the 8 mirror pairs (ΔE_C vs AME split) and, for the α touching radius
R(A_d) + R(4), on the six heavy emitters at Q_AME (WKB dex at S = 1). Comparison only.

## Predictions

* **C0 (end point check):** |c_fcc / q₀⁻² − 1| = 2.1 %; reported, and L1's heavy end point is q₀⁻², not c_fcc.
* **C1:** L1's φ(A) stays below 0.5 up to A = 238, so L1 cannot reach the heavy end point; L1 heavy WKB is worse than −1.5 dex on every emitter (fails).
* **C2:** L2 mirror median |ΔE_C error| is below the c = q₀² production median (13.0 % on these 8 pairs).
* **C3:** L2 heavy WKB |dex| ≤ 1.0 on all six heavy emitters.
