# Pre-registration: massive graph Laplacian as the nucleon charge cloud (Coulomb cell c)

**Date:** 2026-12-03 · **Thread:** "Search literature on pion, EM falloff, Reeb flow" · written before the probe.
**Report this builds on:** `/mnt/project-files/pion-em-reeb-lit/report.md` §1, §5.

## Exact fact (already checked, exact rationals)

The pion letter σ² (Hopf class, current meson word) has eigenvalues q^{±2}, so tr σ² = q² + q⁻² = 2 + h²
(h = q − q⁻¹) and det σ² = 1. A 1-D lattice Yukawa Green function λ^{−|n|} solves
G(n+1) + G(n−1) − (2 + m²) G(n) = 0 for n ≠ 0 iff λ + λ⁻¹ = 2 + m². So σ² is the 1-D massive lattice Laplacian
with m² = h², decaying by 2 ln q per step.

## Hypothesis Y (a reading, Conditional; nothing here is Derived)

1. A nucleon's charge cloud is the Green function of the massive Laplacian L + m² on the FCC nucleus
   lattice (nearest-neighbour hopping 1 per bond, nn distance d), the packing used in `watson_cserti_fcc_greens_coulomb_probe.py`
   and PR #10975 §E8.
2. Its decay length is the pion range: 1/κ bonds = λ̄_π / s, with s = 1 (one-pion Yukawa range) or s = 2
   (the two-pion tail of the EM form factor; literature context only). So d = s⁻¹ κ λ̄_π.
3. One Wigner–Seitz sphere per nucleon: R = ρ_FCC d A^{1/3}, ρ_FCC = (3/(4π√2))^{1/3}.
Then c := R/(λ̄_π A^{1/3}) = ρ_FCC κ / s, with no measured input. Two arms for the lattice mass:
- **A:** m² = h² (one σ² letter per site);
- **B:** m² = 6h² (one σ² chain along each of the 6 nn lines through a site).
κ is the asymptotic decay rate along the slowest of the three high-symmetry directions (100), (110), (111),
from Σ_e (cosh(κ n̂·e) − 1) = m² over the 12 nn vectors (k ∥ n̂ is optimal on these axes by cubic symmetry).

## Predictions (from the continuum estimate Σ_e (cosh − 1) ≈ 2κ², so κ ≈ m/√2)

- P1. 1-D chain: κ = 2 ln q₀ exactly.
- P2. Arm A: κ ≈ 0.148 per bond; c ≈ 0.082 (s = 1), 0.041 (s = 2).
- P3. Arm B: κ ≈ 0.362 per bond; c ≈ 0.200 (s = 1), 0.100 (s = 2).
- P4. Every arm gives c below the ruled Coulomb cell c = q₀² ≈ 1.232 (owner ruling 2026-12-03, unsigned holonomy)
  by a factor of at least 6. So Y fixes c but contradicts the ruling: a scope-(a) negative for this route.
- P5 (diagnostic only). The lattice mass needed for c = q₀² under s = 1 is m² of order 10, i.e. more than 200 h².

Comparison values (AME) are not used anywhere. If P4 fails (any arm within a factor 2 of q₀²), I report it as
a candidate and do not wire it.
