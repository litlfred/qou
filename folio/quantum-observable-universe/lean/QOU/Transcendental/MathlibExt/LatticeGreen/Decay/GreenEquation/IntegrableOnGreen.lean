import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation`: `integrableOn_green`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- The integrand of the Green function is integrable over the zone in dimension at least three. -/
theorem integrableOn_green [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    IntegrableOn (fun θ => cos (dot x θ) / W.symb θ) (zone ι) := by
  refine (W.integrable_uncurry hd x).integral_prod_right.congr (ae_of_all _ fun θ => ?_)
  exact W.integral_exp_mul_cos x θ

end Walk

end LatticeWalk.Decay
