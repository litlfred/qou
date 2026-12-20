import QOU.Transcendental.Knot.MilnorCrofton.RotApply
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner

/-!
# `MilnorCrofton`, step 8 of 30: `rot_dir`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 rot_dir
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Rotation
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)
variable [FiniteDimensional ℝ V]

include h₁ h₂ h₁₂ in
theorem rot_dir (t s : ℝ) : rot h₁ h₂ h₁₂ t (dir e₁ e₂ s) = dir e₁ e₂ (t + s) := by
  have e11 : ⟪e₁, e₁⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₁]; norm_num
  have e22 : ⟪e₂, e₂⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₂]; norm_num
  have e21 : ⟪e₂, e₁⟫ = 0 := by rw [real_inner_comm]; exact h₁₂
  simp only [rot_apply, rotLin, dir, LinearMap.coe_mk, AddHom.coe_mk, inner_add_left,
    inner_smul_left, conj_trivial, e11, e22, h₁₂, e21, cos_add, sin_add]
  module
end Rotation
end QOU.Transcendental.Knot.MilnorCrofton
