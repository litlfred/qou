import QOU.Transcendental.MathlibExt.TrapezoidRule.HasDerivAtLogTwoSin
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `TrapezoidRule`, step 5 of 7: `hasDerivAt_cos_div_sin`

Split from `QOU.Transcendental.MathlibExt.TrapezoidRule` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_cos_div_sin
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- `(cos/sin)′ = −1/sin²` on `(0, π)` — the second derivative of `log(2 sin)`. -/
theorem hasDerivAt_cos_div_sin {x : ℝ} (hx : Real.sin x ≠ 0) :
    HasDerivAt (fun y : ℝ => Real.cos y / Real.sin y)
      (-(1 / Real.sin x ^ 2)) x := by
  have := (Real.hasDerivAt_cos x).div (Real.hasDerivAt_sin x) hx
  convert this using 1
  have hpyth := Real.sin_sq_add_cos_sq x
  field_simp
  nlinarith [hpyth]
end MathlibExt
