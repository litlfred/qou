import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.IntegralExpSymb

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `integrable_uncurry`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- The integrand is integrable over time and the zone together. -/
theorem integrable_uncurry [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    Integrable (Function.uncurry fun (t : ℝ) (θ : ι → ℝ) =>
      exp (-(t * W.symb θ)) * cos (dot x θ))
      ((volume.restrict (Ioi 0)).prod (volume.restrict (zone ι))) := by
  have hc : Continuous fun p : ℝ × (ι → ℝ) => exp (-(p.1 * W.symb p.2)) * cos (dot x p.2) := by
    fun_prop
  refine (integrable_prod_iff hc.aestronglyMeasurable).2
    ⟨ae_of_all _ fun t => (Continuous.continuousOn
    (by simp only; fun_prop)).integrableOn_compact isCompact_zone, ?_⟩
  refine Integrable.mono' ((W.integrableOn_heat hd 0).const_mul ((2 * π) ^ Fintype.card ι))
    (Continuous.aestronglyMeasurable ?_) (ae_of_all _ fun t => ?_)
  · refine continuous_parametric_integral_of_continuous
      (f := fun t θ => ‖exp (-(t * W.symb θ)) * cos (dot x θ)‖) ?_ isCompact_zone
    simp only [Function.uncurry_def]; fun_prop
  · rw [norm_of_nonneg (integral_nonneg fun _ => norm_nonneg _), heat, ← mul_assoc,
      mul_inv_cancel₀ (by positivity), one_mul]
    refine setIntegral_mono_on ((Continuous.continuousOn
      (by simp only; fun_prop)).integrableOn_compact
      isCompact_zone) ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) measurableSet_zone fun θ _ => ?_
    simp only
    rw [norm_mul, norm_eq_abs, abs_of_pos (exp_pos _)]
    refine mul_le_mul_of_nonneg_left ?_ (exp_pos _).le
    simpa [dot] using abs_cos_le_one _

end Walk

end LatticeWalk.Decay
