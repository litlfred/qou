import QOU.Transcendental.Knot.MilnorCrofton.RotDir
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner
import QOU.Transcendental.Knot.MilnorCrofton.RotApply

/-!
# `MilnorCrofton`, step 9 of 30: `rot_symm_dir`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 rot_symm_dir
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
theorem rot_symm_dir (t s : ℝ) :
    (rot h₁ h₂ h₁₂ t).symm (dir e₁ e₂ (t + s)) = dir e₁ e₂ s := by
  rw [← rot_dir h₁ h₂ h₁₂ t s, LinearIsometryEquiv.symm_apply_apply]
end Rotation
end QOU.Transcendental.Knot.MilnorCrofton
