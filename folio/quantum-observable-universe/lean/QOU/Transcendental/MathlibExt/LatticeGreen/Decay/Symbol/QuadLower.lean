import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.ExistsPosLe

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `quad_lower`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem quad_lower [DecidableEq ι] : ∃ c > 0, ∀ θ, c * ‖θ‖ ^ 2 ≤ W.quad θ := by
  obtain ⟨c, hc, h⟩ := exists_pos_le (isCompact_sphere (0 : ι → ℝ) 1) W.continuous_quad
    fun θ hθ => W.quad_pos (by rintro rfl; simp at hθ)
  refine ⟨c, hc, fun θ => ?_⟩
  rcases eq_or_ne θ 0 with rfl | h0
  · simp [quad, dot]
  have hn : ‖θ‖ ≠ 0 := norm_ne_zero_iff.2 h0
  have h1 := h (‖θ‖⁻¹ • θ) (by simp [norm_smul, hn])
  rw [quad_smul] at h1
  have h2 := mul_le_mul_of_nonneg_right h1 (sq_nonneg ‖θ‖)
  rwa [mul_right_comm, ← mul_pow, inv_mul_cancel₀ hn, one_pow, one_mul] at h2

end Walk

end LatticeWalk.Decay
