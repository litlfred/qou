import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.IntegrableOnHeat

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `integral_exp_symb`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem integral_exp_symb (c : ℝ) : ∫ t in Ioi (0 : ℝ), exp (-(t * c)) = c⁻¹ ∨ c < 0 := by
  rcases lt_trichotomy c 0 with h | rfl | h
  · exact Or.inr h
  · left; simp [measureReal_def]
  · left
    have := integral_rpow_mul_exp_neg_mul_Ioi one_pos h
    simpa [mul_comm] using this

end Walk

end LatticeWalk.Decay
