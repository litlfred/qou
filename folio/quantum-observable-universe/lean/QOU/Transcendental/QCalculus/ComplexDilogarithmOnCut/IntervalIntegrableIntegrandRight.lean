import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.IntervalIntegrableClogOneSubMul

/-!
# `ComplexDilogarithmOnCut`, step 8 of 26: `intervalIntegrable_integrand_right`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 intervalIntegrable_integrand_right
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **Away from `0` the integrand is integrable**: `1/t` is continuous there, so
it peels off against `intervalIntegrable_clog_one_sub_mul`. -/
theorem intervalIntegrable_integrand_right {x c : ℝ} (hc : 0 < c) :
    IntervalIntegrable (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)) / (t : ℂ))
      MeasureTheory.volume c 1 := by
  have hcont : ContinuousOn (fun t : ℝ => ((t : ℂ))⁻¹) (Set.uIcc c 1) := by
    refine ContinuousOn.inv₀ (Complex.continuous_ofReal.continuousOn) ?_
    intro t ht
    have ht0 : t ≠ 0 := by
      rcases Set.mem_uIcc.mp ht with h | h
      · exact ne_of_gt (lt_of_lt_of_le hc h.1)
      · exact ne_of_gt (lt_of_lt_of_le zero_lt_one h.1)
    simpa using ht0
  have h := (intervalIntegrable_clog_one_sub_mul x c 1).mul_continuousOn hcont
  simpa [div_eq_mul_inv] using h

end QOU.MathlibExt
