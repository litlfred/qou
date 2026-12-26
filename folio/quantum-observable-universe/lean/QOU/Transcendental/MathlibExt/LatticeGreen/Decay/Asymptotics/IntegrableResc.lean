import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.RadPowMulHeat

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `integrable_resc`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

theorem integrable_resc [DecidableEq ι] (W : Walk ℝ ι) {s r : ℝ} (hs : 0 < s) (hr : 0 < r) :
    Integrable (W.resc s r) := by
  obtain ⟨c, hc, h⟩ := W.symb_lower
  obtain ⟨hi, -⟩ := integral_gauss (ι := ι) (mul_pos hs hc)
  refine hi.mono' (((Measurable.indicator (Continuous.measurable (by fun_prop))
    measurableSet_zone).comp (measurable_const_smul _)).aestronglyMeasurable)
    (ae_of_all _ fun u => W.abs_resc_le hs h r hr u)

end Frame

end Walk

end LatticeWalk.Decay
