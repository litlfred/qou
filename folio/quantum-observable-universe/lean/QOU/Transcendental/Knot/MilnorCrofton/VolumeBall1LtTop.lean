import QOU.Transcendental.Knot.MilnorCrofton.DirPi
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 12 of 30: `volume_ball1_lt_top`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 volume_ball1_lt_top
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Rotation
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)
variable [FiniteDimensional ℝ V]

end Rotation

/-! ## 3. Volume of a lune -/

section Volume

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- The open unit ball. -/
abbrev ball1 : Set V := Metric.ball (0 : V) 1

theorem volume_ball1_lt_top : volume (ball1 : Set V) < ⊤ := measure_ball_lt_top
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
