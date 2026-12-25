import QOU.Transcendental.Knot.MilnorCrofton.LuneVolNonneg
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner

/-!
# `MilnorCrofton`, step 16 of 30: `dir_ne_zero`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 dir_ne_zero
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-! ### The angle function in a plane -/

section Plane

variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

/-- `F t`: the volume of the ball in the lune between `e₁` and the direction at angle `t`. -/
noncomputable def luneF (e₁ e₂ : V) (t : ℝ) : ℝ := luneVol e₁ (dir e₁ e₂ t)

include h₁ h₂ h₁₂ in
omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem dir_ne_zero (t : ℝ) : dir e₁ e₂ t ≠ 0 := by
  intro h
  have e11 : ⟪e₁, e₁⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₁]; norm_num
  have e22 : ⟪e₂, e₂⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₂]; norm_num
  have e21 : ⟪e₂, e₁⟫ = 0 := by rw [real_inner_comm]; exact h₁₂
  have h' : ⟪dir e₁ e₂ t, dir e₁ e₂ t⟫ = 1 := by
    simp only [dir, inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
      conj_trivial, e11, e22, h₁₂, e21]
    linear_combination sin_sq_add_cos_sq t
  rw [h, inner_zero_left] at h'; exact zero_ne_one h'
end Plane
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
