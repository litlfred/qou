import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.IntegrableUncurry

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `integral_exp_mul_cos`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem integral_exp_mul_cos (x : ι → ℤ) (θ : ι → ℝ) :
    ∫ t in Ioi (0 : ℝ), exp (-(t * W.symb θ)) * cos (dot x θ) = cos (dot x θ) / W.symb θ := by
  rw [integral_mul_const, (integral_exp_symb (W.symb θ)).resolve_right
    (not_lt.2 (W.symb_nonneg θ)), div_eq_inv_mul]

end Walk

end LatticeWalk.Decay
