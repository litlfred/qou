/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# The odd Gaussian base moment on an interval

`∫_α^β x e^{−a x²} dx = −(e^{−aβ²} − e^{−aα²})/(2a)`, exactly (one FTC step).
Stage 3 of the 4₁ `1/N` fixed-order cut.

Archimedean step: T3 integral_mul_exp_neg_mul_sq
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- The odd base case: `∫_α^β x e^{−a x²} = −(e^{−aβ²} − e^{−aα²})/(2a)`. -/
theorem integral_mul_exp_neg_mul_sq {a : ℝ} (ha : a ≠ 0) (α β : ℝ) :
    ∫ x in α..β, x * Real.exp (-a * x ^ 2)
      = -(Real.exp (-a * β ^ 2) - Real.exp (-a * α ^ 2)) / (2 * a) := by
  have hF : ∀ x ∈ Set.uIcc α β,
      HasDerivAt (fun y : ℝ => -Real.exp (-a * y ^ 2) / (2 * a))
        (x * Real.exp (-a * x ^ 2)) x := by
    intro x _
    have hq : HasDerivAt (fun y : ℝ => -a * y ^ 2) (-a * (2 * x)) x := by
      have := ((hasDerivAt_id x).pow 2).const_mul (-a)
      simpa using this
    have h := (hq.exp.neg).div_const (2 * a)
    convert h using 1
    field_simp
  have hint : IntervalIntegrable (fun x : ℝ => x * Real.exp (-a * x ^ 2)) volume α β := by
    apply Continuous.intervalIntegrable; fun_prop
  rw [integral_eq_sub_of_hasDerivAt hF hint]
  ring

end MathlibExt
