# PREREG: the 1-loop (torsion) dressing of the τ (2026-12-15, written before any torsion is computed)

Owner: "try" (another route on the τ scale, after routes A, B, C).

## Literature
Dimofte–Garoufalidis, "The quantum content of the gluing equations" (Geom. Topol. 17 (2013),
arXiv:1202.6268), Def. 1.2: τ_T = ±½·det(A Δ_{z''} + B Δ_z⁻¹)·z^{f''} z''^{−f}, built from the
Neumann–Zagier matrices (N−1 edge rows plus one peripheral row) and a combinatorial flattening. It is a
topological invariant (checked here on two triangulations). The perturbative expansion is
Z(ħ) = exp(S0/ħ − (3/2) log ħ + S1 + …), with exp(S1) ∝ τ^(−1/2) (their eq. 1.3–1.4).

## Rule (fixed now)
Keep the S1 skeleton (the extra direction for the τ is forced by size; audit) and dress each
connector by its 1-loop prefactor, which is the first term the volume-only rule drops:
  T(−½):  m_τ/m_μ = (Vol(R³L)/Vol(RL)) / ħ_q · |τ(R³L)/τ(RL)|^(−1/2)
Controls: T(+½) (opposite exponent) and T(0) = S1. The peripheral row is SnapPy's meridian (primary);
the longitude row is reported as a check, not as a candidate.

## Validation before the comparison
|τ| must agree on the census triangulation and on a randomised retriangulation (to 1e-20).

## Pass criterion
< 1 % at the production q0; ppm and σ against PDG 2024. A pass is at most Selected.
