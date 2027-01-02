import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GARec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GBRec
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The series at `x = 1/q`

One step of the chain in `FigureEightResurgence.lean`.

One step of the two recursions.

Archimedean step: T3 inv_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The values of the two series at `x = 1/q` in terms of those at `1` and `q`. -/
theorem inv_series {q : ℂ} (h0 : q ≠ 0) (h1 : ‖q‖ < 1) :
    gA q q⁻¹ = gA q 1 - gA q q ∧ gB q q⁻¹ = gB q 1 - gB q q + gA q 1 - 2 * gA q q := by
  have a := gA_rec h0 h1 q⁻¹
  have b := gB_rec h0 h1 q⁻¹
  rw [mul_inv_cancel₀ h0, mul_one] at a b
  have a' : gA q q⁻¹ = gA q 1 - gA q q := by linear_combination a
  exact ⟨a', by linear_combination b + a'⟩

end QOU.QCalculus.FigureEightResurgence
