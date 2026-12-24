import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# The part of the pole on the line Re s = 1

The factor `exp (-σ v)` in an integral over the half-line can be left out in the limit `σ → 0`.

Archimedean step: T3 `tendsto_pole`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex Filter Topology Set

/-- The part of the pole in the limit `σ → 0`. -/
theorem tendsto_pole {g : ℝ → ℂ} (hg : Integrable g) :
    Tendsto (fun σ : ℝ => ∫ v in Ioi (0 : ℝ), (Real.exp (-σ * v) : ℂ) * g v) (𝓝[>] 0)
      (𝓝 (∫ v in Ioi (0 : ℝ), g v)) := by
  refine tendsto_integral_filter_of_dominated_convergence (fun v => ‖g v‖) ?_ ?_ hg.norm.integrableOn ?_
  · exact Eventually.of_forall fun σ => (Continuous.aestronglyMeasurable (by fun_prop)).mul
      hg.aestronglyMeasurable.restrict
  · filter_upwards [self_mem_nhdsWithin] with σ hσ
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
    rw [norm_mul, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
    refine mul_le_of_le_one_left (norm_nonneg _) (Real.exp_le_one_iff.2 ?_)
    have := mul_pos (mem_Ioi.1 hσ) (mem_Ioi.1 hv)
    linarith
  · refine Eventually.of_forall fun v => ?_
    have : Continuous fun σ : ℝ => (Real.exp (-σ * v) : ℂ) * g v := by fun_prop
    have h1 := (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
    simpa using h1

end Tauberian
