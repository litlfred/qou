import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.TendstoOneSubCos

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `tendsto_symb`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

theorem tendsto_symb (u : ι → ℝ) :
    Tendsto (fun r : ℝ => r ^ 2 * W.symb (r⁻¹ • u)) atTop (𝓝 (W.quad u / 2)) := by
  simp only [symb, quad, Finset.mul_sum, Finset.sum_div, dot_smul]
  refine tendsto_finset_sum _ fun y _ => ?_
  have := (tendsto_one_sub_cos (dot y u)).const_mul (W.w y)
  refine (this.congr fun r => by ring).trans (le_of_eq (by congr 1; ring))

end Walk

end LatticeWalk.Decay
