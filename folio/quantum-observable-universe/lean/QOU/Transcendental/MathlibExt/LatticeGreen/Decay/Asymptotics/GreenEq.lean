import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.IntegralExpMulCos

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics`: `green_eq`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- **The Green function is the time integral of the heat kernel.** -/
theorem green_eq [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) (x : ι → ℤ) :
    W.green x = ∫ t in Ioi (0 : ℝ), W.heat t x := by
  simp only [heat, green]
  rw [integral_const_mul]
  congr 1
  rw [integral_integral_swap (W.integrable_uncurry hd x)]
  exact integral_congr_ae (ae_of_all _ fun θ => (W.integral_exp_mul_cos x θ).symm)

end Walk

end LatticeWalk.Decay
