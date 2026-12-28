import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.CubicAndTetrahedral`:
`tendsto_green_cubic`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The Green function of `ℤ^d`:** `|x|^(d-2) G(x) → Γ(d/2 - 1) / (4 π^(d/2))` for `d ≥ 3`. -/
theorem tendsto_green_cubic (hd : 3 ≤ Fintype.card ι) :
    Tendsto (fun x => √(sq (castVec x)) ^ (Fintype.card ι - 2) * (cubicWalk ℝ ι).green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (4 * π ^ ((Fintype.card ι : ℝ) / 2)))) := by
  have := Walk.tendsto_green_iso hd two_pos (quad_cubicWalk (ι := ι))
  rwa [show (2 * 2 : ℝ) = 4 by norm_num] at this

/-! ### The tetrahedral (face-centred cubic) lattice -/

end LatticeWalk.Decay
