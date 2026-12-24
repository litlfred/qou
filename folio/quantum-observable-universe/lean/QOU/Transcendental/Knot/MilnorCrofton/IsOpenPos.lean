import QOU.Transcendental.Knot.MilnorCrofton.ContinuousInnerLeftPrime
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 2 of 30: `isOpen_pos`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isOpen_pos
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

theorem isOpen_pos (x : V) : IsOpen {u : V | 0 < ⟪u, x⟫} :=
  isOpen_lt continuous_const (continuous_inner_left' x)
end QOU.Transcendental.Knot.MilnorCrofton
