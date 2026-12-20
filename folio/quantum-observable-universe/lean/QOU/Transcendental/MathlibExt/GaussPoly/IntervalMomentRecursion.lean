/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# Gaussian moments on a finite interval: the exact recursion

For `a ≠ 0` and any interval `[α, β]`,

  `∫_α^β x^{m+2} e^{−a x²} dx = ((m+1) ∫_α^β x^m e^{−a x²} dx − [x^{m+1} e^{−a x²}]_α^β) / (2a)`.

This is integration by parts written as one fundamental-theorem-of-calculus step for
`F(x) = x^{m+1} e^{−a x²}`.  It is exact: on a window whose ends sit far out in the Gaussian tail,
the boundary bracket is exponentially small, so the window moments follow the whole-line values
`(m−1)!!/(2a)^{m/2} · √(π/a)` up to that bracket.  Odd moments start from the exact
`∫_α^β x e^{−a x²} = −[e^{−a x²}]_α^β/(2a)`.

Stage 3 of the 4₁ `1/N` fixed-order cut
(`docs/audits/2026-12-18-fourone-one-over-n-cut-plan.md`).

Archimedean step: T3 integral_pow_add_two_mul_exp_neg_mul_sq
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- Exact interval recursion for the Gaussian moments. -/
theorem integral_pow_add_two_mul_exp_neg_mul_sq {a : ℝ} (ha : a ≠ 0) (m : ℕ) (α β : ℝ) :
    ∫ x in α..β, x ^ (m + 2) * Real.exp (-a * x ^ 2)
      = (((m : ℝ) + 1) * (∫ x in α..β, x ^ m * Real.exp (-a * x ^ 2))
          - (β ^ (m + 1) * Real.exp (-a * β ^ 2) - α ^ (m + 1) * Real.exp (-a * α ^ 2)))
        / (2 * a) := by
  have hF : ∀ x ∈ Set.uIcc α β,
      HasDerivAt (fun y : ℝ => y ^ (m + 1) * Real.exp (-a * y ^ 2))
        (((m : ℝ) + 1) * (x ^ m * Real.exp (-a * x ^ 2))
          - 2 * a * (x ^ (m + 2) * Real.exp (-a * x ^ 2))) x := by
    intro x _
    have hq : HasDerivAt (fun y : ℝ => -a * y ^ 2) (-a * (2 * x)) x := by
      have := ((hasDerivAt_id x).pow 2).const_mul (-a)
      simpa using this
    have h := (hasDerivAt_pow (m + 1) x).mul hq.exp
    convert h using 1
    simp only [Nat.cast_add, Nat.cast_one, add_tsub_cancel_right]
    ring
  have hcont : ∀ k : ℕ, Continuous (fun x : ℝ => x ^ k * Real.exp (-a * x ^ 2)) := by
    intro k; fun_prop
  have hint : IntervalIntegrable
      (fun x : ℝ => ((m : ℝ) + 1) * (x ^ m * Real.exp (-a * x ^ 2))
          - 2 * a * (x ^ (m + 2) * Real.exp (-a * x ^ 2))) volume α β := by
    apply Continuous.intervalIntegrable; fun_prop
  have hFTC := integral_eq_sub_of_hasDerivAt hF hint
  rw [integral_sub ((hcont m).intervalIntegrable _ _ |>.const_mul _)
      ((hcont (m + 2)).intervalIntegrable _ _ |>.const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hFTC
  rw [eq_div_iff (mul_ne_zero two_ne_zero ha)]
  linarith

end MathlibExt
