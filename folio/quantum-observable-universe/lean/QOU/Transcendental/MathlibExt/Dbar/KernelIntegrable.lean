import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Function.LocallyIntegrable

/-!
# The Cauchy kernel is locally integrable

`w ↦ w⁻¹` is locally integrable on `ℂ`: in polar coordinates the Jacobian `r` cancels `|w|⁻¹`.

Archimedean step: T3 integrableOn_inv

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open MeasureTheory Set Complex

namespace MathlibExt.Dbar

/-- **`w⁻¹` is integrable on compact subsets of `ℂ`.** -/
theorem integrableOn_inv {K : Set ℂ} (hK : IsCompact K) : IntegrableOn (fun w : ℂ => w⁻¹) K := by
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
  refine IntegrableOn.mono_set ?_ hR
  refine ⟨measurable_inv.aestronglyMeasurable, ?_⟩
  rw [hasFiniteIntegral_iff_enorm, ← lintegral_indicator Metric.isClosed_closedBall.measurableSet,
    ← Complex.lintegral_comp_polarCoord_symm, polarCoord_target]
  have hfin : volume (Icc (0 : ℝ) R ×ˢ Ioo (-Real.pi) Real.pi) < ⊤ := by
    rw [Measure.volume_eq_prod, Measure.prod_prod]
    exact ENNReal.mul_lt_top (by simp) (by simp)
  refine lt_of_le_of_lt ?_ hfin
  rw [← setLIntegral_one, ← lintegral_indicator (measurableSet_Icc.prod measurableSet_Ioo),
    ← lintegral_indicator (measurableSet_Ioi.prod measurableSet_Ioo)]
  refine lintegral_mono fun p => ?_
  by_cases hp : p ∈ Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi
  · rw [indicator_of_mem hp]
    have hr : 0 < p.1 := hp.1
    have hn : ‖Complex.polarCoord.symm p‖ = p.1 := by
      rw [Complex.norm_polarCoord_symm, abs_of_pos hr]
    by_cases hb : Complex.polarCoord.symm p ∈ Metric.closedBall (0 : ℂ) R
    · have hR' : p.1 ≤ R := by rwa [mem_closedBall_zero_iff, hn] at hb
      rw [indicator_of_mem hb, indicator_of_mem (show p ∈ Icc (0 : ℝ) R ×ˢ Ioo (-Real.pi) Real.pi from
        ⟨⟨hr.le, hR'⟩, hp.2⟩), smul_eq_mul,
        ← ofReal_norm, norm_inv, hn, ← ENNReal.ofReal_mul hr.le, mul_inv_cancel₀ hr.ne',
        ENNReal.ofReal_one]
    · rw [indicator_of_notMem hb, smul_zero]
      exact zero_le _
  · rw [indicator_of_notMem hp]
    exact zero_le _

end MathlibExt.Dbar
