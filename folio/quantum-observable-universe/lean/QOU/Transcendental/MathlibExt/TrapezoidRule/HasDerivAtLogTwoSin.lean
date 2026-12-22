import QOU.Transcendental.MathlibExt.TrapezoidRule.AbsTrapezoidSubIntegralLe
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `TrapezoidRule`, step 4 of 7: `hasDerivAt_log_two_sin`

Split from `QOU.Transcendental.MathlibExt.TrapezoidRule` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_log_two_sin
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-! ### The instance `qou-mlgp` (A) needs: `f = log(2 sin)` on `(0, π)`

`f′ = cot`, `f″ = −1/sin²`.  Both are two-line consequences of the chain and
quotient rules; neither is in Mathlib in this form.
-/

/-- `(log(2 sin))′ = cos/sin` on `(0, π)`. -/
theorem hasDerivAt_log_two_sin {x : ℝ} (hx : Real.sin x ≠ 0) :
    HasDerivAt (fun y : ℝ => Real.log (2 * Real.sin y))
      (Real.cos x / Real.sin x) x := by
  have hg : HasDerivAt (fun y : ℝ => 2 * Real.sin y) (2 * Real.cos x) x :=
    (Real.hasDerivAt_sin x).const_mul 2
  have hne : (2 : ℝ) * Real.sin x ≠ 0 := by
    simpa using mul_ne_zero (two_ne_zero) hx
  have := hg.log hne
  convert this using 1
  field_simp
end MathlibExt
