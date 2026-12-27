import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation.LaplacianGreen

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation`: `tendsto_green_zero`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

variable {W}

/-- **The Green function tends to zero at infinity** in dimension at least three. -/
theorem tendsto_green_zero [DecidableEq ι] (W : Walk ℝ ι) (hd : 3 ≤ Fintype.card ι) :
    Tendsto W.green cofinite (𝓝 0) := by
  obtain ⟨F⟩ := W.exists_frame
  have h1 : Tendsto (fun x => (F.rad x ^ (Fintype.card ι - 2))⁻¹) cofinite (𝓝 0) :=
    tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop (by omega)).comp F.tendsto_rad)
  have h2 := h1.mul (F.tendsto_green hd)
  rw [zero_mul] at h2
  refine h2.congr' ?_
  filter_upwards [F.tendsto_rad.eventually_gt_atTop 0] with x hx
  rw [← mul_assoc, inv_mul_cancel₀ (by positivity), one_mul]

end Walk

end LatticeWalk.Decay
