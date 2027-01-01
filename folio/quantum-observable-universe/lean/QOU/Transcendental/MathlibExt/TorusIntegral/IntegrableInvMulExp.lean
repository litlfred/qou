import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.TorusRegion

/-!
# An integral over the torus coordinates of a Siegel set, step 1 of 2: `integrable_inv_mul_exp`

The overview is in `QOU.Transcendental.MathlibExt.TorusIntegral`.

Archimedean step: T3 `TorusIntegral.integrable_inv_mul_exp`
-/

namespace MathlibExt.TorusIntegral

open MeasureTheory Set

/-- The function `r⁻¹ exp (-ε |log r|)` is integrable on the positive half-line. -/
theorem integrable_inv_mul_exp {ε : ℝ} (hε : 0 < ε) :
    Integrable (indicator (Ioi (0 : ℝ)) fun r => r⁻¹ * Real.exp (-ε * |Real.log r|)) := by
  rw [integrable_indicator_iff measurableSet_Ioi, ← Ioc_union_Ioi_eq_Ioi zero_le_one]
  refine IntegrableOn.union ?_ ?_
  · refine ((integrableOn_Ioc_iff_integrableOn_Ioo (by simp)).2
        ((intervalIntegral.integrableOn_Ioo_rpow_iff
      zero_lt_one).2 (show -1 < ε - 1 by linarith))).congr_fun (fun r hr => ?_) measurableSet_Ioc
    beta_reduce
    rw [abs_of_nonpos (Real.log_nonpos hr.1.le hr.2), Real.rpow_sub hr.1, Real.rpow_one,
      Real.rpow_def_of_pos hr.1, div_eq_inv_mul]
    ring_nf
  · refine (integrableOn_Ioi_rpow_of_lt (show -ε - 1 < -1 by linarith) zero_lt_one).congr_fun
      (fun r hr => ?_) measurableSet_Ioi
    have h₀ : (0 : ℝ) < r := zero_lt_one.trans hr
    change r ^ (-ε - 1) = r⁻¹ * _
    rw [abs_of_nonneg (Real.log_nonneg (le_of_lt hr)), Real.rpow_sub h₀, Real.rpow_one,
      Real.rpow_def_of_pos h₀, div_eq_inv_mul]
    ring_nf

end MathlibExt.TorusIntegral
