import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.ContinuousHeat

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `abs_heat_le_zero`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem abs_heat_le_zero {t : ℝ} (x : ι → ℤ) : |W.heat t x| ≤ W.heat t 0 := by
  rw [heat, heat, abs_mul, abs_of_pos (by positivity)]
  refine mul_le_mul_of_nonneg_left (abs_integral_le_integral_abs.trans ?_) (by positivity)
  refine setIntegral_mono_on ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) measurableSet_zone fun θ _ => ?_
  rw [abs_mul, abs_of_pos (exp_pos _)]
  refine mul_le_mul_of_nonneg_left ?_ (exp_pos _).le
  simpa [dot] using abs_cos_le_one _

end Walk

end LatticeWalk.Decay
