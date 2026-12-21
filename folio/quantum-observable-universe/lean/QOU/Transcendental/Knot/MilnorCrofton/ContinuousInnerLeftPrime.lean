import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 1 of 30: `continuous_inner_left'`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuous_inner_left'
-/

namespace QOU.Transcendental.Knot.MilnorCrofton

open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-! ## 1. Lunes -/

/-- The lune of directions `u` with `⟪u, x⟫ > 0` and `⟪u, y⟫ < 0`. -/
def lune (x y : V) : Set V := {u | 0 < ⟪u, x⟫ ∧ ⟪u, y⟫ < 0}

noncomputable instance (x y : V) : DecidablePred (· ∈ lune x y) := fun u =>
  inferInstanceAs (Decidable (0 < ⟪u, x⟫ ∧ ⟪u, y⟫ < 0))

theorem continuous_inner_left' (x : V) : Continuous fun u : V => ⟪u, x⟫ :=
  continuous_id.inner continuous_const
end QOU.Transcendental.Knot.MilnorCrofton
