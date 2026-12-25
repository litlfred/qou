import QOU.Transcendental.Knot.MilnorCrofton.TwoMulLuneVolNeg
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 24 of 30: `luneF_zero`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 luneF_zero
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

theorem luneF_zero : luneF e₁ e₂ 0 = 0 := by
  rw [luneF, dir_zero, luneVol_self]
end Plane
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
