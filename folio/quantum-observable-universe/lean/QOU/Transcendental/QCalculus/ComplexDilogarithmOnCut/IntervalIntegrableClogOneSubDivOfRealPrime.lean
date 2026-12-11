import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.HasDerivAtCLiTwoExtRadialOfReal

/-!
# `ComplexDilogarithmOnCut`, step 14 of 26: `intervalIntegrable_clog_one_sub_div_ofReal'`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 intervalIntegrable_clog_one_sub_div_ofReal'
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- Integrability on `0..b` for any `b > 0`, not just `b = 1`. -/
theorem intervalIntegrable_clog_one_sub_div_ofReal' {x b : ℝ} (hx : 0 < x) (hb : 0 < b) :
    IntervalIntegrable (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)) / (t : ℂ))
      MeasureTheory.volume 0 b := by
  set c : ℝ := min (1 / (2 * x)) (b / 2) with hc
  have h2x : (0 : ℝ) < 2 * x := by linarith
  have hcpos : 0 < c := lt_min (by positivity) (by positivity)
  have hcb : c < b := lt_of_le_of_lt (min_le_right _ _) (by linarith)
  -- near 0: the existing slitPlane lemma, rescaled (as before)
  have hleft : IntervalIntegrable
      (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)) / (t : ℂ))
      MeasureTheory.volume 0 c := by
    refine (intervalIntegrable_integrand_left hx).mono_set ?_
    rw [Set.uIcc_of_le hcpos.le, Set.uIcc_of_le (by positivity : (0:ℝ) ≤ 1 / (2 * x))]
    exact Set.Icc_subset_Icc le_rfl (by rw [hc]; exact min_le_left _ _)
  -- away from 0: `1/t` is continuous, so it peels off
  have hright : IntervalIntegrable
      (fun t : ℝ => Complex.log ((1 : ℂ) - (x : ℂ) * (t : ℂ)) / (t : ℂ))
      MeasureTheory.volume c b := by
    have hcont : ContinuousOn (fun t : ℝ => ((t : ℂ))⁻¹) (Set.uIcc c b) := by
      refine ContinuousOn.inv₀ (Complex.continuous_ofReal.continuousOn) ?_
      intro t ht
      have ht0 : t ≠ 0 := by
        rcases Set.mem_uIcc.mp ht with h | h
        · exact ne_of_gt (lt_of_lt_of_le hcpos h.1)
        · exact ne_of_gt (lt_of_lt_of_le hcpos (le_trans (le_of_lt hcb) h.1))
      simpa using ht0
    have h := (intervalIntegrable_clog_one_sub_mul x c b).mul_continuousOn hcont
    simpa [div_eq_mul_inv] using h
  exact hleft.trans hright

end QOU.MathlibExt
