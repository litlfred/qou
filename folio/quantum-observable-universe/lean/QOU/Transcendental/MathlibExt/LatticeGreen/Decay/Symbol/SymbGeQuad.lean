import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.AbsDotLe

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `symb_ge_quad`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- Near the origin the symbol is at least a multiple of the quadratic form. -/
theorem symb_ge_quad : ∃ δ > 0, ∀ θ : ι → ℝ, ‖θ‖ ≤ δ → 2 / π ^ 2 * W.quad θ ≤ W.symb θ := by
  set M := ∑ y ∈ W.w.support, ∑ i, |(y i : ℝ)| with hM
  have hM0 : 0 ≤ M := by positivity
  refine ⟨π / (M + 1), by positivity, fun θ hθ => ?_⟩
  rw [quad, symb, Finset.mul_sum]
  refine Finset.sum_le_sum fun y hy => ?_
  rw [mul_left_comm]
  refine mul_le_mul_of_nonneg_left ?_ (W.nonneg y)
  have h1 : |dot y θ| ≤ π := by
    refine (abs_dot_le y θ).trans ?_
    have h2 : ∑ i, |(y i : ℝ)| ≤ M + 1 := (Finset.single_le_sum
      (f := fun y : ι → ℤ => ∑ i, |(y i : ℝ)|) (fun _ _ => by positivity) hy).trans (by linarith)
    calc _ ≤ (M + 1) * (π / (M + 1)) := mul_le_mul h2 hθ (norm_nonneg _) (by positivity)
      _ = π := by field_simp
  linarith [cos_le_one_sub_mul_cos_sq h1]

end Walk

end LatticeWalk.Decay
