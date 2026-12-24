# Helium: finite mass and order-α² terms — findings

2026-12-15, run once after PREREGISTRATION.md (commit 696d8c05fb). Witness
`helium-breit-pauli.witness.json`; comparison `comparison.json` (`compare.py`, comparison only).

## Expectation values (Hartree atomic units, infinite nuclear mass)

| ω | ⟨P₁⁴⟩ | ⟨δ(r₁)⟩ | ⟨δ(r₁₂)⟩ | ⟨p₁·p₂⟩ | orbit–orbit kernel | ⟨T⟩ + E |
|---|---|---|---|---|---|---|
| 4 | 54.12708 | 1.811358 | 0.107141 | 0.1590877 | 0.279068 | 3.5e-5 |
| 6 | 54.08960 | 1.810500 | 0.106538 | 0.1590706 | 0.278323 | 1.4e-6 |
| 8 | 54.08731 | 1.810427 | 0.106404 | 0.1590696 | 0.278217 | 9.8e-8 |

Matrix elements are exact in ℚ ⊕ ℚ ln 2 ⊕ ℚ π²; the expectation values use the 50-digit
eigenvector.

## α² energy (units α² E_h), ω = 8

- From the Dirac–Coulomb reduction (mass-velocity, one- and two-body Darwin):
  −¼⟨P₁⁴⟩ (the −⅛(P₁⁴ + P₂⁴) term) + πZ⟨δ(r₁)⟩ − π⟨δ(r₁₂)⟩ = **−2.480856**.
- Magnetic (Breit) part, reported apart: spin–spin contact 2π⟨δ(r₁₂)⟩ and orbit–orbit
  −½·kernel: **+0.529446**.
- Total **−1.951410**. Literature: −1.9517547 (arXiv:2301.05442); the difference,
  3.4 × 10⁻⁴ α² E_h ≈ 0.004 cm⁻¹, is basis convergence, mostly ⟨δ(r₁₂)⟩, which is 0.055 % above
  the converged 0.106345.

## Ionisation energy against experiment (comparison only)

Measured ⁴He: 198 310.66637 cm⁻¹ (NIST ASD). CODATA 2022 α, R∞ and m_e/m_α in the comparison
only.

| model | predicted − measured (cm⁻¹), ω = 8 |
|---|---|
| nonrelativistic, fixed nucleus | +33.89 |
| + finite nuclear mass (reduced mass, mass polarisation) | +1.92 |
| + α² Dirac–Coulomb part | +7.54 |
| + α² magnetic (Breit) part, reported apart | +1.35 |

**Headline (Dirac–Coulomb terms only): +7.54 cm⁻¹, 3.8 × 10⁻⁵ relative**, down from +33.89.
With the magnetic terms, which come from transverse photon exchange and whose status under the
2026-11-16 ruling is undecided, the gap is +1.35 cm⁻¹.

Finite mass is applied in the all-orders form (E_∞ + (μ/M)⟨p₁·p₂⟩)/(1 + ε), μ/M = ε/(1 + ε),
rather than the first-order form stated in the preregistration; the difference is about
0.004 cm⁻¹.

## Checks and predictions

1. **Pass.** One-function state: ⟨P₁⁴⟩ = 5ζ⁴, ⟨δ(r₁)⟩ = ζ³/π, ⟨δ(r₁₂)⟩ = ζ³/(8π),
   ⟨p₁·p₂⟩ = 0, to 40 digits (`python3 expvals.py selftest`).
2. **Pass.** Virial |⟨T⟩ + E_8| = 9.8 × 10⁻⁸ < 10⁻⁴.
3. **Pass.** Every expectation value changes by less than 1 % from ω = 6 to 8 (largest:
   ⟨δ(r₁₂)⟩, 0.13 %).
4. **Pass.** (The 5 cm⁻¹ threshold was loose.) The full gap is +1.35 cm⁻¹ < 5 cm⁻¹, and without the magnetic terms it is larger
   (+7.54 cm⁻¹).

## Limitations

- The selftest uses a function without r₁₂; the r₁₂ parts of the Laplacian, of p₁·p₂, the
  orbit–orbit term and the divergence-cancellation path are checked only against literature
  values (⟨δ(r₁)⟩ 1.810427 vs 1.810429, ⟨p₁·p₂⟩ 0.1590696 vs 0.1590706, total α² above).
- Matrix elements are exact; expectation values use a 50-digit variational eigenvector.

## Reading

If the magnetic terms are included, the remaining +1.35 cm⁻¹ (6.8 × 10⁻⁶ relative) is close
to the leading order-α³ QED shift of the ionisation energy, about −1.35 cm⁻¹ (He⁺ 1s minus
the atom, from standard literature coefficients; an estimate made in review, not computed in
this probe). This agreement depends on the magnetic terms and is not evidence for them
independent of the ruling. The basis truncation contributes 0.016 cm⁻¹. The magnetic part (spin–spin contact and
orbit–orbit, +0.53 α² E_h, about 6 cm⁻¹) is needed: without it the gap is 7.5 cm⁻¹. It comes
from transverse photon exchange, so its status under the ruling of 2026-11-16 (no virtual
photons) is for the owner to decide.
