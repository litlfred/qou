# Helium Bethe logarithm: findings

2026-12-22, run after PREREGISTRATION.md (commits 149ab4d19d, 1cb0c7caa8). Code: `bethe.py`
(exact matrices, 80-digit proposal), `certify_pseudostates.py` (exact LDLᵀ inertia), `compare.py`
(literature comparison only). Witness `helium-bethe-log.witness.json`; comparison
`comparison.json`.

**Outcome: consistency check 1 fails at the preregistered basis, so the helium run was not
made (PREREGISTRATION.md: "must pass, else stop"). Predictions 4 and 5 are not evaluated.**

## Check 1: one electron, Z = 2 (preregistered exponent sets)

Same code path as helium with the r₂-dependence switched off: basis z₁ r₁ⁱ e^{−α r₁},
i ≤ 4, α = 4^{m−1}·Z for m = 1 … K; ground state e^{−Z r₁}, E₀ = −2 exactly. ln k₀ in Rydberg
units (ln(2ΔE/E_h)). The numerator and denominator are the z-component sums; the vector
denominator is 3× the z-sum.

| K | terms | numerator (z) | denominator (vector) | f-sum | ln k₀ | gap to 4.370423 | pass (< 10⁻³) |
|---|---|---|---|---|---|---|---|
| 3 | 15 | 42.866954 | 31.099345 | 1.0 | 4.135163 | −0.2353 | no |
| 4 | 20 | 45.477947 | 31.776530 | 1.0 | 4.293541 | −0.0769 | no |
| 5 | 25 | 46.270827 | 31.942127 | 1.0 | 4.345749 | −0.0247 | no |

Every pseudostate energy of these three bases is certified by exact Sylvester inertia in a
rational interval of relative width 10⁻²⁰ (witness, `exact_certificates`). The one-electron
analogues of checks 2 and 3 hold: the exact denominator is 2πZ⟨δ(r)⟩ = 2Z⁴ = 32, met to 0.2 % at
K = 5, and the oscillator-strength sum is exactly 1 (z e^{−Zr} is in the basis). The shortfall
is in the numerator, the high-energy tail.

## Why it fails: basis truncation, not code (diagnostic, not preregistered)

Extending the same rule past K = 5 (not preregistered, not certified, no prediction uses it):

| K | i ≤ 4: ln k₀ gap | i ≤ 8: ln k₀ gap | i ≤ 8: denominator |
|---|---|---|---|
| 5 | −0.0247 | −0.0156 | 31.9661 |
| 6 | −0.0066 | −0.0046 | 31.9915 |
| 7 | −0.0026 | −0.0013 | 31.9979 |
| 8 | +0.0010 | −0.00038 | 31.99947 |
| 9 | +0.0025 | −0.00011 | 31.99987 |
| 10 | +0.0138 | −0.00003 | 31.99997 |
| 12 | +0.1830 | −0.000002 | 31.999998 |

With i ≤ 8 the code converges monotonically to the hydrogenic value (to 2 × 10⁻⁶ at K = 12),
which validates the integrals, the dipole operator and the units. The gap at K = 5 is the
missing tail above the steepest exponent 4⁴Z (ΔE up to about 1.6 × 10⁶ E_h): the error falls by
a factor of about 3 per exponent set, as the literature warns for this sum. With i ≤ 4 the
sequence overshoots past K ≈ 8 (the S-projection of P|0⟩ then carries spurious high-energy
weight; the denominator exceeds 32), so the polynomial order per set matters as much as K.

So the preregistered rule K ≤ 5 cannot reach 10⁻³ for the one-electron Bethe logarithm, for
any polynomial order tried; the helium value from the same rule would carry an error of the
same order (≈ 0.02), at the edge of prediction 4.

## Helium matrices (built, not used for a result)

The ¹P° matrices were built and smoke-tested (K ≤ 2) for exactness: S, H and the dipole
vector are exact rationals (the ln 2 and π² parts of every integral cancel, asserted in code),
and a K = 2, i + j + k ≤ 4 block of 70 functions takes about 1.4 s. No helium ln k₀ was
computed.

## Deviations and choices to record

- **Sign of the exchange term.** The preregistration writes "z₁φ − exchange". The ground state
  and P = p₁ + p₂ are both symmetric under r₁ ↔ r₂, so only spatially symmetric (singlet) ¹P°
  functions have a nonzero dipole element; the antisymmetric combination gives zero numerator
  and denominator identically. The code uses z₁φ(r₁, r₂, r₁₂) + z₂φ(r₂, r₁, r₁₂).
- **Polynomial order per set.** Not fixed by the preregistration; set to i + j + k ≤ 4 in
  `bethe.py` before any helium run. The one-electron diagnostic shows this choice is not
  innocent (overshoot at large K).
- **Ground state.** ω = 8, ζ = 39/16 from `helium-hylleraas.witness.json` (energy certified
  there); coefficients recomputed from the exact matrices at 80 digits.

## Limitations

- No helium result. Going on needs a new preregistration (owner's call): for example more
  exponent sets (K up to about 10) with i ≤ 8 per set, chosen by the one-electron check alone,
  before any helium number is seen.
- The diagnostic rows are not certified and are outside the preregistered rule.
