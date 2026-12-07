# F18d pre-registration: premise C's two remaining choices (evaluation character; R vs R₂₁⁻¹)

Lead task (2026-12-01). Owner rule (#10604): formalise first, reduce fittings only. Disclosure: three
one-line sympy checks were run while scoping (Θ·Θ̄ = 1 to order 5; the coefficient ratios below for
n ≤ 5); everything reported is re-proved in Lean.

Notation. Y = F ⊗ E, so Fⁿ ⊗ Eⁿ = Yⁿ and the quasi-R factor is a power series in one element Y.
P_n = P_{S_n}(q²) = q^{n(n−1)/2}[n]!. Quasi-R coefficients c_n = q^{n(n−1)/2}hⁿ/[n]! = q^{n(n−1)}hⁿ/P_n;
bar c̄_n = (−h)ⁿ/P_n. Scalar side, derived independently of the braid: f = h Σ_m ln(1 + x K_m),
K_m = q^{−(2m+1)} (levels: FramingLevels.lean; log from extensivity: #10543; sign of the factor: P+,
#10554), coefficients e_n = 1/(hⁿ P_n) (F12g).

## (a) The evaluation character

- A1: characters of ℂ[[Y]] are point evaluations Y ↦ y (polynomial algebra: a hom is fixed by Y).
- A2 (Lean, all n): e_n = (−1/h²)ⁿ c̄_n. So the unique linear functional ℓ with ℓ(Θ̄) = E(x) for all x
  has ℓ(Yⁿ) = (−x/h²)ⁿ: it IS a character, with scale fixed at n = 1 (K₀ = q⁻¹) and sign by P+.
- A3 (Lean): the quantum plane UV = q²VU has no character with χ(U)χ(V) ≠ 0 when q² ≠ 1, so the
  q-Weyl / Heisenberg-double evaluation cannot be a character: REFUTED as the route.
- Prediction: (a) DERIVED, conditional on the scalar side (levels, extensivity, P+).

## (b) R vs R₂₁⁻¹

- B1 (Lean, n ≤ 3): Θ Θ̄ = 1 in the commuting variable Y (Θ̄ is the quasi-R of R⁻¹).
- B2 (Lean, all n): with bosonic coefficients b_n = q^{n(n−1)}/(hⁿP_n) (of 1/∏(1 − xK_m)),
  b_n = (1/h²)ⁿ c_n. So Θ has a character onto the BOSONIC product and Θ̄ onto the FERMIONIC E:
  each orientation has its own character.
- Prediction: R vs R₂₁⁻¹ ⇔ fermionic vs bosonic ⇔ polylog sign; selected by P+ (owner-adopted,
  Lean `bosonic_factor_neg`), not by the stretch principle or the vacuum form S (both act on the
  x ↔ 1/x orientation, a different choice). Verdict: REDUCED to P+ (already adopted), not new.

## Decision rules

- If A2 fails for some n: (a) stays CHOSEN. If B2 fails: re-examine (b).
