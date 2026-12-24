import Mathlib.Tactic

/-!
# Dyadic bisection for the 5₂ saddle cubic `X³ − 2X² + 3X − 1` over `ℤ`

The 5₂ volume uses the real root of `g(X) = X³ − 2X² + 3X − 1` in `(0, 1)`. Its bisection runs
entirely in `ℤ`: after `n` steps the interval is `[k_n / 2^n, (k_n + 1) / 2^n]`, and clearing the
denominator, `8^n · g(m / 2^n)` is the integer
`G(m, n) = m³ − 2·m²·2^n + 3·m·(2^n)² − (2^n)³`.
Doubling the scale multiplies `G` by `8`: `G(2m, n + 1) = 8·G(m, n)`. So the step
`k_{n+1} = 2k_n + 1` if `G(2k_n + 1, n + 1) ≤ 0`, else `2k_n`, keeps the sign change
`G(k_n, n) ≤ 0 ≤ G(k_n + 1, n)`. Every step is an integer comparison: no field, no division.
The located cut of the real root is in `QOU.Transcendental.SaddleRootLocatedCut`.
-/

namespace QOU.Core.SaddleCubicBisection

/-- The saddle cubic at the dyadic point `m / 2^n`, scaled by `8^n`:
`G(m, n) = m³ − 2·m²·2^n + 3·m·(2^n)² − (2^n)³`. -/
def G (m : ℤ) (n : ℕ) : ℤ := m ^ 3 - 2 * m ^ 2 * 2 ^ n + 3 * m * (2 ^ n) ^ 2 - (2 ^ n) ^ 3

/-- The left numerator `k_n` of the bisection interval `[k_n / 2^n, (k_n + 1) / 2^n]`. -/
def bisect : ℕ → ℤ
  | 0 => 0
  | n + 1 => if G (2 * bisect n + 1) (n + 1) ≤ 0 then 2 * bisect n + 1 else 2 * bisect n

/-- Doubling the scale multiplies `G` by `8`. -/
theorem G_double (m : ℤ) (n : ℕ) : G (2 * m) (n + 1) = 8 * G m n := by
  simp only [G, pow_succ]; ring

/-- **The bisection invariant**: the scaled cubic changes sign on `[k_n, k_n + 1]`. -/
theorem bisect_spec (n : ℕ) : G (bisect n) n ≤ 0 ∧ 0 ≤ G (bisect n + 1) n := by
  induction n with
  | zero => simp [bisect, G]
  | succ n ih =>
    obtain ⟨h1, h2⟩ := ih
    simp only [bisect]
    split_ifs with hm
    · refine ⟨hm, ?_⟩
      have := G_double (bisect n + 1) n
      rw [show 2 * bisect n + 1 + 1 = 2 * (bisect n + 1) by ring, this]; omega
    · refine ⟨?_, by omega⟩
      rw [G_double]; omega

end QOU.Core.SaddleCubicBisection
