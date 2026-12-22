import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 7 of 30: `rot_apply`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 rot_apply
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Rotation
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

variable [FiniteDimensional ℝ V]

/-- The rotation as a linear isometry equivalence. -/
noncomputable def rot (t : ℝ) : V ≃ₗᵢ[ℝ] V :=
  ((rotLin e₁ e₂ t).isometryOfInner (rotLin_inner h₁ h₂ h₁₂ t)).toLinearIsometryEquiv rfl

theorem rot_apply (t : ℝ) (v : V) : rot h₁ h₂ h₁₂ t v = rotLin e₁ e₂ t v := rfl
end Rotation
end QOU.Transcendental.Knot.MilnorCrofton
