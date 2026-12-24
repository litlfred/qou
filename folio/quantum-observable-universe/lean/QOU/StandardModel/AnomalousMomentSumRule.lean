/-
  The anomalous moment from the derivative GDH sum rule: the ring-level pieces.

  Route (real photons only; no virtual photon, owner ruling 2026-11-16 / 2026-11-21).
  The derivative of the Gerasimov–Drell–Hearn sum rule with respect to a bare Pauli
  coupling κ₀ at κ₀ = 0 (Pascalutsa, Holstein and Vanderhaeghen 2004, Eq. 10) reads
    (4πα/M²) κ = (1/π) ∫₀^∞ (dω/ω) Δσ₁(ω),
  where Δσ₁ is the κ₀-derivative of the tree Compton helicity difference. With x = ω/M,
  Δσ₁ = (2πα²/(M²x)) g(x), g(x) = 6 − 2x/(1+2x)² − (2 + 3/x) ln(1+2x) (their Eq. 12), so
  the sum rule is 4πα κ = 2α² · I with I = ∫₀^∞ g(x)/x² dx.

  This file proves, over a commutative ring, with no fractions:

  * `cleared_antiderivative` — the antiderivative identity behind I = 1, for any
    derivation `D` with `D x = 1` and `(1 + 2x) · D L = 2` (the defining property of
    L = ln(1+2x), stated without a quotient). With u = 1 + 2x, Q = x²u and
    N = −2x(8x+3) + u(4x+3)L, it is the cleared quotient rule
      D N · Q − N · D Q = 2x · (6xu² − 2x² − (2x+3)u² L),
    i.e. (N/(2Q))' = g/x², where the right side is 2x · (x u² g).
  * `kappa_of_sum_rule` — if 4πα κ = 2α² I, I = 1 and α is a non-zero-divisor,
    then 2π κ = α (Schwinger's κ = α/(2π), stated without division).
  * `lamb_constant_of_kappa` — the Bethe-form Lamb constant C_a of the anomalous moment for
    an S level (l = 0, shift κ (Zα)⁴ m / n³), defined by 4α C_a = 3π κ, satisfies 8 C_a = 3 (i.e. C_a = 3/8) when 2πκ = α.

  `π`, `α`, `κ` and `I` are ring elements and the physics lives in the hypotheses: the sum
  rule `hsum` is cited, and `hI` is discharged by `improper_integral_eq_one`. Nothing archimedean is used. The value I = 1 itself
  (an improper integral) is `QOU.Transcendental.StandardModel.AnomalousMomentIntegral`.
  No measured value appears.

  Probe: computations/probes/anomalous_moment_dgdh/ (preregistered; stage 1 exact sympy,
  stage 2 re-derives Eq. 12 from the tree Compton graphs).
-/
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Tactic.LinearCombination

namespace QOU.StandardModel.AnomalousMomentSumRule

section Antiderivative

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- **Cleared antiderivative identity.** For a derivation `D` with `D x = 1` and
`(1 + 2x) · D L = 2`, put `u = 1 + 2x`, `Q = x²u`, `N = −2x(8x+3) + u(4x+3)L`. Then
`D N · Q − N · D Q = 2x (6xu² − 2x² − (2x+3)u²L)`: the quotient rule for `N / (2Q)`,
whose right side is `2Q² · g/x²` with every denominator cleared. -/
theorem cleared_antiderivative (D : Derivation R A A) (x L : A)
    (hx : D x = 1) (hL : (1 + 2 * x) * D L = 2) :
    D (-2 * x * (8 * x + 3) + (1 + 2 * x) * (4 * x + 3) * L) * (x ^ 2 * (1 + 2 * x))
      - (-2 * x * (8 * x + 3) + (1 + 2 * x) * (4 * x + 3) * L) * D (x ^ 2 * (1 + 2 * x))
      = 2 * x * (6 * x * (1 + 2 * x) ^ 2 - 2 * x ^ 2
          - (2 * x + 3) * (1 + 2 * x) ^ 2 * L) := by
  have h2 : D (2 : A) = 0 := by exact_mod_cast D.map_natCast 2
  have h3 : D (3 : A) = 0 := by exact_mod_cast D.map_natCast 3
  have h8 : D (8 : A) = 0 := by exact_mod_cast D.map_natCast 8
  have h4 : D (4 : A) = 0 := by exact_mod_cast D.map_natCast 4
  have h1 : D (1 : A) = 0 := Derivation.map_one_eq_zero D
  simp only [map_add, map_neg, Derivation.leibniz, Derivation.leibniz_pow,
    smul_eq_mul, hx, h1, h2, h3, h4, h8, neg_mul]
  linear_combination (x ^ 2 * (4 * x + 3) * (1 + 2 * x)) * hL

end Antiderivative

section Assembly

variable {R : Type*} [CommRing R]

/-- **Schwinger's value from the sum rule, without division.** If the derivative GDH
sum rule holds in the form `4πα κ = 2α² I`, the integral is `I = 1`, and `α` is a
non-zero-divisor, then `2π κ = α`. -/
theorem kappa_of_sum_rule (π α κ I : R) (hα : IsLeftRegular α)
    (hsum : 4 * π * α * κ = 2 * α ^ 2 * I) (hI : I = 1)
    (h2 : IsLeftRegular (2 : R)) :
    2 * π * κ = α := by
  apply h2
  apply hα
  simp only
  linear_combination hsum + (2 * α ^ 2) * hI

/-- **The Lamb constant of the anomalous moment is 3/8.** With the Bethe-form constant
`C` defined by `4α C = 3π κ` and `2π κ = α`, `8 C = 3` (no fraction used). -/
theorem lamb_constant_of_kappa (π α κ C : R) (hα : IsLeftRegular α)
    (hC : 4 * α * C = 3 * π * κ) (hκ : 2 * π * κ = α) :
    8 * C = 3 := by
  apply hα
  simp only
  linear_combination 2 * hC + 3 * hκ

end Assembly

end QOU.StandardModel.AnomalousMomentSumRule
