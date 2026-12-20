import QOU.Transcendental.Knot.MilnorCrofton.DirNeZero
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner

/-!
# `MilnorCrofton`, step 17 of 30: `inner_dir_e₁`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 inner_dir_e₁
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
section Plane
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem inner_dir_e₁ (t : ℝ) (u : V) :
    ⟪u, dir e₁ e₂ t⟫ = cos t * ⟪u, e₁⟫ + sin t * ⟪u, e₂⟫ := by
  simp [dir, inner_add_right, inner_smul_right]
end Plane
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
