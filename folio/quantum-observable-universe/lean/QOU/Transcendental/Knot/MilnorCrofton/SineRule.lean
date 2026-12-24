import QOU.Transcendental.Knot.MilnorCrofton.InnerDirE
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner

/-!
# `MilnorCrofton`, step 18 of 30: `sine_rule`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sine_rule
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
/-- `sin s · e₁ + sin t · dir (t + s) = sin (t + s) · dir t`, paired with any `u`. -/
theorem sine_rule (t s : ℝ) (u : V) :
    sin s * ⟪u, e₁⟫ + sin t * ⟪u, dir e₁ e₂ (t + s)⟫ = sin (t + s) * ⟪u, dir e₁ e₂ t⟫ := by
  rw [inner_dir_e₁, inner_dir_e₁, cos_add, sin_add]
  linear_combination (-(sin s * ⟪u, e₁⟫)) * sin_sq_add_cos_sq t
end Plane
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
