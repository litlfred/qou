import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.IntegralSqrtInv

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `continuous_heat`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- **The Green function** `(2π)^(-d) ∫ cos (x · θ) / ψ(θ) dθ`. -/
noncomputable def green (x : ι → ℤ) : ℝ :=
  ((2 * π) ^ Fintype.card ι)⁻¹ * ∫ θ in zone ι, cos (dot x θ) / W.symb θ

theorem continuous_heat (x : ι → ℤ) : Continuous fun t => W.heat t x := by
  unfold heat
  refine continuous_const.mul (continuous_parametric_integral_of_continuous
    (f := fun t θ => exp (-(t * W.symb θ)) * cos (dot x θ)) ?_ isCompact_zone)
  simp only [Function.uncurry_def]; fun_prop

end Walk

end LatticeWalk.Decay
