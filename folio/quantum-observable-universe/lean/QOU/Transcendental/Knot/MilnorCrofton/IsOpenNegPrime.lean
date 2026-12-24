import QOU.Transcendental.Knot.MilnorCrofton.IsOpenPos
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 3 of 30: `isOpen_neg'`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isOpen_neg'
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

theorem isOpen_neg' (x : V) : IsOpen {u : V | ⟪u, x⟫ < 0} :=
  isOpen_lt (continuous_inner_left' x) continuous_const
end QOU.Transcendental.Knot.MilnorCrofton
