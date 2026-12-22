import QOU.Transcendental.Knot.MilnorCrofton.RotSymmDir
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner

/-!
# `MilnorCrofton`, step 10 of 30: `dir_zero`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 dir_zero
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Rotation
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)
variable [FiniteDimensional ℝ V]

omit [FiniteDimensional ℝ V] in
theorem dir_zero : dir e₁ e₂ 0 = e₁ := by simp [dir]
end Rotation
end QOU.Transcendental.Knot.MilnorCrofton
